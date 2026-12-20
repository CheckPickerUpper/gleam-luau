use super::super::translate::{Finding, Scalar, name, valid_name};
use super::{
    boundary::Declarations,
    shape::{self, Aliases, Choice, Record, Shape},
    value::{self, Binding, Bindings},
};
use full_moon::{
    ast::{
        Block, ElseIf, Expression, FunctionBody, If, LastStmt, LocalAssignment, Parameter, Stmt,
        Var, luau::ElseIfExpression,
    },
    node::Node,
    tokenizer::TokenReference,
};

pub(super) struct Function {
    pub(super) parameters: Vec<Argument>,
    pub(super) result: ReturnShape,
    pub(super) gleam: String,
    pub(super) declarations: Declarations,
}

pub(super) struct Argument {
    pub(super) name: String,
    pub(super) shape: Shape,
}

#[derive(PartialEq, Eq)]
pub(super) enum ReturnShape {
    Scalar(Scalar),
    Optional(Scalar),
    Choice(Choice),
    FreshRecord(Record),
}

struct Returned {
    shape: ReturnShape,
    code: String,
}

fn one<T>(mut values: impl Iterator<Item = T>, node: &impl Node) -> Result<T, Finding> {
    match (values.next(), values.next()) {
        (Some(value), None) => Ok(value),
        _ => Err(Finding::at(node, "typed lowering needs exactly one value")),
    }
}

fn gleam_binding(token: &TokenReference) -> String {
    let spelling = name(token);
    if valid_name(&spelling) {
        return format!("v_{spelling}");
    }
    format!("binding_at_{}", shape::position(token))
}

fn bind_parameter(parameter: &Argument) -> Binding {
    let code = parameter.name.clone();
    match &parameter.shape {
        Shape::Scalar(kind) => Binding::Scalar { code, kind: *kind },
        Shape::Optional(kind) => Binding::Optional { code, kind: *kind },
        Shape::Choice(choice) => Binding::Choice {
            code,
            choice: choice.clone(),
        },
        Shape::Record(record) => Binding::InputRecord {
            code,
            record: record.clone(),
        },
    }
}

fn type_name(shape: &Shape) -> String {
    match shape {
        Shape::Scalar(kind) => kind.gleam().to_owned(),
        Shape::Optional(kind) => format!("Option({})", kind.gleam()),
        Shape::Choice(choice) => choice.name.clone(),
        Shape::Record(record) => shape::input_record_name(record),
    }
}

fn return_name(shape: &ReturnShape) -> String {
    match shape {
        ReturnShape::Scalar(kind) => kind.gleam().to_owned(),
        ReturnShape::Optional(kind) => format!("Option({})", kind.gleam()),
        ReturnShape::Choice(choice) => choice.name.clone(),
        ReturnShape::FreshRecord(record) => record.name.clone(),
    }
}

struct Lowering<'source> {
    aliases: &'source Aliases<'source>,
    result: Option<Shape>,
    declarations: Declarations,
}

pub(super) fn lower(
    export: &str,
    body: &FunctionBody,
    aliases: &Aliases<'_>,
) -> Result<Function, Finding> {
    if body.generics().is_some() {
        return Err(Finding::at(body, "generic function boundary"));
    }
    let result = body
        .return_type()
        .map(|spec| shape::read(spec.type_info(), aliases, "ResultValue"))
        .transpose()?;
    let mut lowering = Lowering {
        aliases,
        result,
        declarations: Declarations::default(),
    };
    let mut scope = Bindings::new();
    let mut parameters = Vec::new();
    for (parameter, annotation) in body.parameters().iter().zip(body.type_specifiers()) {
        let (Parameter::Name(token), Some(annotation)) = (parameter, annotation) else {
            return Err(Finding::at(
                parameter,
                "typed function parameters need scalar or shape annotations",
            ));
        };
        let spelling = name(token);
        let argument = Argument {
            name: gleam_binding(token),
            shape: shape::read(annotation.type_info(), aliases, &spelling)?,
        };
        lowering.declarations.argument(&argument.shape);
        if scope.insert(spelling, bind_parameter(&argument)).is_some() {
            return Err(Finding::at(token, "duplicate parameter"));
        }
        parameters.push(argument);
    }
    if parameters.len() != body.parameters().len() {
        return Err(Finding::at(body, "missing parameter annotation"));
    }
    let returned = lowering.block(body.block(), scope)?;
    lowering.declarations.result(&returned.shape);
    let arguments = parameters
        .iter()
        .map(|argument| format!("{}: {}", argument.name, type_name(&argument.shape)))
        .collect::<Vec<_>>()
        .join(", ");
    let gleam = format!(
        "pub fn {export}({arguments}) -> {} {{\n{}\n}}\n",
        return_name(&returned.shape),
        returned.code
    );
    Ok(Function {
        parameters,
        result: returned.shape,
        gleam,
        declarations: lowering.declarations,
    })
}

enum NilBranch {
    Missing,
    Present,
}

struct OptionalCondition<'scope> {
    name: String,
    code: &'scope str,
    scalar: Scalar,
    when_true: NilBranch,
}

fn optional_condition<'scope>(
    condition: &Expression,
    scope: &'scope Bindings,
) -> Option<OptionalCondition<'scope>> {
    let (variable, when_true) = optional_guard(value::grouped(condition), scope)?;
    let Binding::Optional { code, kind } = scope.get(&variable)? else {
        return None;
    };
    Some(OptionalCondition {
        name: variable,
        code,
        scalar: *kind,
        when_true,
    })
}

fn optional_guard(condition: &Expression, scope: &Bindings) -> Option<(String, NilBranch)> {
    if let Expression::Var(Var::Name(token)) = condition
        && let Some(Binding::Optional {
            kind: Scalar::Number | Scalar::Text,
            ..
        }) = scope.get(&name(token))
    {
        return Some((name(token), NilBranch::Present));
    }
    let Expression::BinaryOperator { lhs, binop, rhs } = condition else {
        return None;
    };
    let operation = binop.to_string();
    let when_true = match operation.trim() {
        "==" => NilBranch::Missing,
        "~=" => NilBranch::Present,
        _ => return None,
    };
    let variable = match (value::grouped(lhs), value::grouped(rhs)) {
        (Expression::Var(Var::Name(token)), missing)
        | (missing, Expression::Var(Var::Name(token)))
            if value::nil(missing) =>
        {
            token
        }
        _ => return None,
    };
    Some((name(variable), when_true))
}

impl Lowering<'_> {
    fn block(&mut self, block: &Block, scope: Bindings) -> Result<Returned, Finding> {
        let statements = block.stmts().collect::<Vec<_>>();
        self.sequence(&statements, block, scope)
    }

    fn sequence(
        &mut self,
        statements: &[&Stmt],
        block: &Block,
        mut scope: Bindings,
    ) -> Result<Returned, Finding> {
        let mut locals = String::new();
        let mut remaining = statements;
        while let Some((&statement, next)) = remaining.split_first() {
            if let Stmt::LocalAssignment(assignment) = statement {
                locals.push_str(&self.local(assignment, &mut scope)?);
            } else if let Stmt::If(branch) = statement {
                let returned = self.branches(branch, next, block, scope)?;
                return Ok(Returned {
                    code: format!("{locals}{}", returned.code),
                    ..returned
                });
            } else {
                return Err(Finding::at(
                    statement,
                    "statement may change or share a typed value",
                ));
            }
            remaining = next;
        }
        let Some(LastStmt::Return(statement)) = block.last_stmt() else {
            return Err(Finding::at(
                block,
                "typed result requires an explicit return",
            ));
        };
        let returned = self.returned(one(statement.returns().iter(), statement)?, &scope)?;
        Ok(Returned {
            code: format!("{locals}{}", returned.code),
            ..returned
        })
    }

    fn branches(
        &mut self,
        branch: &If,
        following: &[&Stmt],
        block: &Block,
        scope: Bindings,
    ) -> Result<Returned, Finding> {
        let alternatives = branch.else_if().map_or(&[][..], Vec::as_slice);
        let fallback = |lowering: &mut Self, scope| match branch.else_block() {
            Some(otherwise) if following.is_empty() && block.last_stmt().is_none() => {
                lowering.block(otherwise, scope)
            }
            Some(otherwise) => Err(Finding::at(
                otherwise,
                "branch with an else must return on every path",
            )),
            None => lowering.sequence(following, block, scope),
        };
        self.branch(
            branch.condition(),
            scope,
            |lowering, scope| lowering.block(branch.block(), scope),
            |lowering, scope| lowering.alternatives(alternatives, scope, fallback),
        )
    }

    fn alternatives(
        &mut self,
        branches: &[ElseIf],
        scope: Bindings,
        fallback: impl FnOnce(&mut Self, Bindings) -> Result<Returned, Finding>,
    ) -> Result<Returned, Finding> {
        let Some((branch, remaining)) = branches.split_first() else {
            return fallback(self, scope);
        };
        self.branch(
            branch.condition(),
            scope,
            |lowering, scope| lowering.block(branch.block(), scope),
            |lowering, scope| lowering.alternatives(remaining, scope, fallback),
        )
    }

    fn branch(
        &mut self,
        condition: &Expression,
        scope: Bindings,
        then: impl FnOnce(&mut Self, Bindings) -> Result<Returned, Finding>,
        otherwise: impl FnOnce(&mut Self, Bindings) -> Result<Returned, Finding>,
    ) -> Result<Returned, Finding> {
        if let Some(guard) = optional_condition(condition, &scope) {
            let present_name = format!("present_at_{}", shape::position(condition));
            let mut present = scope.clone();
            let mut missing = scope.clone();
            present.insert(
                guard.name.clone(),
                Binding::Scalar {
                    code: present_name.clone(),
                    kind: guard.scalar,
                },
            );
            missing.insert(guard.name, Binding::Missing);
            let (present, missing) = match guard.when_true {
                NilBranch::Missing => {
                    let missing = then(self, missing)?;
                    (otherwise(self, present)?, missing)
                }
                NilBranch::Present => (then(self, present)?, otherwise(self, missing)?),
            };
            return choice_branch(
                guard.code,
                &format!("Some(value: {present_name})"),
                present,
                "None",
                &missing,
                condition,
            );
        }
        let term = value::scalar(condition, &scope)?;
        if term.kind != Scalar::Boolean {
            return Err(Finding::at(
                condition,
                "typed condition requires a boolean or a nil comparison",
            ));
        }
        let yes = then(self, scope.clone())?;
        let no = otherwise(self, scope)?;
        choice_branch(&term.source, "True", yes, "False", &no, condition)
    }

    fn local(
        &mut self,
        assignment: &LocalAssignment,
        scope: &mut Bindings,
    ) -> Result<String, Finding> {
        let token = one(assignment.names().iter(), assignment)?;
        let expression = one(assignment.expressions().iter(), assignment)?;
        let spelling = name(token);
        let identifier = gleam_binding(token);
        let annotation = assignment
            .type_specifiers()
            .next()
            .flatten()
            .map(|spec| shape::read(spec.type_info(), self.aliases, &spelling))
            .transpose()?;
        let (binding, initializer) = match (value::grouped(expression), annotation) {
            (Expression::TableConstructor(table), None) => {
                self.local_record(table, &spelling, &identifier, scope, None)?
            }
            (Expression::TableConstructor(table), Some(Shape::Record(record))) => {
                self.local_record(table, &spelling, &identifier, scope, Some(&record))?
            }
            (_, Some(Shape::Record(_))) => {
                return Err(Finding::at(
                    expression,
                    "record alias needs the Luau runtime",
                ));
            }
            (_, Some(Shape::Optional(kind))) => {
                self.declarations.require_option();
                (
                    Binding::Optional {
                        code: identifier.clone(),
                        kind,
                    },
                    value::optional(expression, kind, scope)?,
                )
            }
            (_, Some(Shape::Choice(choice))) => {
                let initializer = value::choice(expression, &choice, scope)?;
                self.declarations.register_choice(&choice);
                (
                    Binding::Choice {
                        code: identifier.clone(),
                        choice,
                    },
                    initializer,
                )
            }
            (_, annotation @ (None | Some(Shape::Scalar(_)))) => {
                let term = value::scalar(expression, scope)?;
                if let Some(Shape::Scalar(expected)) = annotation
                    && expected != term.kind
                {
                    return Err(Finding::at(
                        expression,
                        "local annotation disagrees with its value",
                    ));
                }
                (
                    Binding::Scalar {
                        code: identifier.clone(),
                        kind: term.kind,
                    },
                    term.source,
                )
            }
        };
        if scope.insert(spelling, binding).is_some() {
            return Err(Finding::at(token, "shadowed local uses the Luau runtime"));
        }
        Ok(format!("let {identifier} = {initializer}\n"))
    }

    fn local_record(
        &mut self,
        table: &full_moon::ast::TableConstructor,
        label: &str,
        identifier: &str,
        scope: &Bindings,
        annotation: Option<&Record>,
    ) -> Result<(Binding, String), Finding> {
        let fresh = value::fresh_record(table, label, scope)?;
        if let Some(expected) = annotation {
            value::check_record(&fresh.shape, expected, table)?;
        }
        self.declarations.local_record(&fresh.shape);
        Ok((
            Binding::FreshRecord {
                code: identifier.to_owned(),
                record: fresh.shape,
            },
            fresh.code,
        ))
    }

    fn returned(&mut self, expression: &Expression, scope: &Bindings) -> Result<Returned, Finding> {
        if let Expression::IfExpression(branch) = value::grouped(expression) {
            let alternatives = branch.else_if_expressions().map_or(&[][..], Vec::as_slice);
            return self.branch(
                branch.condition(),
                scope.clone(),
                |lowering, scope| lowering.returned(branch.if_expression(), &scope),
                |lowering, scope| {
                    lowering.return_alternatives(alternatives, branch.else_expression(), scope)
                },
            );
        }
        match &self.result {
            Some(Shape::Optional(kind)) => {
                return Ok(Returned {
                    shape: ReturnShape::Optional(*kind),
                    code: value::optional(expression, *kind, scope)?,
                });
            }
            Some(Shape::Choice(choice)) => {
                return Ok(Returned {
                    shape: ReturnShape::Choice(choice.clone()),
                    code: value::choice(expression, choice, scope)?,
                });
            }
            Some(Shape::Record(_) | Shape::Scalar(_)) | None => {}
        }
        let variable = value::grouped(expression);
        let record = if let Expression::TableConstructor(table) = variable {
            Some(value::fresh_record(table, "ResultValue", scope)?)
        } else {
            match value::variable(variable, scope) {
                Some(Binding::FreshRecord { code, record }) => Some(value::FreshRecord {
                    shape: record.clone(),
                    code: code.clone(),
                }),
                Some(
                    Binding::Scalar { .. }
                    | Binding::Optional { .. }
                    | Binding::Choice { .. }
                    | Binding::InputRecord { .. }
                    | Binding::Missing,
                )
                | None => None,
            }
        };
        if let Some(fresh) = record {
            match &self.result {
                Some(Shape::Record(expected)) => {
                    value::check_record(&fresh.shape, expected, expression)?;
                }
                Some(Shape::Scalar(_) | Shape::Optional(_) | Shape::Choice(_)) => {
                    return Err(Finding::at(
                        expression,
                        "expected an annotated scalar result",
                    ));
                }
                None => {}
            }
            return Ok(Returned {
                shape: ReturnShape::FreshRecord(fresh.shape),
                code: fresh.code,
            });
        }
        let term = value::scalar(expression, scope)?;
        match &self.result {
            Some(Shape::Scalar(expected)) if *expected == term.kind => {}
            Some(Shape::Scalar(_) | Shape::Record(_) | Shape::Optional(_) | Shape::Choice(_)) => {
                return Err(Finding::at(
                    expression,
                    "return value disagrees with its annotation",
                ));
            }
            None => {}
        }
        Ok(Returned {
            shape: ReturnShape::Scalar(term.kind),
            code: term.source,
        })
    }

    fn return_alternatives(
        &mut self,
        branches: &[ElseIfExpression],
        fallback: &Expression,
        scope: Bindings,
    ) -> Result<Returned, Finding> {
        let Some((branch, remaining)) = branches.split_first() else {
            return self.returned(fallback, &scope);
        };
        self.branch(
            branch.condition(),
            scope,
            |lowering, scope| lowering.returned(branch.expression(), &scope),
            |lowering, scope| lowering.return_alternatives(remaining, fallback, scope),
        )
    }
}

fn choice_branch(
    subject: &str,
    first_pattern: &str,
    first: Returned,
    second_pattern: &str,
    second: &Returned,
    condition: &Expression,
) -> Result<Returned, Finding> {
    if first.shape != second.shape {
        return Err(Finding::at(condition, "branches return different shapes"));
    }
    let code = format!(
        "case {subject} {{\n{first_pattern} -> {{ {} }}\n{second_pattern} -> {{ {} }}\n}}",
        first.code, second.code
    );
    Ok(Returned {
        shape: first.shape,
        code,
    })
}
