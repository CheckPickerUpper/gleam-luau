use std::{collections::BTreeMap, sync::Arc};

use ecow::EcoString;
use gleam_core::type_::{Type, TypeVar, TypeVariantConstructors, collapse_links};

use super::ModuleEmitter;
use crate::{
    luau::{
        module_model::ModuleSource,
        syntax::{
            FunctionLiteral, LuauCall, indent_lines, quote_string, render_function_literal,
            render_single_value_call,
        },
    },
    variant_layout::{StandardVariant, VariantFieldKey, variant_field_keys},
};

const INSPECT_VARIANT_DEPTH: u8 = 4;
const MAX_INLINE_SHAPE_DEPTH: usize = 16;
const MAX_INLINE_SHAPE_TABLE_LEN: usize = 16;
pub(super) const MAX_INLINE_SHAPE_REGISTERS: usize = 44;

enum ShapeNode {
    Nil,
    Str(String),
    Int(usize),
    /// The position of an unlabelled variant field, the key its value sits under.
    Position(u64),
    Table(Vec<ShapeNode>),
}

#[derive(Clone, Copy)]
struct ShapeInlineMetrics {
    depth: usize,
    max_table_len: usize,
    registers: usize,
}

fn measure_shape_node(node: &ShapeNode) -> ShapeInlineMetrics {
    match node {
        ShapeNode::Nil | ShapeNode::Str(_) | ShapeNode::Int(_) | ShapeNode::Position(_) => {
            ShapeInlineMetrics {
                depth: 0,
                max_table_len: 0,
                registers: 1,
            }
        }
        ShapeNode::Table(items) => {
            let mut max_child_depth: usize = 0;
            let mut max_table_len = items.len();
            let mut peak_registers = items.len().saturating_add(2);
            for (index, item) in items.iter().enumerate() {
                let child = measure_shape_node(item);
                max_child_depth = max_child_depth.max(child.depth);
                max_table_len = max_table_len.max(child.max_table_len);
                let live_during_child = index.saturating_add(2).saturating_add(child.registers);
                peak_registers = peak_registers.max(live_during_child);
            }
            ShapeInlineMetrics {
                depth: max_child_depth.saturating_add(1),
                max_table_len,
                registers: peak_registers,
            }
        }
    }
}

const fn shape_fits_inline(metrics: ShapeInlineMetrics) -> bool {
    metrics.depth < MAX_INLINE_SHAPE_DEPTH
        && metrics.max_table_len <= MAX_INLINE_SHAPE_TABLE_LEN
        && metrics.registers <= MAX_INLINE_SHAPE_REGISTERS
}

fn render_inline_shape(node: &ShapeNode) -> String {
    match node {
        ShapeNode::Nil => "nil".to_owned(),
        ShapeNode::Str(value) => quote_string(value),
        ShapeNode::Int(value) => value.to_string(),
        ShapeNode::Position(position) => position.to_string(),
        ShapeNode::Table(items) => {
            if items.is_empty() {
                return "{}".to_owned();
            }
            let rendered = items
                .iter()
                .map(render_inline_shape)
                .collect::<Vec<_>>()
                .join(", ");
            format!("{{ {rendered} }}")
        }
    }
}

struct ShapeSpillBuilder {
    next_slot: usize,
    statements: Vec<String>,
}

impl ShapeSpillBuilder {
    fn allocate_slot(&mut self) -> String {
        self.next_slot = self.next_slot.saturating_add(1);
        format!("gleam_shape[{}]", self.next_slot)
    }

    fn emit_node(&mut self, node: &ShapeNode) -> String {
        match node {
            ShapeNode::Nil => "nil".to_owned(),
            ShapeNode::Str(value) => quote_string(value),
            ShapeNode::Int(value) => value.to_string(),
            ShapeNode::Position(position) => position.to_string(),
            ShapeNode::Table(items) => {
                if shape_fits_inline(measure_shape_node(node)) {
                    return render_inline_shape(node);
                }
                if items.len() <= MAX_INLINE_SHAPE_TABLE_LEN {
                    let rendered_items = items
                        .iter()
                        .map(|item| self.emit_node(item))
                        .collect::<Vec<_>>();
                    let slot = self.allocate_slot();
                    let table = rendered_items.join(", ");
                    self.statements.push(format!("{slot} = {{ {table} }}"));
                    return slot;
                }
                let mut lines = Vec::with_capacity(items.len().saturating_add(2));
                lines.push(format!("local gleam_t = table.create({})", items.len()));
                for (index, item) in items.iter().enumerate() {
                    let value = self.emit_node(item);
                    lines.push(format!("gleam_t[{}] = {value}", index.saturating_add(1)));
                }
                let slot = self.allocate_slot();
                lines.push(format!("{slot} = gleam_t"));
                let block = indent_lines(&lines.join("\n"));
                self.statements.push(format!("do\n{block}\nend"));
                slot
            }
        }
    }
}

fn render_shape_initializer(shape: &ShapeNode) -> String {
    if shape_fits_inline(measure_shape_node(shape)) {
        return render_inline_shape(shape);
    }
    let mut builder = ShapeSpillBuilder {
        next_slot: 0,
        statements: Vec::new(),
    };
    let root = builder.emit_node(shape);
    let mut body = String::from("local gleam_shape = {}\n");
    for statement in builder.statements {
        body.push_str(&statement);
        body.push('\n');
    }
    body.push_str("return ");
    body.push_str(&root);
    let function = render_function_literal(FunctionLiteral {
        parameters: "",
        body: &body,
    });
    render_single_value_call(LuauCall {
        function: &function,
        arguments: "",
    })
}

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

impl ModuleEmitter<'_, '_> {
    pub(super) fn lower_type_shape(&mut self, type_: Arc<Type>) -> String {
        let empty_environment = TypeEnvironment::empty();
        let shape = build_bound_type_shape(
            BoundType::new(type_, &empty_environment),
            self.source,
            INSPECT_VARIANT_DEPTH,
        );
        match shape {
            ShapeNode::Nil => "nil".to_owned(),
            ShapeNode::Str(_)
            | ShapeNode::Int(_)
            | ShapeNode::Position(_)
            | ShapeNode::Table(_) => {
                let initializer = render_shape_initializer(&shape);
                self.intern_chunk_constant(initializer)
            }
        }
    }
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

fn build_result_shape(
    arguments: &[Arc<Type>],
    environment: &TypeEnvironment<'_>,
    source: &ModuleSource<'_>,
    remaining_variant_depth: u8,
) -> ShapeNode {
    let [ok_type, error_type] = arguments else {
        return ShapeNode::Nil;
    };
    let ok_shape = build_bound_type_shape(
        BoundType::new(ok_type.clone(), environment),
        source,
        remaining_variant_depth,
    );
    let error_shape = build_bound_type_shape(
        BoundType::new(error_type.clone(), environment),
        source,
        remaining_variant_depth,
    );
    let payload_key = || variant_field_key_node(VariantFieldKey::Positional { position: 1 });
    ShapeNode::Table(vec![
        ShapeNode::Str("variants".to_owned()),
        ShapeNode::Table(vec![
            ShapeNode::Str(<&'static str>::from(StandardVariant::ResultOk).to_owned()),
            ShapeNode::Int(1),
            payload_key(),
            ok_shape,
        ]),
        ShapeNode::Table(vec![
            ShapeNode::Str(<&'static str>::from(StandardVariant::ResultError).to_owned()),
            ShapeNode::Int(1),
            payload_key(),
            error_shape,
        ]),
    ])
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

fn build_named_type_shape(
    named: NamedType<'_>,
    environment: &TypeEnvironment<'_>,
    source: &ModuleSource<'_>,
    remaining_variant_depth: u8,
) -> ShapeNode {
    let Some(next_depth) = remaining_variant_depth.checked_sub(1) else {
        return ShapeNode::Nil;
    };
    if named.defining_module.is_empty() {
        if named.name == "Result" {
            return build_result_shape(named.arguments, environment, source, next_depth);
        }
        return ShapeNode::Nil;
    }
    let Some(constructors) = find_type_constructors(source, named) else {
        return ShapeNode::Nil;
    };
    if constructors.variants.is_empty() {
        return ShapeNode::Nil;
    }
    let variant_environment = TypeEnvironment {
        bindings: constructors
            .type_parameters_ids
            .iter()
            .zip(named.arguments)
            .map(|(&id, argument)| (id, BoundType::new(argument.clone(), environment)))
            .collect(),
    };
    let mut shape = Vec::with_capacity(constructors.variants.len().saturating_add(1));
    shape.push(ShapeNode::Str("variants".to_owned()));
    shape.extend(constructors.variants.iter().map(|variant| {
        let field_keys = variant_field_keys(
            variant
                .parameters
                .iter()
                .map(|parameter| parameter.label.as_ref().map(EcoString::as_str)),
        );
        let mut fields =
            Vec::with_capacity(variant.parameters.len().saturating_mul(2).saturating_add(2));
        fields.push(ShapeNode::Str(variant.name.as_str().to_owned()));
        fields.push(ShapeNode::Int(variant.parameters.len()));
        for (parameter, key) in variant.parameters.iter().zip(field_keys) {
            fields.push(variant_field_key_node(key));
            // The field's own collection shape is known even for a recursive variant.
            fields.push(build_bound_type_shape(
                BoundType::new(parameter.type_.clone(), &variant_environment),
                source,
                next_depth,
            ));
        }
        ShapeNode::Table(fields)
    }));
    ShapeNode::Table(shape)
}

fn variant_field_key_node(key: VariantFieldKey<'_>) -> ShapeNode {
    match key {
        VariantFieldKey::Labelled { label } => ShapeNode::Str(label.to_owned()),
        VariantFieldKey::Positional { position } => ShapeNode::Position(position),
    }
}

fn build_bound_type_shape(
    bound: BoundType<'_>,
    source: &ModuleSource<'_>,
    remaining_variant_depth: u8,
) -> ShapeNode {
    let bound = resolve_bound_type(bound);
    if bound.type_.is_nil() {
        return ShapeNode::Table(vec![ShapeNode::Str("nil".to_owned())]);
    }
    if let Some(element) = bound.type_.list_type() {
        let element = build_bound_type_shape(
            BoundType::new(element, bound.environment),
            source,
            remaining_variant_depth,
        );
        return ShapeNode::Table(vec![ShapeNode::Str("list".to_owned()), element]);
    }
    if let Type::Tuple { elements } = bound.type_.as_ref() {
        let mut shape = Vec::with_capacity(elements.len().saturating_add(1));
        shape.push(ShapeNode::Int(elements.len()));
        shape.extend(elements.iter().cloned().map(|element| {
            build_bound_type_shape(
                BoundType::new(element, bound.environment),
                source,
                remaining_variant_depth,
            )
        }));
        return ShapeNode::Table(shape);
    }
    if let Type::Named {
        module: defining_module,
        name,
        arguments,
        ..
    } = bound.type_.as_ref()
    {
        return build_named_type_shape(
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
    ShapeNode::Nil
}
