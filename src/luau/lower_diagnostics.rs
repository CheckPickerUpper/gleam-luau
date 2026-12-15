use std::{collections::BTreeMap, sync::Arc};

use camino::Utf8Path;
use gleam_core::{
    ast::TypedExpr,
    build::Module,
    type_::{Type, TypeVar, TypeVariantConstructors, collapse_links},
};
use src_span::SrcSpan;

use super::{
    LIST_FIRST, LIST_REST, ModuleEmitter, ModuleSource, RuntimeFunction, indent_lines,
    quote_string, render_single_value_call, variant_representation::VARIANT_TAG,
};
use crate::{CompileModuleError, LuauRefusal};

#[derive(Clone, Copy)]
pub(super) enum RuntimeFailure {
    LetAssert,
    Assert,
    Panic,
    Todo,
}

impl<'module> ModuleEmitter<'module, '_> {
    fn source_location(&self, location: SrcSpan) -> String {
        let module = self.source.module;
        let line = module
            .ast
            .type_info
            .line_numbers
            .line_number(location.start);
        let path = diagnostic_source_path(module, self.source.project_root);
        format!("{path}:{line}")
    }

    pub(super) fn lower_runtime_failure(
        &mut self,
        failure: RuntimeFailure,
        message: Option<&'module TypedExpr>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let (kind, default_message) = match failure {
            RuntimeFailure::LetAssert => (
                "let assert",
                "Pattern match failed, no pattern matched the value.",
            ),
            RuntimeFailure::Assert => ("assert", "Assertion failed."),
            RuntimeFailure::Panic => ("panic", "`panic` expression evaluated."),
            RuntimeFailure::Todo => (
                "todo",
                "`todo` expression evaluated. This code has not yet been implemented.",
            ),
        };
        let prefix = format!("{}: {kind}: ", self.source_location(location));
        let message = match message {
            Some(message) => format!(
                "{} .. {}",
                quote_string(&prefix),
                self.lower_expression(message)?,
            ),
            None => quote_string(&format!("{prefix}{default_message}")),
        };
        Ok(format!("error({message}, 0)"))
    }

    pub(super) fn lower_echo(
        &mut self,
        value: &str,
        message: Option<&'module TypedExpr>,
        type_: Arc<Type>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let function = RuntimeFunction::Echo;
        self.runtime_functions.insert(function);
        let message = match message {
            Some(message) => self.lower_expression(message)?,
            None => "nil".to_owned(),
        };
        let location = quote_string(&self.source_location(location));
        let shape = render_type_shape(type_, self.source);
        Ok(render_single_value_call(
            function.name(),
            &format!("{value}, {message}, {location}, {shape}"),
        ))
    }

    pub(super) fn lower_echo_expression(
        &mut self,
        expression: Option<&'module TypedExpr>,
        message: Option<&'module TypedExpr>,
        type_: Arc<Type>,
        location: SrcSpan,
    ) -> Result<String, CompileModuleError> {
        let Some(expression) = expression else {
            return Err(self.refuse(location, LuauRefusal::EchoWithoutPipelineValue));
        };
        let value = self.lower_expression(expression)?;
        self.lower_echo(&value, message, type_, location)
    }
}

pub(super) fn render_failure_check(unmatched: &str, failure: &str) -> String {
    format!("if {unmatched} then\n{}\nend", indent_lines(failure))
}

fn diagnostic_source_path(module: &Module, project_root: Option<&Utf8Path>) -> String {
    let path = module.input_path.as_path();
    let Some(root) = project_root else {
        return path.as_str().to_owned();
    };
    for (parents, ancestor) in root.ancestors().enumerate() {
        if let Ok(relative) = path.strip_prefix(ancestor) {
            return format!("{}{relative}", "../".repeat(parents));
        }
    }
    format!("{}:src/{}.gleam", module.ast.type_info.package, module.name)
}

const INSPECT_VARIANT_DEPTH: u8 = 4;

#[derive(Clone)]
struct BoundType<'environment> {
    type_: Arc<Type>,
    environment: &'environment TypeEnvironment<'environment>,
}

impl<'environment> BoundType<'environment> {
    fn new(type_: Arc<Type>, environment: &'environment TypeEnvironment<'environment>) -> Self {
        Self { type_, environment }
    }
}

struct TypeEnvironment<'environment> {
    bindings: BTreeMap<u64, BoundType<'environment>>,
}

impl TypeEnvironment<'_> {
    fn empty() -> Self {
        Self {
            bindings: BTreeMap::new(),
        }
    }
}

pub(super) fn render_type_shape(type_: Arc<Type>, source: &ModuleSource<'_>) -> String {
    let empty_environment = TypeEnvironment::empty();
    render_bound_type_shape(
        BoundType::new(type_, &empty_environment),
        source,
        INSPECT_VARIANT_DEPTH,
    )
}

fn resolve_bound_type(mut bound: BoundType<'_>) -> BoundType<'_> {
    loop {
        let collapsed = collapse_links(bound.type_);
        let generic_id = match collapsed.as_ref() {
            Type::Var { type_: variable } => match *variable.borrow() {
                TypeVar::Generic { id } => Some(id),
                TypeVar::Unbound { .. } | TypeVar::Link { .. } => None,
            },
            Type::Named { .. } | Type::Fn { .. } | Type::Tuple { .. } => None,
        };
        if let Some(id) = generic_id
            && let Some(replacement) = bound.environment.bindings.get(&id).cloned()
        {
            bound = replacement;
            continue;
        }
        return BoundType::new(collapsed, bound.environment);
    }
}

fn render_result_shape(
    arguments: &[Arc<Type>],
    environment: &TypeEnvironment<'_>,
    source: &ModuleSource<'_>,
    remaining_variant_depth: u8,
) -> String {
    let [ok_type, error_type] = arguments else {
        return "nil".to_owned();
    };
    let ok_shape = render_bound_type_shape(
        BoundType::new(ok_type.clone(), environment),
        source,
        remaining_variant_depth,
    );
    let error_shape = render_bound_type_shape(
        BoundType::new(error_type.clone(), environment),
        source,
        remaining_variant_depth,
    );
    format!("{{ \"variants\", {{ \"Ok\", 1, {ok_shape} }}, {{ \"Error\", 1, {error_shape} }} }}")
}

#[derive(Clone, Copy)]
struct NamedType<'a> {
    defining_module: &'a str,
    name: &'a str,
    arguments: &'a [Arc<Type>],
}

fn find_type_constructors<'module>(
    source: &ModuleSource<'module>,
    named: NamedType<'_>,
) -> Option<&'module TypeVariantConstructors> {
    if named.defining_module == source.module.name.as_str()
        && let Some(constructors) = source
            .module
            .ast
            .type_info
            .types_value_constructors
            .get(named.name)
    {
        return Some(constructors);
    }
    source
        .checked
        .module_interfaces
        .get(named.defining_module)
        .and_then(|module| module.types_value_constructors.get(named.name))
}

fn render_named_type_shape(
    named: NamedType<'_>,
    environment: &TypeEnvironment<'_>,
    source: &ModuleSource<'_>,
    remaining_variant_depth: u8,
) -> String {
    let Some(next_depth) = remaining_variant_depth.checked_sub(1) else {
        return "nil".to_owned();
    };
    if named.defining_module.is_empty() {
        if named.name == "Result" {
            return render_result_shape(named.arguments, environment, source, next_depth);
        }
        return "nil".to_owned();
    }
    let Some(constructors) = find_type_constructors(source, named) else {
        return "nil".to_owned();
    };
    let variant_environment = TypeEnvironment {
        bindings: constructors
            .type_parameters_ids
            .iter()
            .zip(named.arguments)
            .map(|(&id, argument)| (id, BoundType::new(argument.clone(), environment)))
            .collect(),
    };
    let mut shape = vec!["\"variants\"".to_owned()];
    shape.extend(constructors.variants.iter().map(|variant| {
        let mut fields = vec![
            quote_string(&variant.name),
            variant.parameters.len().to_string(),
        ];
        fields.extend(variant.parameters.iter().map(|parameter| {
            // The field's own collection shape is known even for a recursive variant.
            render_bound_type_shape(
                BoundType::new(parameter.type_.clone(), &variant_environment),
                source,
                next_depth,
            )
        }));
        format!("{{ {} }}", fields.join(", "))
    }));
    format!("{{ {} }}", shape.join(", "))
}

fn render_bound_type_shape(
    bound: BoundType<'_>,
    source: &ModuleSource<'_>,
    remaining_variant_depth: u8,
) -> String {
    let bound = resolve_bound_type(bound);
    if bound.type_.is_nil() {
        return "{ \"nil\" }".to_owned();
    }
    if let Some(element) = bound.type_.list_type() {
        let element = render_bound_type_shape(
            BoundType::new(element, bound.environment),
            source,
            remaining_variant_depth,
        );
        return format!("{{ \"list\", {element} }}");
    }
    if let Type::Tuple { elements } = bound.type_.as_ref() {
        let mut shape = vec![elements.len().to_string()];
        shape.extend(elements.iter().cloned().map(|element| {
            render_bound_type_shape(
                BoundType::new(element, bound.environment),
                source,
                remaining_variant_depth,
            )
        }));
        return format!("{{ {} }}", shape.join(", "));
    }
    if let Type::Named {
        module: defining_module,
        name,
        arguments,
        ..
    } = bound.type_.as_ref()
    {
        return render_named_type_shape(
            NamedType {
                defining_module,
                name,
                arguments,
            },
            bound.environment,
            source,
            remaining_variant_depth,
        );
    }
    "nil".to_owned()
}

pub(super) fn render_echo(name: &str) -> String {
    let list = render_echo_list();
    let bit_array = render_echo_bit_array();
    let variant = render_echo_variant();
    format!(
        r##"local function gleam_inspect_echo(value, shape, active)
    local head
    if shape then
        head = shape[1]
    end
    if value == nil then
        if head == "list" then
            return "[]"
        elseif head == "nil" then
            return "Nil"
        end
        return "//luau(nil)"
    elseif value == true then
        return "True"
    elseif value == false then
        return "False"
    end

    local kind = type(value)
    if kind == "string" then
        return string.format("%q", value)
    elseif kind == "function" then
        return "//fn(...) {{ ... }}"
    elseif kind ~= "table" then
        return tostring(value)
    end
    local mt = getmetatable(value)
    if mt ~= nil and mt.__gleam_kind == "bit_array" then
{bit_array}
    elseif active[value] then
        return "//luau(circular reference)"
    end

    active[value] = true
    local parts = {{}}
    local tag = rawget(value, "{VARIANT_TAG}")
    local printed
    if head == "list" or rawget(value, "{LIST_FIRST}") ~= nil or rawget(value, "{LIST_REST}") ~= nil then
{list}
    elseif tag ~= nil then
{variant}
    else
        local count = rawlen(value)
        if type(head) == "number" then
            count = head
        end
        for index = 1, count do
            local element
            if shape then
                element = shape[index + 1]
            end
            parts[index] = gleam_inspect_echo(rawget(value, index), element, active)
        end
        printed = "#(" .. table.concat(parts, ", ") .. ")"
    end
    active[value] = nil
    return printed
end

local function {name}(value, message, location, shape)
    if message ~= nil then
        location = location .. " " .. message
    end
    print(location .. "\n" .. gleam_inspect_echo(value, shape, {{}}))
    return value
end

"##
    )
}

fn render_echo_list() -> String {
    format!(
        r#"        local item = value
        local element
        if shape then
            element = shape[2]
        end
        local cells = {{ value }}
        while true do
            parts[#parts + 1] = gleam_inspect_echo(rawget(item, "{LIST_FIRST}"), element, active)
            item = rawget(item, "{LIST_REST}")
            if item == nil then
                break
            elseif type(item) ~= "table" then
                parts[#parts + 1] = gleam_inspect_echo(item, nil, active)
                break
            elseif active[item] then
                parts[#parts + 1] = "//luau(circular reference)"
                break
            end
            active[item] = true
            cells[#cells + 1] = item
        end
        for _, cell in cells do
            active[cell] = nil
        end
        printed = "[" .. table.concat(parts, ", ") .. "]""#
    )
}

fn render_echo_bit_array() -> &'static str {
    r#"        local bit_size = value.bit_size
        if bit_size == 0 then
            return "<<>>"
        end
        local byte_size = math.floor((bit_size + 7) / 8)
        local bit_parts = table.create(byte_size)
        local buf = value.buf
        local buf_len = buffer.len(buf)
        local base_offset = value.bit_offset
        for i = 0, byte_size - 1 do
            local abs_bit = base_offset + i * 8
            local byte_idx = math.floor(abs_bit / 8)
            local bit_off = abs_bit % 8
            local byte
            if bit_off == 0 then
                byte = buffer.readu8(buf, byte_idx)
            else
                local hi = bit32.band(bit32.lshift(buffer.readu8(buf, byte_idx), bit_off), 0xFF)
                local lo = 0
                if byte_idx + 1 < buf_len then
                    lo = bit32.rshift(buffer.readu8(buf, byte_idx + 1), 8 - bit_off)
                end
                byte = bit32.bor(hi, lo)
            end
            if i == byte_size - 1 and bit_size % 8 ~= 0 then
                local trailing = bit_size % 8
                bit_parts[i + 1] = tostring(bit32.rshift(byte, 8 - trailing)) .. ":size(" .. tostring(trailing) .. ")"
            else
                bit_parts[i + 1] = tostring(byte)
            end
        end
        return "<<" .. table.concat(bit_parts, ", ") .. ">>""#
}

fn render_echo_variant() -> &'static str {
    r#"        local variant
        if head == "variants" then
            variant = shape[tag + 2]
        end
        if variant then
            for index = 1, variant[2] do
                parts[index] = gleam_inspect_echo(rawget(value, index), variant[index + 2], active)
            end
            printed = variant[1]
            if variant[2] > 0 then
                printed ..= "(" .. table.concat(parts, ", ") .. ")"
            end
        else
            local indices = {}
            for index in next, value do
                if type(index) == "number" then
                    indices[#indices + 1] = index
                end
            end
            table.sort(indices)
            for position, index in indices do
                parts[position] = tostring(index) .. " = " .. gleam_inspect_echo(rawget(value, index), nil, active)
            end
            printed = "Variant tag " .. tostring(tag) .. " {" .. table.concat(parts, ", ") .. "}"
        end"#
}
