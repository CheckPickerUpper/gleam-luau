use super::{
    GleamBlock, ItemFunction, Operation, Parameter, Sequence, SequenceInput, element_type,
    output_type,
};
use crate::cli::migration::translate::{Scalar, Scope, Term, binary, expression, name, valid_name};
use full_moon::{
    ast::{
        Block, Call, Expression, Field, FunctionArgs, FunctionBody, Index, LastStmt,
        LocalAssignment, Parameter as LuauParameter, Prefix, Stmt, Suffix, UnOp, Var,
        luau::{TypeInfo, TypeSpecifier},
        punctuated::Punctuated,
    },
    node::Node,
    tokenizer::{Token, TokenReference, TokenType},
    visitors::{VisitMut, VisitorMut},
};
use std::collections::BTreeSet;

struct LexicalScope {
    names: BTreeSet<String>,
    scalars: Scope,
}

struct BeforeLoop {
    scope: LexicalScope,
    input: SequenceInput,
    scalar_parameters: Vec<Parameter>,
    local_bindings: Vec<String>,
}

struct Iteration<'a> {
    array: String,
    block: &'a Block,
    item: LoopItem<'a>,
}

enum LoopItem<'a> {
    Ipairs {
        index: String,
        value: String,
        annotation: Option<&'a TypeSpecifier>,
    },
    Numeric {
        index: String,
    },
}

struct IndexedItem<'a> {
    array: &'a str,
    index: &'a str,
    replacement: TokenReference,
}

impl VisitorMut for IndexedItem<'_> {
    fn visit_var(&mut self, variable: Var) -> Var {
        if let Some((receiver, key)) = subscript(&variable)
            && receiver == self.array
            && named_expression(key).as_deref() == Some(self.index)
        {
            return Var::Name(self.replacement.clone());
        }
        variable
    }
}

enum ItemAccess<'a> {
    Direct,
    Subscript(IndexedItem<'a>),
}

pub(super) fn read_sequence(body: &FunctionBody) -> Option<Sequence> {
    if body.generics().is_some() {
        return None;
    }
    let statements = body.block().stmts().collect::<Vec<_>>();
    let (loop_statement, before_loop) = statements.split_last()?;
    let (Stmt::LocalAssignment(target), before_target) = before_loop.split_last()? else {
        return None;
    };
    let iteration = read_iteration(loop_statement)?;
    let (target_name, initializer) = local(target)?;
    let Some(LastStmt::Return(returned)) = body.block().last_stmt() else {
        return None;
    };
    if named_expression(single(returned.returns().iter())?)? != target_name {
        return None;
    }
    let reversed = fresh_name(body, "reversed_items");
    let BeforeLoop {
        mut scope,
        input,
        scalar_parameters,
        local_bindings,
    } = read_before_loop(body, &iteration, before_target, &reversed)?;
    if !scope.names.insert(target_name.clone()) {
        return None;
    }
    let scalar = element_type(&input);
    let operation = if matches!(initializer, Expression::TableConstructor(table) if table.fields().is_empty())
    {
        let (item, access) = bind_item(body, &iteration, scalar, &mut scope)?;
        array_operation(
            iteration.block,
            &target_name,
            &item,
            scope,
            &access,
            reversed,
        )?
    } else {
        let seed = expression(initializer, &scope.scalars).ok()?;
        let accumulator = scope.scalars.insert(target_name.clone(), seed.kind);
        let (item, access) = bind_item(body, &iteration, scalar, &mut scope)?;
        let reduce = fold_operation(
            iteration.block,
            &target_name,
            &item,
            scope,
            &access,
            seed.kind,
        )?;
        Operation::Fold {
            accumulator,
            seed: seed.source,
            reduce,
            output: seed.kind,
        }
    };
    let sequence = Sequence {
        input,
        scalar_parameters,
        local_bindings,
        operation,
    };
    let annotations = [
        target.type_specifiers().next().flatten(),
        body.return_type(),
    ];
    for annotation in annotations.into_iter().flatten() {
        let annotated_type = match &sequence.operation {
            Operation::Fold { .. } => Scalar::read(annotation).ok()?,
            Operation::Map { .. } | Operation::Filter { .. } | Operation::FilterMap { .. } => {
                array_type(annotation)?
            }
        };
        if annotated_type != output_type(&sequence) {
            return None;
        }
    }
    Some(sequence)
}

fn read_before_loop(
    body: &FunctionBody,
    iteration: &Iteration<'_>,
    declarations: &[&Stmt],
    reversed: &str,
) -> Option<BeforeLoop> {
    let mut scope = LexicalScope {
        names: BTreeSet::new(),
        scalars: Scope::new(),
    };
    scope.scalars.reserve(reversed.to_owned());
    let mut array_binding = iteration.array.clone();
    if !valid_name(&array_binding)
        || gleam_core::parse::lexer::string_to_keyword(&array_binding).is_some()
    {
        array_binding = fresh_name(body, "items");
    }
    scope.scalars.reserve(array_binding.clone());
    let mut input = None;
    let mut scalar_parameters = Vec::new();
    let mut annotations = body.type_specifiers();
    for (position, parameter) in body.parameters().iter().enumerate() {
        let LuauParameter::Name(token) = parameter else {
            return None;
        };
        let source_name = name(token);
        let annotation = annotations.next().flatten()?;
        if !scope.names.insert(source_name.clone()) {
            return None;
        }
        if source_name == iteration.array {
            match iteration.item {
                LoopItem::Ipairs { .. } => (),
                LoopItem::Numeric { .. } => return None,
            }
            let scalar = array_type(annotation)?;
            input = Some(SequenceInput::Parameter(Parameter {
                position,
                gleam_name: array_binding.clone(),
                scalar,
            }));
        } else {
            let scalar = Scalar::read(annotation).ok()?;
            let gleam_name = scope.scalars.insert(source_name, scalar);
            scalar_parameters.push(Parameter {
                position,
                gleam_name,
                scalar,
            });
        }
    }
    let mut local_bindings = Vec::new();
    for statement in declarations {
        let Stmt::LocalAssignment(declaration) = statement else {
            return None;
        };
        let (local_name, value) = local(declaration)?;
        if local_name == iteration.array {
            if !scope.names.insert(local_name) || input.is_some() {
                return None;
            }
            input = Some(dense_input(declaration, value, &scope.scalars)?);
        } else {
            local_bindings.push(bind_scalar(declaration, &mut scope, &ItemAccess::Direct)?);
        }
    }
    Some(BeforeLoop {
        scope,
        input: input?,
        scalar_parameters,
        local_bindings,
    })
}

fn read_iteration(statement: &Stmt) -> Option<Iteration<'_>> {
    if let Stmt::GenericFor(iteration) = statement {
        let (index, value) = pair(iteration.names().iter())?;
        let Expression::FunctionCall(iterator) = single(iteration.expressions().iter())? else {
            return None;
        };
        let Prefix::Name(callee) = iterator.prefix() else {
            return None;
        };
        if name(callee) != "ipairs" {
            return None;
        }
        let args = call_arguments(single(iterator.suffixes())?)?;
        let mut annotations = iteration.type_specifiers();
        read_scalar_annotation(annotations.next().flatten(), Scalar::Number)?;
        Some(Iteration {
            array: named_expression(single(args.iter())?)?,
            block: iteration.block(),
            item: LoopItem::Ipairs {
                index: name(index),
                value: name(value),
                annotation: annotations.next().flatten(),
            },
        })
    } else if let Stmt::NumericFor(iteration) = statement {
        read_scalar_annotation(iteration.type_specifier(), Scalar::Number)?;
        one(iteration.start())?;
        if let Some(step) = iteration.step() {
            one(step)?;
        }
        Some(Iteration {
            array: length_operand(iteration.end())?,
            block: iteration.block(),
            item: LoopItem::Numeric {
                index: name(iteration.index_variable()),
            },
        })
    } else {
        None
    }
}

fn bind_item<'a>(
    body: &FunctionBody,
    iteration: &'a Iteration<'_>,
    scalar: Scalar,
    scope: &mut LexicalScope,
) -> Option<(String, ItemAccess<'a>)> {
    match &iteration.item {
        LoopItem::Ipairs {
            index,
            value,
            annotation,
        } => {
            read_scalar_annotation(*annotation, scalar)?;
            if scope.names.contains("ipairs")
                || !scope.names.insert(index.clone())
                || !scope.names.insert(value.clone())
            {
                return None;
            }
            let binding = scope.scalars.insert(value.clone(), scalar);
            Some((binding, ItemAccess::Direct))
        }
        LoopItem::Numeric { index } => {
            if !scope.names.insert(index.clone()) {
                return None;
            }
            let item_name = fresh_name(body, "item");
            let replacement = TokenReference::new(
                Vec::new(),
                Token::new(TokenType::Identifier {
                    identifier: item_name.clone().into(),
                }),
                Vec::new(),
            );
            let item = scope.scalars.insert(item_name, scalar);
            let access = ItemAccess::Subscript(IndexedItem {
                array: &iteration.array,
                index,
                replacement,
            });
            Some((item, access))
        }
    }
}

fn fresh_name(body: &FunctionBody, stem: &str) -> String {
    let names = body
        .tokens()
        .filter_map(|token| {
            let TokenType::Identifier { identifier } = token.token().token_type() else {
                return None;
            };
            Some(identifier.as_str())
        })
        .collect::<BTreeSet<_>>();
    let mut name = stem.to_owned();
    while names.contains(name.as_str()) {
        name.push('_');
    }
    name
}

fn dense_input(
    declaration: &LocalAssignment,
    value: &Expression,
    scope: &Scope,
) -> Option<SequenceInput> {
    let Expression::TableConstructor(table) = value else {
        return None;
    };
    let mut annotated = None;
    if let Some(annotation) = declaration.type_specifiers().next().flatten() {
        annotated = Some(array_type(annotation)?);
    }
    let mut elements = Vec::new();
    for field in table.fields() {
        let Field::NoKey(expression_node) = field else {
            return None;
        };
        let value = expression(expression_node, scope).ok()?;
        match annotated {
            Some(expected) if expected != value.kind => return None,
            Some(_) => (),
            None => annotated = Some(value.kind),
        }
        elements.push(value.source);
    }
    Some(SequenceInput::DenseLiteral {
        elements,
        scalar: annotated?,
    })
}

fn array_type(annotation: &TypeSpecifier) -> Option<Scalar> {
    let TypeInfo::Array { type_info, .. } = annotation.type_info() else {
        return None;
    };
    let element_annotation = annotation
        .clone()
        .with_type_info(type_info.as_ref().clone());
    Scalar::read(&element_annotation).ok()
}

fn read_scalar_annotation(annotation: Option<&TypeSpecifier>, scalar: Scalar) -> Option<()> {
    match annotation {
        Some(annotation) if Scalar::read(annotation).ok()? != scalar => None,
        Some(_) | None => Some(()),
    }
}

fn bind_scalar(
    local_assignment: &LocalAssignment,
    scope: &mut LexicalScope,
    access: &ItemAccess<'_>,
) -> Option<String> {
    let (local_name, value) = local(local_assignment)?;
    let value = read_term(value, &scope.scalars, access)?;
    read_scalar_annotation(
        local_assignment.type_specifiers().next().flatten(),
        value.kind,
    )?;
    if !scope.names.insert(local_name.clone()) {
        return None;
    }
    let binding = scope.scalars.insert(local_name, value.kind);
    Some(format!("let {binding} = {}", value.source))
}

fn read_term(value: &Expression, scope: &Scope, access: &ItemAccess<'_>) -> Option<Term> {
    match access {
        ItemAccess::Direct => expression(value, scope).ok(),
        ItemAccess::Subscript(index) => {
            let mut substitution = IndexedItem {
                replacement: index.replacement.clone(),
                ..*index
            };
            let substituted = value.clone().visit_mut(&mut substitution);
            expression(&substituted, scope).ok()
        }
    }
}

fn loop_step<'a>(
    block: &'a Block,
    scope: &mut LexicalScope,
    access: &ItemAccess<'_>,
) -> Option<(&'a Stmt, Vec<String>)> {
    if block.last_stmt().is_some() {
        return None;
    }
    let statements = block.stmts().collect::<Vec<_>>();
    let (step, locals) = statements.split_last()?;
    let local_bindings = locals
        .iter()
        .map(|statement| {
            let Stmt::LocalAssignment(assignment) = statement else {
                return None;
            };
            bind_scalar(assignment, scope, access)
        })
        .collect::<Option<Vec<_>>>()?;
    Some((step, local_bindings))
}

fn array_operation(
    block: &Block,
    target: &str,
    item: &str,
    mut scope: LexicalScope,
    access: &ItemAccess<'_>,
    reversed: String,
) -> Option<Operation> {
    let (step, local_bindings) = loop_step(block, &mut scope, access)?;
    if let Stmt::If(branch) = step {
        if branch.else_if().is_some() || branch.else_block().is_some() {
            return None;
        }
        let condition = read_term(branch.condition(), &scope.scalars, access)?;
        if condition.kind != Scalar::Boolean {
            return None;
        }
        let keep = ItemFunction {
            binding: item.to_owned(),
            body: GleamBlock {
                local_bindings,
                expression: condition.source,
            },
        };
        let (step, branch_locals) = loop_step(branch.block(), &mut scope, access)?;
        let appended = append_term(step, target, &scope, access)?;
        if branch_locals.is_empty() && appended.source == item {
            return Some(Operation::Filter { keep });
        }
        return Some(Operation::FilterMap {
            keep,
            transform: GleamBlock {
                local_bindings: branch_locals,
                expression: appended.source,
            },
            reversed,
            output: appended.kind,
        });
    }
    let appended = append_term(step, target, &scope, access)?;
    Some(Operation::Map {
        transform: ItemFunction {
            binding: item.to_owned(),
            body: GleamBlock {
                local_bindings,
                expression: appended.source,
            },
        },
        output: appended.kind,
    })
}

fn fold_operation(
    block: &Block,
    target: &str,
    item: &str,
    mut scope: LexicalScope,
    access: &ItemAccess<'_>,
    accumulator: Scalar,
) -> Option<ItemFunction> {
    let (step, local_bindings) = loop_step(block, &mut scope, access)?;
    let updated = if let Stmt::Assignment(assignment) = step {
        let Var::Name(binding) = single(assignment.variables().iter())? else {
            return None;
        };
        if name(binding) != target {
            return None;
        }
        read_term(
            single(assignment.expressions().iter())?,
            &scope.scalars,
            access,
        )?
    } else if let Stmt::CompoundAssignment(assignment) = step {
        let Var::Name(binding) = assignment.lhs() else {
            return None;
        };
        if name(binding) != target {
            return None;
        }
        let previous =
            expression(&Expression::Var(Var::Name(binding.clone())), &scope.scalars).ok()?;
        let update = read_term(assignment.rhs(), &scope.scalars, access)?;
        let operator = assignment.compound_operator().to_string();
        binary(&previous, operator.trim().strip_suffix('=')?, &update, step).ok()?
    } else {
        return None;
    };
    if updated.kind != accumulator {
        return None;
    }
    Some(ItemFunction {
        binding: item.to_owned(),
        body: GleamBlock {
            local_bindings,
            expression: updated.source,
        },
    })
}

fn append_term(
    step: &Stmt,
    target: &str,
    scope: &LexicalScope,
    access: &ItemAccess<'_>,
) -> Option<Term> {
    let value = if let Stmt::FunctionCall(call) = step {
        if scope.names.contains("table") {
            return None;
        }
        let Prefix::Name(prefix) = call.prefix() else {
            return None;
        };
        let (Suffix::Index(Index::Dot { name: member, .. }), call) = pair(call.suffixes())? else {
            return None;
        };
        if name(prefix) != "table" || name(member) != "insert" {
            return None;
        }
        let args = call_arguments(call)?.iter().collect::<Vec<_>>();
        match args.as_slice() {
            [array, value] if named_expression(array).as_deref() == Some(target) => *value,
            [array, position, value] if named_expression(array).as_deref() == Some(target) => {
                tail_position(position, target)?;
                *value
            }
            _ => return None,
        }
    } else if let Stmt::Assignment(assignment) = step {
        let (binding, key) = subscript(single(assignment.variables().iter())?)?;
        if binding != target {
            return None;
        }
        tail_position(key, target)?;
        single(assignment.expressions().iter())?
    } else {
        return None;
    };
    read_term(value, &scope.scalars, access)
}

fn tail_position(key: &Expression, target: &str) -> Option<()> {
    let Expression::BinaryOperator { lhs, binop, rhs } = parentheses_contents(key) else {
        return None;
    };
    if binop.to_string().trim() != "+" {
        return None;
    }
    if length_operand(lhs).as_deref() == Some(target) {
        return one(rhs);
    }
    if length_operand(rhs).as_deref() == Some(target) {
        return one(lhs);
    }
    None
}

fn length_operand(expression: &Expression) -> Option<String> {
    let Expression::UnaryOperator {
        unop: UnOp::Hash(_),
        expression,
    } = parentheses_contents(expression)
    else {
        return None;
    };
    named_expression(expression)
}

fn one(expression: &Expression) -> Option<()> {
    let Expression::Number(number) = parentheses_contents(expression) else {
        return None;
    };
    match name(number).as_str() {
        "1" | "1.0" => Some(()),
        _ => None,
    }
}

fn parentheses_contents(mut expression: &Expression) -> &Expression {
    while let Expression::Parentheses {
        expression: inner, ..
    } = expression
    {
        expression = inner;
    }
    expression
}

fn named_expression(expression: &Expression) -> Option<String> {
    let Expression::Var(Var::Name(token)) = parentheses_contents(expression) else {
        return None;
    };
    Some(name(token))
}

fn subscript(variable: &Var) -> Option<(String, &Expression)> {
    let Var::Expression(variable) = variable else {
        return None;
    };
    let Prefix::Name(receiver) = variable.prefix() else {
        return None;
    };
    let Suffix::Index(Index::Brackets { expression, .. }) = single(variable.suffixes())? else {
        return None;
    };
    Some((name(receiver), expression))
}

fn call_arguments(suffix: &Suffix) -> Option<&Punctuated<Expression>> {
    let Suffix::Call(Call::AnonymousCall(args)) = suffix else {
        return None;
    };
    let FunctionArgs::Parentheses { arguments, .. } = args.as_ref() else {
        return None;
    };
    Some(arguments)
}

fn local(assignment: &LocalAssignment) -> Option<(String, &Expression)> {
    Some((
        name(single(assignment.names().iter())?),
        single(assignment.expressions().iter())?,
    ))
}

fn single<T>(mut parts: impl Iterator<Item = T>) -> Option<T> {
    match (parts.next(), parts.next()) {
        (Some(part), None) => Some(part),
        _ => None,
    }
}

fn pair<T>(mut parts: impl Iterator<Item = T>) -> Option<(T, T)> {
    match (parts.next(), parts.next(), parts.next()) {
        (Some(first), Some(second), None) => Some((first, second)),
        _ => None,
    }
}
