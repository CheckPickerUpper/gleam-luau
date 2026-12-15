mod bit_array;
mod emit_project;
mod equality;
mod lower_case;
mod lower_constant;
mod lower_diagnostics;
mod lower_expression;
mod lower_guard;
mod lower_statements;
mod module_require;
mod normalize_case;
mod register_budget;
mod roblox_intrinsic;
mod shared_runtime;
mod stdlib_runtime;
mod variant_representation;

use std::{
    cell::OnceCell,
    collections::{BTreeMap, BTreeSet, HashSet},
};

use camino::Utf8Path;
use ecow::EcoString;
use gleam_core::ast::{Publicity, TypedArg, TypedDefinitions, TypedFunction, TypedModuleConstant};
use gleam_core::{
    build::{Built, Module},
    type_::Environment,
};
use lower_statements::{SelfTailLoop, ValueDestination};
use module_require::{render_gleam_require_argument, render_roblox_require_argument};
use roblox_intrinsic::{
    IntrinsicDeclaration, IntrinsicParseOutcome, RobloxIntrinsicIndex, RobloxRuntimeHelper,
    parse_roblox_intrinsic, render_roblox_runtime_function,
};
use shared_runtime::{
    ReservedRuntimeModule, RuntimeEmission, RuntimeExports, insert_shared_runtime_module,
    render_shared_runtime_imports, runtime_emission_for,
};
use src_span::SrcSpan;
use stdlib_runtime::{
    StdlibExternal, StdlibFunctionTarget, StdlibRuntimeModule, is_stdlib_string_inspect,
    resolve_stdlib_external, runtime_file,
};

use crate::{CompileModuleError, LuauRefusal};

pub(crate) use emit_project::emit_project;
pub use module_require::LuauRequireStyle;

const MEMBERS_TABLE: &str = "gleam_members";
const IMPORTS_TABLE: &str = "gleam_imports";
const EMPTY_LIST: &str = "nil";
const LIST_FIRST: &str = "first";
const LIST_REST: &str = "rest";
const GUARD_CONSTANTS: &str = "gleam_guard_constants";

#[derive(Clone, Copy)]
pub(crate) enum ExportScope {
    Standalone,
    Package,
}

impl ExportScope {
    fn includes(self, publicity: Publicity) -> bool {
        match self {
            Self::Standalone => publicity.is_public(),
            Self::Package => publicity.is_importable(),
        }
    }
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum RuntimeFunction {
    DivideFloat,
    DivideInt,
    RemainderInt,
    Equal,
    Echo,
    BitArray,
    Roblox(RobloxRuntimeHelper),
}

impl RuntimeFunction {
    fn exports(self) -> RuntimeExports {
        match self {
            Self::DivideFloat => RuntimeExports::Single("gleam_divide_float"),
            Self::DivideInt => RuntimeExports::Single("gleam_divide_int"),
            Self::RemainderInt => RuntimeExports::Single("gleam_remainder_int"),
            Self::Equal => RuntimeExports::Single("gleam_equal"),
            Self::Echo => RuntimeExports::Single("gleam_echo"),
            Self::BitArray => RuntimeExports::Multiple(bit_array::BIT_ARRAY_EXPORTS),
            Self::Roblox(helper) => RuntimeExports::Single(helper.name()),
        }
    }

    fn name(self) -> &'static str {
        match self.exports() {
            RuntimeExports::Single(name) => name,
            RuntimeExports::Multiple(_) => "gleam_bit_array_runtime",
        }
    }
}

struct LuauMember<'module> {
    name: &'module str,
    publicity: Publicity,
    body: LuauMemberBody<'module>,
    references: BTreeSet<MemberReference<'module>>,
    runtime_functions: BTreeSet<RuntimeFunction>,
    stdlib_runtimes: BTreeSet<StdlibRuntimeModule>,
    external_luau_modules: BTreeSet<String>,
}

enum LuauMemberBody<'module> {
    Function {
        parameters: String,
        body: LuauFunctionBody<'module>,
    },
    Constant {
        initializer: String,
        order: usize,
    },
}

impl LuauMember<'_> {
    fn guard_constants(&self) -> &[String] {
        match &self.body {
            LuauMemberBody::Function {
                body:
                    LuauFunctionBody::Statements {
                        guard_constants, ..
                    },
                ..
            } => guard_constants,
            LuauMemberBody::Function {
                body: LuauFunctionBody::ExternalModuleExport { .. },
                ..
            }
            | LuauMemberBody::Constant { .. } => &[],
        }
    }
}

#[derive(Clone, Copy)]
enum CheckedMember<'module> {
    Function(&'module TypedFunction),
    Constant {
        definition: &'module TypedModuleConstant,
        order: usize,
    },
}

impl<'module> CheckedMember<'module> {
    fn name(self) -> Option<&'module str> {
        match self {
            Self::Function(function) => function.name.as_ref().map(|(_, name)| name.as_str()),
            Self::Constant { definition, .. } => Some(&definition.name),
        }
    }

    fn location(self) -> SrcSpan {
        match self {
            Self::Function(function) => function.location,
            Self::Constant { definition, .. } => definition.location,
        }
    }
}

fn checked_members(definitions: &TypedDefinitions) -> impl Iterator<Item = CheckedMember<'_>> {
    definitions
        .functions
        .iter()
        .map(CheckedMember::Function)
        .chain(
            definitions
                .constants
                .iter()
                .enumerate()
                .map(|(order, definition)| CheckedMember::Constant { definition, order }),
        )
}

enum LuauFunctionBody<'module> {
    Statements {
        body: String,
        guard_constants: Vec<String>,
    },
    ExternalModuleExport {
        require_argument: String,
        export_name: &'module str,
    },
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
enum MemberKind {
    Function,
    Constant,
}

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
struct MemberReference<'module> {
    module: &'module str,
    name: &'module str,
    kind: MemberKind,
}

struct ModuleSource<'module> {
    module: &'module Module,
    checked: &'module Built,
    project_root: Option<&'module Utf8Path>,
    intrinsics: &'module RobloxIntrinsicIndex<'module>,
    no_dev_dependencies: &'module HashSet<EcoString>,
    case_environment: OnceCell<Environment<'module>>,
}

impl<'module> ModuleSource<'module> {
    fn new(
        module: &'module Module,
        checked: &'module Built,
        project_root: Option<&'module Utf8Path>,
        intrinsics: &'module RobloxIntrinsicIndex<'module>,
        no_dev_dependencies: &'module HashSet<EcoString>,
    ) -> Self {
        Self {
            module,
            checked,
            project_root,
            intrinsics,
            no_dev_dependencies,
            case_environment: OnceCell::new(),
        }
    }
}

struct ModuleEmitter<'module, 'emission> {
    source: &'emission ModuleSource<'module>,
    member_name: &'module str,
    require_style: LuauRequireStyle,
    references: BTreeSet<MemberReference<'module>>,
    runtime_functions: BTreeSet<RuntimeFunction>,
    stdlib_runtimes: BTreeSet<StdlibRuntimeModule>,
    external_luau_modules: BTreeSet<String>,
    guard_constants: Vec<String>,
    uses_case_result_local: bool,
    register_budget: register_budget::FrameRegisterBudget,
}

pub(crate) struct EmittedModule<'module> {
    pub(crate) source: String,
    references: BTreeSet<MemberReference<'module>>,
    runtime_functions: BTreeSet<RuntimeFunction>,
    stdlib_runtimes: BTreeSet<StdlibRuntimeModule>,
    external_luau_modules: BTreeSet<String>,
}

pub(crate) fn emit_modules(
    checked: &Built,
    exports: ExportScope,
    require_style: LuauRequireStyle,
) -> Result<BTreeMap<String, String>, CompileModuleError> {
    let intrinsics = RobloxIntrinsicIndex::from_modules(checked.root_package.modules.iter());
    let no_dev_dependencies = HashSet::new();
    let mut output = BTreeMap::new();
    let mut used_runtime_functions = BTreeSet::new();
    for module in &checked.root_package.modules {
        let source = ModuleSource::new(module, checked, None, &intrinsics, &no_dev_dependencies);
        let emitted = emit_module(&source, exports, require_style)?;
        used_runtime_functions.extend(emitted.runtime_functions);
        output.insert(module.name.as_str().to_owned(), emitted.source);
    }
    match runtime_emission_for(exports) {
        RuntimeEmission::Inline => Ok(output),
        RuntimeEmission::SharedModule => {
            insert_shared_runtime_module(&mut output, &used_runtime_functions).map_err(
                |ReservedRuntimeModule { module_name }| {
                    CompileModuleError::ReservedRuntimeModuleName { module_name }
                },
            )?;
            Ok(output)
        }
    }
}

fn emit_module<'module>(
    source: &ModuleSource<'module>,
    exports: ExportScope,
    require_style: LuauRequireStyle,
) -> Result<EmittedModule<'module>, CompileModuleError> {
    let module = source.module;
    let members = checked_members(&module.ast.definitions)
        .map(|member| lower_member(source, require_style, member))
        .collect::<Result<Vec<_>, _>>()?;
    Ok(render_module(
        &module.name,
        &members,
        exports,
        require_style,
    ))
}

fn lower_member<'module>(
    source: &ModuleSource<'module>,
    require_style: LuauRequireStyle,
    member: CheckedMember<'module>,
) -> Result<LuauMember<'module>, CompileModuleError> {
    let name = member.name().ok_or_else(|| {
        CompileModuleError::cannot_emit(
            &source.module.name,
            member.location(),
            LuauRefusal::NamelessFunction,
        )
    })?;
    let mut emitter = ModuleEmitter {
        source,
        member_name: name,
        require_style,
        references: BTreeSet::new(),
        runtime_functions: BTreeSet::new(),
        stdlib_runtimes: BTreeSet::new(),
        external_luau_modules: BTreeSet::new(),
        guard_constants: Vec::new(),
        uses_case_result_local: false,
        register_budget: register_budget::FrameRegisterBudget::new(),
    };
    let (publicity, body) = match member {
        CheckedMember::Function(function) => {
            let mut parameters = lower_parameters(&function.arguments);
            if is_stdlib_string_inspect(module_function_target(source.module, name)) {
                if !parameters.is_empty() {
                    parameters.push_str(", ");
                }
                parameters.push_str("gleam_shape");
            }
            let body = emitter.lower_function_body(function, name, &parameters)?;
            (
                function.publicity,
                LuauMemberBody::Function { parameters, body },
            )
        }
        CheckedMember::Constant { definition, order } => {
            let initializer = emitter.lower_constant(&definition.value)?.into_source();
            (
                definition.publicity,
                LuauMemberBody::Constant { initializer, order },
            )
        }
    };
    Ok(LuauMember {
        name,
        publicity,
        body,
        references: emitter.references,
        runtime_functions: emitter.runtime_functions,
        stdlib_runtimes: emitter.stdlib_runtimes,
        external_luau_modules: emitter.external_luau_modules,
    })
}

#[derive(Clone, Copy)]
struct ExternalBinding<'module> {
    module_specifier: &'module str,
    export_name: &'module str,
    span: SrcSpan,
}

impl<'module> ModuleEmitter<'module, '_> {
    fn lower_function_body(
        &mut self,
        function: &'module TypedFunction,
        name: &'module str,
        parameters: &str,
    ) -> Result<LuauFunctionBody<'module>, CompileModuleError> {
        if is_stdlib_string_inspect(module_function_target(self.source.module, name)) {
            return Ok(self.lower_stdlib_runtime_export(StdlibRuntimeModule::Runtime, "inspect"));
        }
        match (&function.external_javascript, &function.external_erlang) {
            (Some((module, export, span)), _) => {
                return self.lower_external_module_export(
                    function,
                    ExternalBinding {
                        module_specifier: module,
                        export_name: export,
                        span: *span,
                    },
                );
            }
            (None, Some((_, _, span)))
                if function.body_start.is_none() || function.body.is_empty() =>
            {
                return Err(self.refuse(*span, LuauRefusal::ExternalFunction));
            }
            (None, Some(_) | None) => {}
        }
        let initial_locals = initial_function_locals(
            register_budget::SelfTailTarget {
                module_name: self.source.module.name.as_str(),
                function_name: name,
            },
            function,
        );
        let statements = self.lower_function_scope(initial_locals, |emitter| {
            let mut tail_loop = SelfTailLoop::new(name, function.arguments.len());
            let statements = emitter.lower_statements(
                function.body.as_slice(),
                function.location,
                ValueDestination::ReturnOrRepeat(&mut tail_loop),
            )?;
            Ok(tail_loop.finish(parameters, statements))
        })?;
        Ok(LuauFunctionBody::Statements {
            body: statements,
            guard_constants: std::mem::take(&mut self.guard_constants),
        })
    }

    fn lower_external_module_export(
        &mut self,
        function: &'module TypedFunction,
        binding: ExternalBinding<'module>,
    ) -> Result<LuauFunctionBody<'module>, CompileModuleError> {
        let ExternalBinding {
            module_specifier,
            export_name,
            span,
        } = binding;
        if let Some(runtime_module) = resolve_stdlib_external(StdlibExternal {
            package_name: self.source.module.ast.type_info.package.as_str(),
            module_specifier,
            export_name,
        }) {
            return Ok(self.lower_stdlib_runtime_export(runtime_module, export_name));
        }
        match parse_roblox_intrinsic(IntrinsicDeclaration {
            specifier: module_specifier,
            target: export_name,
            arity: function.arguments.len(),
        }) {
            IntrinsicParseOutcome::Intrinsic(entry) => {
                let body = self.lower_intrinsic_function_body(entry, function, span)?;
                return Ok(LuauFunctionBody::Statements {
                    body,
                    guard_constants: Vec::new(),
                });
            }
            IntrinsicParseOutcome::Invalid(reason) => {
                return Err(self.refuse(span, reason));
            }
            IntrinsicParseOutcome::NotAnIntrinsic => {}
        }
        let Some(module_path) = module_specifier.strip_prefix("roblox:") else {
            return Err(self.refuse(span, LuauRefusal::ExternalFunction));
        };
        let require_argument = render_roblox_require_argument(self.require_style, module_path)
            .map_err(|reason| self.refuse(span, reason))?;
        if let Some(resolved_module) =
            resolve_relative_external_luau_module(self.source.module.name.as_str(), module_path)
        {
            self.external_luau_modules.insert(resolved_module);
        }
        Ok(LuauFunctionBody::ExternalModuleExport {
            require_argument,
            export_name,
        })
    }

    fn lower_stdlib_runtime_export(
        &mut self,
        runtime_module: StdlibRuntimeModule,
        export_name: &'module str,
    ) -> LuauFunctionBody<'module> {
        self.stdlib_runtimes.insert(runtime_module);
        let importer_depth = self.source.module.name.matches('/').count();
        let require_argument = render_gleam_require_argument(
            self.require_style,
            importer_depth,
            runtime_file(runtime_module).module_name,
        );
        LuauFunctionBody::ExternalModuleExport {
            require_argument,
            export_name,
        }
    }

    fn member_reference(
        &mut self,
        module: &'module str,
        name: &'module str,
        kind: MemberKind,
    ) -> String {
        self.references
            .insert(MemberReference { module, name, kind });
        if module == self.source.module.name.as_str() {
            return module_member_slot(name);
        }
        format!(
            "{IMPORTS_TABLE}[{}][{}]",
            quote_string(module),
            quote_string(name)
        )
    }

    fn refuse(&self, span: SrcSpan, reason: LuauRefusal) -> CompileModuleError {
        CompileModuleError::cannot_emit(&self.source.module.name, span, reason)
    }
}

fn initial_function_locals(
    target: register_budget::SelfTailTarget<'_>,
    function: &TypedFunction,
) -> usize {
    if register_budget::statements_contain_self_tail_call(target, function.body.as_slice()) {
        return function.arguments.len().saturating_mul(3);
    }
    function.arguments.len()
}

fn resolve_relative_external_luau_module(
    importer_module_name: &str,
    module_path: &str,
) -> Option<String> {
    if !(module_path.starts_with("./") || module_path.starts_with("../")) {
        return None;
    }
    let mut segments: Vec<&str> = match importer_module_name.rsplit_once('/') {
        Some((directory, _)) => directory.split('/').collect(),
        None => Vec::new(),
    };
    for segment in module_path.split('/') {
        match segment {
            "" | "." => {}
            ".." => {
                segments.pop()?;
            }
            part => segments.push(part),
        }
    }
    let last = segments.last_mut()?;
    if let Some(stripped) = last.strip_suffix(".luau")
        && !stripped.is_empty()
    {
        *last = stripped;
    }
    Some(segments.join("/"))
}

fn module_function_target<'a>(module: &'a Module, function: &'a str) -> StdlibFunctionTarget<'a> {
    StdlibFunctionTarget {
        package: module.ast.type_info.package.as_str(),
        module: module.name.as_str(),
        function,
    }
}

fn module_member_slot(name: &str) -> String {
    format!("{MEMBERS_TABLE}[{}]", quote_string(name))
}

fn guard_constant_slot(member: &str, index: usize) -> String {
    format!(
        "{GUARD_CONSTANTS}[{}]",
        quote_string(&format!("{member}:{index}"))
    )
}

fn local_name(name: &str) -> String {
    format!("gleam_local_{name}")
}

fn lower_parameter_names(arguments: &[TypedArg]) -> Vec<String> {
    arguments
        .iter()
        .enumerate()
        .map(|(index, argument)| match argument.get_variable_name() {
            Some(name) => local_name(name),
            None => format!("_gleam_discard_{index}"),
        })
        .collect()
}

fn lower_parameters(arguments: &[TypedArg]) -> String {
    lower_parameter_names(arguments).join(", ")
}

fn quote_string(value: &str) -> String {
    format!("\"{}\"", value.escape_default())
}

fn render_tuple_literal(values: &str) -> String {
    format!("{{ {values} }}")
}

fn lower_list<'value, Value>(
    elements: &'value [Value],
    tail: Option<&'value Value>,
    mut lower: impl FnMut(&'value Value) -> Result<String, CompileModuleError>,
) -> Result<String, CompileModuleError> {
    let mut source = String::new();
    for element in elements {
        let value = lower(element)?;
        source.push_str("{ ");
        source.push_str(LIST_FIRST);
        source.push_str(" = ");
        source.push_str(&value);
        source.push_str(", ");
        source.push_str(LIST_REST);
        source.push_str(" = ");
    }
    match tail {
        Some(tail) => source.push_str(&lower(tail)?),
        None => source.push_str(EMPTY_LIST),
    }
    for _ in elements {
        source.push_str(" }");
    }
    Ok(source)
}

fn render_positional_field(value: &str, index: u64) -> String {
    format!("({value})[{}]", index + 1)
}

fn render_single_value_call(function: &str, arguments: &str) -> String {
    // A Gleam expression has one value even when Luau returns several.
    format!("(({function})({arguments}))")
}

fn render_function_literal(parameters: &str, body: &str) -> String {
    let body = indent_lines(body);
    format!("function({parameters})\n{body}\nend")
}

fn indent_lines(source: &str) -> String {
    source
        .lines()
        .map(|line| format!("    {line}"))
        .collect::<Vec<_>>()
        .join("\n")
}

fn render_module_function(slot: &str, parameters: &str, body: &LuauFunctionBody<'_>) -> String {
    match body {
        LuauFunctionBody::Statements { body, .. } => {
            let implementation = render_function_literal(parameters, body);
            format!("{slot} = {implementation}\n\n")
        }
        LuauFunctionBody::ExternalModuleExport {
            require_argument,
            export_name,
        } => format!(
            concat!(
                "do\n",
                "    local gleam_external = require({require_argument})[{export}]\n",
                "    {slot} = function({parameters})\n",
                "        return {call}\n",
                "    end\n",
                "end\n\n",
            ),
            require_argument = require_argument,
            export = quote_string(export_name),
            slot = slot,
            parameters = parameters,
            call = render_single_value_call("gleam_external", parameters),
        ),
    }
}

fn render_module<'module>(
    module_name: &str,
    members: &[LuauMember<'module>],
    exports: ExportScope,
    require_style: LuauRequireStyle,
) -> EmittedModule<'module> {
    let references = members
        .iter()
        .flat_map(|member| member.references.iter().copied())
        .collect();
    let stdlib_runtimes = members
        .iter()
        .flat_map(|member| member.stdlib_runtimes.iter().copied())
        .collect();
    let external_luau_modules = members
        .iter()
        .flat_map(|member| member.external_luau_modules.iter().cloned())
        .collect();
    let mut source = String::new();
    render_imports(module_name, &references, require_style, &mut source);
    let runtime_functions = members
        .iter()
        .flat_map(|member| member.runtime_functions.iter().copied())
        .collect::<BTreeSet<_>>();
    match runtime_emission_for(exports) {
        RuntimeEmission::Inline => {
            for &function in &runtime_functions {
                source.push_str(&render_runtime_function(function));
            }
        }
        RuntimeEmission::SharedModule => {
            source.push_str(&render_shared_runtime_imports(
                module_name,
                &runtime_functions,
                require_style,
            ));
        }
    }
    render_member_initializers(members, &mut source);

    source.push_str("return {\n");
    for member in members {
        if exports.includes(member.publicity) {
            source.push_str("    [");
            source.push_str(&quote_string(member.name));
            source.push_str("] = ");
            source.push_str(&module_member_slot(member.name));
            source.push_str(",\n");
        }
    }
    source.push_str("}\n");
    EmittedModule {
        source,
        references,
        runtime_functions,
        stdlib_runtimes,
        external_luau_modules,
    }
}

fn render_member_initializers(members: &[LuauMember<'_>], source: &mut String) {
    source.push_str("local ");
    source.push_str(MEMBERS_TABLE);
    source.push_str(" = {}\n\n");
    if members
        .iter()
        .any(|member| !member.guard_constants().is_empty())
    {
        source.push_str("local ");
        source.push_str(GUARD_CONSTANTS);
        source.push_str(" = {}\n\n");
    }

    let mut constants = Vec::new();
    for member in members {
        let slot = module_member_slot(member.name);
        match &member.body {
            LuauMemberBody::Function { parameters, body } => {
                source.push_str(&render_module_function(&slot, parameters, body));
            }
            LuauMemberBody::Constant { initializer, order } => {
                constants.push((order, slot, initializer));
            }
        }
    }

    // Gleam orders constants by dependency. Function values are ready for constant initializers.
    constants.sort_unstable_by_key(|(order, _, _)| *order);
    for (_, slot, initializer) in constants {
        render_initializer(source, &slot, initializer);
    }
    for member in members {
        for (index, initializer) in member.guard_constants().iter().enumerate() {
            render_initializer(
                source,
                &guard_constant_slot(member.name, index),
                initializer,
            );
        }
    }
}

fn render_initializer(source: &mut String, slot: &str, initializer: &str) {
    source.push_str(slot);
    source.push_str(" = ");
    source.push_str(initializer);
    source.push('\n');
}

fn render_imports(
    module_name: &str,
    references: &BTreeSet<MemberReference<'_>>,
    require_style: LuauRequireStyle,
    source: &mut String,
) {
    let required_modules = references
        .iter()
        .map(|reference| reference.module)
        .filter(|module| *module != module_name)
        .collect::<BTreeSet<_>>();
    if required_modules.is_empty() {
        return;
    }

    let importer_depth = module_name.matches('/').count();
    source.push_str("local ");
    source.push_str(IMPORTS_TABLE);
    source.push_str(" = {\n");
    for module in required_modules {
        let require_argument = render_gleam_require_argument(require_style, importer_depth, module);
        source.push_str("    [");
        source.push_str(&quote_string(module));
        source.push_str("] = require(");
        source.push_str(&require_argument);
        source.push_str("),\n");
    }
    source.push_str("}\n\n");
}

fn render_runtime_function(function: RuntimeFunction) -> String {
    let calculation = match function {
        RuntimeFunction::DivideFloat => "dividend / divisor",
        RuntimeFunction::DivideInt => "(math.modf(dividend / divisor))",
        RuntimeFunction::RemainderInt => "math.fmod(dividend, divisor)",
        RuntimeFunction::Equal => return equality::render_value_equality(function.name()),
        RuntimeFunction::Echo => return lower_diagnostics::render_echo(function.name()),
        RuntimeFunction::BitArray => return bit_array::render_bit_array_runtime().to_owned(),
        RuntimeFunction::Roblox(helper) => {
            return render_roblox_runtime_function(helper, helper.name());
        }
    };
    format!(
        concat!(
            "local function {name}(dividend, divisor)\n",
            "    if divisor == 0 then\n",
            "        return 0\n",
            "    end\n",
            "    return {calculation}\n",
            "end\n\n",
        ),
        name = function.name(),
        calculation = calculation,
    )
}
