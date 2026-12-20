pub(in crate::luau) mod case;
mod constant;
mod decision;
mod diagnostics;
pub(in crate::luau) mod expression;
pub(in crate::luau) mod expression_order;
mod frame_bindings;
mod guard;
pub(super) mod member_reachability;
mod normalize_case;
pub(in crate::luau) mod register_budget;
pub(in crate::luau) mod statements;
mod tail_loop;
mod type_shape;

use std::{
    cell::{OnceCell, RefCell},
    collections::{BTreeMap, BTreeSet, HashSet},
};

use gleam_core::{
    ast::{TypedArg, TypedFunction},
    build::{Built, Module},
};
use src_span::SrcSpan;

use constant::constant_value_into_source;
pub(super) use constant::max_constant_registers;
use frame_bindings::{CaptureFrame, FrameBindings, LocalsTableState};
use register_budget::FrameRegisterBudget;
use statements::{HoistingScope, ValueDestination};
use tail_loop::{
    DirectTailParameters, ModuleFunctionUses, PackedTailSource, SelfTailLoop, SelfTailTarget,
    classify_direct_tail_parameters, lower_inline_tail_caller, select_inline_tail_helper,
    statements_contain_self_tail_call,
};

use super::{
    module_model::{
        CheckedMember, EmittedModule, ExportedTypeSelection, FunctionParameterForm, IMPORTS_TABLE,
        ImportBinding, LuauFunctionBody, LuauMember, LuauMemberBody, MAX_DIRECT_FUNCTION_PARAMS,
        MAX_DIRECT_TAIL_LOOP_ARITY, MemberReference, ModuleSource, checked_member_location,
        checked_member_name, checked_members, chunk_constant_slot, collect_exported_constructors,
        function_parameter_header, import_local_name, member_slot,
    },
    module_require::{
        GleamRequire, LuauRequireStyle, RelativeRequire, RequirePath, read_require_string_path,
        render_gleam_require_argument, render_roblox_require_argument, resolve_relative_require,
    },
    render_module::render_module,
    roblox_intrinsic::{
        IntrinsicDeclaration, IntrinsicParseOutcome, RobloxIntrinsicIndex, parse_roblox_intrinsic,
    },
    shared_runtime::{
        ExportScope, ReservedRuntimeModule, RuntimeEmission, RuntimeFunction,
        insert_shared_runtime_module, runtime_emission_for,
    },
    stdlib_runtime::{
        StdlibExternal, StdlibFunctionTarget, StdlibRuntimeModule, is_stdlib_string_inspect,
        resolve_stdlib_external, runtime_file,
    },
    syntax::{PropertyAccess, local_name, quote_string, render_property_access},
};
use crate::{CompileModuleError, LuauRefusal, NativeRequire, RequirePathRefusal};

pub(in crate::luau) struct ModuleEmitter<'module, 'emission> {
    pub(in crate::luau) source: &'emission ModuleSource<'module>,
    member_name: &'module str,
    require_style: LuauRequireStyle,
    references: BTreeSet<MemberReference<'module>>,
    pub(in crate::luau) runtime_functions: BTreeSet<RuntimeFunction>,
    stdlib_runtimes: BTreeSet<StdlibRuntimeModule>,
    external_luau_modules: BTreeSet<NativeRequire>,
    chunk_constants: Vec<String>,
    outlined_functions: Vec<String>,
    uses_case_result_local: bool,
    register_budget: FrameRegisterBudget,
    hoisting: HoistingScope,
    next_hoisted_local: usize,
    expr_depth: usize,
    syntax_depth: usize,
    next_scope_id: usize,
    current_scope_id: usize,
    locals_table: LocalsTableState,
    bindings: FrameBindings,
    outline_generation: usize,
    next_outline_generation: usize,
    capture_frames: RefCell<Vec<CaptureFrame>>,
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
        let source = ModuleSource::new(
            module,
            checked,
            None,
            &intrinsics,
            &no_dev_dependencies,
            max_constant_registers(module, checked),
        );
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

pub(super) fn emit_module<'module>(
    source: &ModuleSource<'module>,
    exports: ExportScope,
    require_style: LuauRequireStyle,
) -> Result<EmittedModule<'module>, CompileModuleError> {
    let module = source.module;
    let uses = OnceCell::new();
    let members = checked_members(&module.ast.definitions)
        .map(|member| lower_member_with_uses(source, require_style, member, &uses))
        .collect::<Result<Vec<_>, _>>()?;
    let constructors = collect_exported_constructors(module, ExportedTypeSelection::AllPublic);
    let import_locals = source.import_locals.borrow();
    render_module(
        &module.name,
        &members,
        &constructors,
        source.member_binding,
        &import_locals.assigned,
        exports,
        require_style,
    )
}

pub(super) fn lower_member<'module>(
    source: &ModuleSource<'module>,
    require_style: LuauRequireStyle,
    member: CheckedMember<'module>,
) -> Result<LuauMember<'module>, CompileModuleError> {
    lower_member_with_uses(source, require_style, member, &OnceCell::new())
}

fn lower_member_with_uses<'module>(
    source: &ModuleSource<'module>,
    require_style: LuauRequireStyle,
    member: CheckedMember<'module>,
    uses: &OnceCell<ModuleFunctionUses<'module>>,
) -> Result<LuauMember<'module>, CompileModuleError> {
    let name = checked_member_name(member).ok_or_else(|| {
        CompileModuleError::cannot_emit(
            &source.module.name,
            checked_member_location(member),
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
        chunk_constants: Vec::new(),
        outlined_functions: Vec::new(),
        uses_case_result_local: false,
        register_budget: FrameRegisterBudget::new(),
        hoisting: HoistingScope::Disabled,
        next_hoisted_local: 0,
        expr_depth: 0,
        syntax_depth: 0,
        next_scope_id: 0,
        current_scope_id: 0,
        locals_table: LocalsTableState::Unused,
        bindings: FrameBindings::empty(),
        outline_generation: 0,
        next_outline_generation: 1,
        capture_frames: RefCell::new(Vec::new()),
    };
    let (publicity, body) = match member {
        CheckedMember::Function(function) => {
            let parameter_form = lower_function_parameter_form(&function.arguments);
            let body = emitter.lower_function_body(function, name, &parameter_form, uses)?;
            (function.publicity, body)
        }
        CheckedMember::Constant { definition, order } => {
            let value = emitter.lower_constant(&definition.value)?;
            let initializer = constant_value_into_source(value);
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

#[derive(Clone, Copy)]
struct PackedTailBody<'a, 'module> {
    name: &'module str,
    parameters: &'a str,
    function: &'module TypedFunction,
    source: PackedTailSource,
}

impl<'module> ModuleEmitter<'module, '_> {
    fn lower_function_body(
        &mut self,
        function: &'module TypedFunction,
        name: &'module str,
        parameter_form: &FunctionParameterForm,
        uses: &OnceCell<ModuleFunctionUses<'module>>,
    ) -> Result<LuauMemberBody<'module>, CompileModuleError> {
        let mut parameters = function_parameter_header(parameter_form).to_owned();
        if is_stdlib_string_inspect(module_function_target(self.source.module, name)) {
            if !parameters.is_empty() {
                parameters.push_str(", ");
            }
            parameters.push_str("gleam_shape");
            let body = self.lower_stdlib_runtime_export(StdlibRuntimeModule::Runtime, "inspect");
            return Ok(LuauMemberBody::Function { parameters, body });
        }
        match (&function.external_javascript, &function.external_erlang) {
            (Some((module, export, span)), _) => {
                let body = self.lower_external_module_export(
                    function,
                    parameter_form,
                    ExternalBinding {
                        module_specifier: module,
                        export_name: export,
                        span: *span,
                    },
                )?;
                return Ok(LuauMemberBody::Function { parameters, body });
            }
            (None, Some((module, export, span))) if lacks_gleam_body(function) => {
                return Err(self.refuse(
                    *span,
                    LuauRefusal::ExternalFunction {
                        module_specifier: module.as_str().to_owned(),
                        export_name: export.as_str().to_owned(),
                    },
                ));
            }
            (None, Some(_) | None) => {}
        }
        let target = SelfTailTarget {
            module_name: self.source.module.name.as_str(),
            function_name: name,
        };
        let plan = select_function_calling_plan(function, parameter_form, target);
        let initial_locals = initial_locals_for_plan(plan, function.arguments.len());
        let statements = self.lower_function_scope(initial_locals, |emitter| match plan {
            FunctionCallingPlan::DirectParameters => {
                emitter.bind_direct_parameters(&function.arguments);
                if let Some(inline) = select_inline_tail_helper(emitter.source, function, uses) {
                    return lower_inline_tail_caller(emitter, &inline);
                }
                emitter.lower_statements(
                    function.body.as_slice(),
                    function.location,
                    ValueDestination::Return,
                )
            }
            FunctionCallingPlan::DirectParametersWithDirectTailLoop(parameter_lifetime) => {
                emitter.lower_direct_tail_body(function, name, &mut parameters, parameter_lifetime)
            }
            FunctionCallingPlan::DirectParametersWithPackedTailLoop => emitter
                .lower_packed_tail_body(PackedTailBody {
                    name,
                    parameters: &parameters,
                    function,
                    source: PackedTailSource::DirectParameters,
                }),
            FunctionCallingPlan::VarargParameters => {
                let args_var = emitter.bind_vararg_parameters(&function.arguments);
                let statements = emitter.lower_statements(
                    function.body.as_slice(),
                    function.location,
                    ValueDestination::Return,
                )?;
                Ok(format!("local {args_var} = {{ ... }}\n{statements}"))
            }
            FunctionCallingPlan::VarargParametersWithPackedTailLoop => emitter
                .lower_packed_tail_body(PackedTailBody {
                    name,
                    parameters: &parameters,
                    function,
                    source: PackedTailSource::Varargs,
                }),
        })?;
        let body = LuauFunctionBody::Statements {
            body: statements,
            chunk_constants: std::mem::take(&mut self.chunk_constants),
            outlined_functions: std::mem::take(&mut self.outlined_functions),
        };
        Ok(LuauMemberBody::Function { parameters, body })
    }

    fn lower_direct_tail_body(
        &mut self,
        function: &'module TypedFunction,
        name: &'module str,
        parameters: &mut String,
        parameter_lifetime: DirectTailParameters,
    ) -> Result<String, CompileModuleError> {
        let mut tail_loop =
            SelfTailLoop::new_direct(self, name, &function.arguments, parameter_lifetime);
        if let Some(header) = tail_loop.reusable_parameter_header() {
            *parameters = header;
        }
        if let Some(body) = tail_loop.try_lower_native_body(self, function)? {
            return Ok(self.prepend_pending_locals_table(body));
        }
        let statements = self.lower_statements(
            function.body.as_slice(),
            function.location,
            ValueDestination::ReturnOrRepeat(&mut tail_loop),
        )?;
        let statements = self.prepend_pending_locals_table(statements);
        Ok(tail_loop.finish(parameters, statements))
    }

    fn lower_packed_tail_body(
        &mut self,
        body: PackedTailBody<'_, 'module>,
    ) -> Result<String, CompileModuleError> {
        let (mut tail_loop, iter_table) =
            SelfTailLoop::new_packed(body.name, self.current_scope_id, body.source);
        self.bind_indexed_parameters(&body.function.arguments, &iter_table);
        let statements = self.lower_statements(
            body.function.body.as_slice(),
            body.function.location,
            ValueDestination::ReturnOrRepeat(&mut tail_loop),
        )?;
        let statements = self.prepend_pending_locals_table(statements);
        Ok(tail_loop.finish(body.parameters, statements))
    }

    fn lower_external_module_export(
        &mut self,
        function: &'module TypedFunction,
        parameter_form: &FunctionParameterForm,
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
            return_type: function.return_type.as_ref(),
        }) {
            IntrinsicParseOutcome::Intrinsic(entry) => {
                let body =
                    self.lower_intrinsic_function_body(entry, function, parameter_form, span)?;
                return Ok(LuauFunctionBody::Statements {
                    body,
                    chunk_constants: Vec::new(),
                    outlined_functions: Vec::new(),
                });
            }
            IntrinsicParseOutcome::Invalid(reason) => {
                return Err(self.refuse(span, reason));
            }
            IntrinsicParseOutcome::NotAnIntrinsic => {}
        }
        let Some(module_path) = module_specifier.strip_prefix("roblox:") else {
            return Err(self.refuse(
                span,
                LuauRefusal::ExternalFunction {
                    module_specifier: module_specifier.to_owned(),
                    export_name: export_name.to_owned(),
                },
            ));
        };
        let path = read_require_string_path(module_path)
            .map_err(|cause| self.refuse(span, roblox_module_path_refusal(cause)))?;
        let require_argument =
            render_roblox_require_argument(self.require_style, &path, module_path)
                .map_err(|reason| self.refuse(span, reason))?;
        match &path {
            RequirePath::Relative(route) => {
                let require = resolve_relative_require(&RelativeRequire {
                    importer_module_name: self.source.module.name.as_str(),
                    route,
                    written_path: module_path,
                })
                .map_err(|cause| self.refuse(span, roblox_module_path_refusal(cause)))?;
                self.external_luau_modules.insert(require);
            }
            RequirePath::Alias { .. } => {}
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
        let require_argument = render_gleam_require_argument(
            self.require_style,
            &GleamRequire {
                importer_module_name: self.source.module.name.as_str(),
                target_module_name: runtime_file(runtime_module).module_name,
            },
        );
        LuauFunctionBody::ExternalModuleExport {
            require_argument,
            export_name,
        }
    }

    fn intern_chunk_constant(&mut self, initializer: String) -> String {
        if let Some(existing) = self
            .chunk_constants
            .iter()
            .position(|value| *value == initializer)
        {
            return chunk_constant_slot(self.member_name, existing);
        }
        let index = self.chunk_constants.len();
        self.chunk_constants.push(initializer);
        chunk_constant_slot(self.member_name, index)
    }

    fn member_reference(&mut self, reference: MemberReference<'module>) -> String {
        self.references.insert(reference);
        if reference.module == self.source.module.name.as_str() {
            return member_slot(self.source.member_binding, reference.name);
        }
        match self.source.resolve_import(reference.module) {
            ImportBinding::Local(index) => render_property_access(PropertyAccess {
                receiver: &import_local_name(index),
                name: reference.name,
            }),
            ImportBinding::ImportsTable => render_property_access(PropertyAccess {
                receiver: &format!("{IMPORTS_TABLE}[{}]", quote_string(reference.module)),
                name: reference.name,
            }),
        }
    }

    pub(in crate::luau) fn refuse(&self, span: SrcSpan, reason: LuauRefusal) -> CompileModuleError {
        CompileModuleError::cannot_emit(&self.source.module.name, span, reason)
    }
}

#[derive(Clone, Copy)]
enum SelfTailPresence<'module> {
    Present(SelfTailTarget<'module>),
    Absent,
}

fn classify_self_tail_presence<'module>(
    target: SelfTailTarget<'module>,
    statements: &[gleam_core::ast::TypedStatement],
) -> SelfTailPresence<'module> {
    if statements_contain_self_tail_call(target, statements) {
        return SelfTailPresence::Present(target);
    }
    SelfTailPresence::Absent
}

#[derive(Clone, Copy)]
enum FunctionCallingPlan {
    DirectParameters,
    DirectParametersWithDirectTailLoop(DirectTailParameters),
    DirectParametersWithPackedTailLoop,
    VarargParameters,
    VarargParametersWithPackedTailLoop,
}

const fn initial_locals_for_plan(plan: FunctionCallingPlan, arity: usize) -> usize {
    match plan {
        FunctionCallingPlan::DirectParameters => arity,
        FunctionCallingPlan::DirectParametersWithDirectTailLoop(parameter_lifetime) => {
            match parameter_lifetime {
                DirectTailParameters::FreshEachIteration => arity.saturating_mul(3),
                DirectTailParameters::ReuseLoopSlots => arity,
            }
        }
        FunctionCallingPlan::DirectParametersWithPackedTailLoop => arity.saturating_add(2),
        FunctionCallingPlan::VarargParameters => 1,
        FunctionCallingPlan::VarargParametersWithPackedTailLoop => 2,
    }
}

fn select_function_calling_plan(
    function: &TypedFunction,
    parameter_form: &FunctionParameterForm,
    target: SelfTailTarget<'_>,
) -> FunctionCallingPlan {
    let self_tail = classify_self_tail_presence(target, function.body.as_slice());
    match (parameter_form, self_tail) {
        (FunctionParameterForm::Direct { .. }, SelfTailPresence::Present(target)) => {
            if function.arguments.len() <= MAX_DIRECT_TAIL_LOOP_ARITY {
                return FunctionCallingPlan::DirectParametersWithDirectTailLoop(
                    classify_direct_tail_parameters(target, function),
                );
            }
            FunctionCallingPlan::DirectParametersWithPackedTailLoop
        }
        (FunctionParameterForm::Direct { .. }, SelfTailPresence::Absent) => {
            FunctionCallingPlan::DirectParameters
        }
        (FunctionParameterForm::Varargs, SelfTailPresence::Present(_)) => {
            FunctionCallingPlan::VarargParametersWithPackedTailLoop
        }
        (FunctionParameterForm::Varargs, SelfTailPresence::Absent) => {
            FunctionCallingPlan::VarargParameters
        }
    }
}

fn module_function_target<'a>(module: &'a Module, function: &'a str) -> StdlibFunctionTarget<'a> {
    StdlibFunctionTarget {
        package: module.ast.type_info.package.as_str(),
        module: module.name.as_str(),
        function,
    }
}

fn lacks_gleam_body(function: &TypedFunction) -> bool {
    match function.body_start {
        Some(_body_start) => function.body.is_empty(),
        None => true,
    }
}

fn lower_function_parameter_form(arguments: &[TypedArg]) -> FunctionParameterForm {
    if arguments.len() > MAX_DIRECT_FUNCTION_PARAMS {
        return FunctionParameterForm::Varargs;
    }
    let names = arguments
        .iter()
        .enumerate()
        .map(|(index, argument)| match argument.get_variable_name() {
            Some(name) => local_name(name),
            None => format!("_gleam_discard_{index}"),
        })
        .collect::<Vec<_>>();
    let header = names.join(", ");
    FunctionParameterForm::Direct { header, names }
}

fn roblox_module_path_refusal(cause: RequirePathRefusal) -> LuauRefusal {
    match cause {
        RequirePathRefusal::NoPathPrefix { path } => LuauRefusal::InvalidRobloxModulePath { path },
        cause @ (RequirePathRefusal::EmptySegment { .. }
        | RequirePathRefusal::UnusableModuleName { .. }
        | RequirePathRefusal::FileExtension { .. }
        | RequirePathRefusal::StepsBackOut { .. }
        | RequirePathRefusal::NamesInitFile { .. }
        | RequirePathRefusal::NamesNoModule { .. }
        | RequirePathRefusal::NamesDataModel { .. }
        | RequirePathRefusal::NamesImporter { .. }
        | RequirePathRefusal::ClimbsAboveAlias { .. }
        | RequirePathRefusal::NamesOutputFolder { .. }) => {
            LuauRefusal::UnplaceableRobloxModulePath { cause }
        }
    }
}
