use super::super::translate::{self, Finding, Scalar, Scope as ScalarScope, Term, name};
use super::shape::{self, Choice, Record};
use full_moon::{
    ast::{Expression, Field, Index, Prefix, Suffix, TableConstructor, Var, VarExpression},
    node::Node,
};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone)]
pub(super) enum Binding {
    Scalar { code: String, kind: Scalar },
    Optional { code: String, kind: Scalar },
    Choice { code: String, choice: Choice },
    InputRecord { code: String, record: Record },
    FreshRecord { code: String, record: Record },
    Missing,
}

pub(super) type Bindings = BTreeMap<String, Binding>;

pub(super) fn nil(expression: &Expression) -> bool {
    matches!(expression, Expression::Symbol(token) if name(token) == "nil")
}

pub(super) fn grouped(mut expression: &Expression) -> &Expression {
    while let Expression::Parentheses {
        expression: inner, ..
    } = expression
    {
        expression = inner;
    }
    expression
}

pub(super) fn variable<'scope>(
    expression: &Expression,
    scope: &'scope Bindings,
) -> Option<&'scope Binding> {
    let Expression::Var(Var::Name(token)) = grouped(expression) else {
        return None;
    };
    scope.get(&name(token))
}

fn field_access(expression: &VarExpression, scope: &Bindings) -> Result<Term, Finding> {
    let Prefix::Name(record_name) = expression.prefix() else {
        return Err(Finding::at(
            expression,
            "record read requires a named binding",
        ));
    };
    let mut suffixes = expression.suffixes();
    let source_name = match (suffixes.next(), suffixes.next()) {
        (Some(Suffix::Index(Index::Dot { name: field, .. })), None) => name(field),
        (
            Some(Suffix::Index(Index::Brackets {
                expression: key, ..
            })),
            None,
        ) => {
            let Expression::String(literal) = grouped(key) else {
                return Err(Finding::at(key.as_ref(), "computed record key"));
            };
            shape::string(literal)?
        }
        _ => {
            return Err(Finding::at(
                expression,
                "record read requires one fixed field",
            ));
        }
    };
    let (code, record, call) = match scope.get(&name(record_name)) {
        Some(Binding::InputRecord { code, record }) => (code, record, "()"),
        Some(Binding::FreshRecord { code, record }) => (code, record, ""),
        Some(
            Binding::Scalar { .. }
            | Binding::Optional { .. }
            | Binding::Choice { .. }
            | Binding::Missing,
        )
        | None => {
            return Err(Finding::at(
                record_name,
                "field read needs a proven record binding",
            ));
        }
    };
    let field = record
        .fields
        .iter()
        .find(|field| field.source_name == source_name)
        .ok_or_else(|| {
            Finding::at(
                expression,
                format!("record has no scalar field {source_name:?}"),
            )
        })?;
    Ok(Term::new(
        format!("{code}.{}{call}", field.label),
        field.scalar,
    ))
}

pub(super) fn scalar(expression: &Expression, scope: &Bindings) -> Result<Term, Finding> {
    match grouped(expression) {
        Expression::Var(Var::Name(token)) => match scope.get(&name(token)) {
            Some(Binding::Scalar { code, kind }) => Ok(Term::new(code.clone(), *kind)),
            Some(Binding::Choice { code, choice }) => Ok(Term::new(
                format!("{}({code})", choice.text_function),
                Scalar::Text,
            )),
            Some(Binding::Optional { .. } | Binding::Missing) => Err(Finding::at(
                token,
                "optional value needs a present-value branch",
            )),
            Some(Binding::InputRecord { .. } | Binding::FreshRecord { .. }) | None => {
                Err(Finding::at(
                    token,
                    "scalar expression would let a record or capture escape",
                ))
            }
        },
        Expression::Var(Var::Expression(expression)) => field_access(expression, scope),
        Expression::BinaryOperator { lhs, binop, rhs } => translate::binary(
            &scalar(lhs, scope)?,
            binop.to_string().trim(),
            &scalar(rhs, scope)?,
            expression,
        ),
        Expression::UnaryOperator {
            unop,
            expression: operand,
        } => translate::unary(
            &scalar(operand, scope)?,
            unop.to_string().trim(),
            expression,
        ),
        Expression::String(token) => Ok(Term::new(
            format!("{:?}", shape::string(token)?),
            Scalar::Text,
        )),
        Expression::Number(_) | Expression::Symbol(_) => {
            translate::expression(expression, &ScalarScope::new())
        }
        Expression::Parentheses { .. }
        | Expression::Function(_)
        | Expression::FunctionCall(_)
        | Expression::IfExpression(_)
        | Expression::InterpolatedString(_)
        | Expression::TableConstructor(_)
        | Expression::TypeAssertion { .. }
        | Expression::Var(_)
        | _ => Err(Finding::at(expression, "expression needs the Luau runtime")),
    }
}

pub(super) fn choice(
    expression: &Expression,
    expected: &Choice,
    scope: &Bindings,
) -> Result<String, Finding> {
    if let Some(Binding::Choice { code, choice }) = variable(expression, scope) {
        if choice == expected {
            return Ok(code.clone());
        }
        let mut arms = Vec::new();
        for alternative in &choice.alternatives {
            let target = choice_member(expected, &alternative.text, expression)?;
            arms.push(format!("{} -> {target}", alternative.constructor));
        }
        return Ok(format!("case {code} {{\n{}\n}}", arms.join("\n")));
    }
    let Expression::String(token) = grouped(expression) else {
        return Err(Finding::at(
            expression,
            "expected a named choice or a literal member",
        ));
    };
    let source = shape::string(token)?;
    Ok(choice_member(expected, &source, token)?.to_owned())
}

fn choice_member<'shape>(
    expected: &'shape Choice,
    text: &str,
    node: &impl Node,
) -> Result<&'shape str, Finding> {
    expected
        .alternatives
        .iter()
        .find(|alternative| alternative.text == text)
        .map(|alternative| alternative.constructor.as_str())
        .ok_or_else(|| {
            Finding::at(
                node,
                format!("literal {text:?} is outside the declared union"),
            )
        })
}

pub(super) fn optional(
    expression: &Expression,
    kind: Scalar,
    scope: &Bindings,
) -> Result<String, Finding> {
    if nil(grouped(expression)) || matches!(variable(expression, scope), Some(Binding::Missing)) {
        return Ok("None".to_owned());
    }
    if let Some(Binding::Optional { code, kind: actual }) = variable(expression, scope)
        && *actual == kind
    {
        return Ok(code.clone());
    }
    let value = scalar(expression, scope)?;
    if value.kind != kind {
        return Err(Finding::at(
            expression,
            "optional value disagrees with its annotated scalar",
        ));
    }
    Ok(format!("Some(value: {})", value.source))
}

fn literal_field(field: &Field) -> Result<(String, &Expression), Finding> {
    match field {
        Field::NameKey { key, value, .. } => Ok((name(key), value)),
        Field::ExpressionKey { key, value, .. } => {
            let Expression::String(literal) = grouped(key) else {
                return Err(Finding::at(key.as_ref(), "computed record key"));
            };
            Ok((shape::string(literal)?, value))
        }
        Field::NoKey(_) | _ => Err(Finding::at(field, "record requires named scalar fields")),
    }
}

pub(super) struct FreshRecord {
    pub(super) shape: Record,
    pub(super) code: String,
}

pub(super) fn fresh_record(
    table: &TableConstructor,
    label: &str,
    scope: &Bindings,
) -> Result<FreshRecord, Finding> {
    if table.fields().is_empty() {
        return Err(Finding::at(
            table,
            "empty record has no fixed scalar fields",
        ));
    }
    let mut fields = Vec::new();
    let mut arguments = Vec::new();
    let mut seen = BTreeSet::new();
    for (ordinal, field) in table.fields().iter().enumerate() {
        let (source_name, expression) = literal_field(field)?;
        if !seen.insert(source_name.clone()) {
            return Err(Finding::at(field, "duplicate record key"));
        }
        let term = scalar(expression, scope)?;
        let field = shape::field(source_name, term.kind, ordinal);
        arguments.push(format!("{}: {}", field.label, term.source));
        fields.push(field);
    }
    let name = shape::record_name(label, table);
    Ok(FreshRecord {
        code: format!("{name}({})", arguments.join(", ")),
        shape: Record { name, fields },
    })
}

pub(super) fn check_record(
    actual: &Record,
    expected: &Record,
    node: &impl Node,
) -> Result<(), Finding> {
    if actual.fields.len() == expected.fields.len()
        && expected.fields.iter().all(|field| {
            actual.fields.iter().any(|actual_field| {
                actual_field.source_name == field.source_name && actual_field.scalar == field.scalar
            })
        })
    {
        return Ok(());
    }
    Err(Finding::at(
        node,
        "fresh record fields disagree with the annotation",
    ))
}
