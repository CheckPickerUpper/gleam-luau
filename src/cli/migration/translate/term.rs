use super::{Finding, Scope, Translation, name, variable};
use full_moon::{
    ast::{Expression, Var, luau::TypeSpecifier},
    node::Node,
    tokenizer::TokenReference,
};
use gleam_core::ast::BinOp;

#[derive(Clone, Copy, PartialEq, Eq)]
pub(in crate::cli::migration) enum Scalar {
    Number,
    Boolean,
    Text,
}

impl Scalar {
    pub(in crate::cli::migration) const fn gleam(self) -> &'static str {
        match self {
            Self::Number => "Float",
            Self::Boolean => "Bool",
            Self::Text => "String",
        }
    }

    pub(in crate::cli::migration) fn read(spec: &TypeSpecifier) -> Translation<Self> {
        match spec.type_info().to_string().trim() {
            "number" => Ok(Self::Number),
            "boolean" => Ok(Self::Boolean),
            "string" => Ok(Self::Text),
            other => Err(Finding::at(
                spec,
                format!("requires a native representation for {other}"),
            )),
        }
    }
}

#[derive(Clone, Copy)]
enum Grouping {
    Tight,
    Infix(BinOp),
}

#[derive(Clone)]
pub(in crate::cli::migration) struct Term {
    pub(in crate::cli::migration) source: String,
    pub(in crate::cli::migration) kind: Scalar,
    grouping: Grouping,
}

impl Term {
    pub(in crate::cli::migration) const fn new(source: String, kind: Scalar) -> Self {
        Self {
            source,
            kind,
            grouping: Grouping::Tight,
        }
    }

    pub(super) fn typed(self, kind: Scalar, node: &impl Node) -> Translation<String> {
        if self.kind != kind {
            return Err(Finding::at(
                node,
                format!("expected {}, got {}", kind.gleam(), self.kind.gleam()),
            ));
        }
        Ok(self.source)
    }
}

#[derive(Clone, Copy)]
enum Operand {
    Left,
    Right,
}

fn grouping_needed(grouping: Grouping, operator: BinOp, operand: Operand) -> bool {
    match grouping {
        Grouping::Tight => false,
        Grouping::Infix(child) => match operand {
            Operand::Left => child.precedence() < operator.precedence(),
            Operand::Right => child.precedence() <= operator.precedence(),
        },
    }
}

fn infix(left: &Term, operator: BinOp, right: &Term, kind: Scalar) -> Term {
    let mut source = String::new();
    push_operand(
        &mut source,
        left,
        grouping_needed(left.grouping, operator, Operand::Left),
    );
    source.push(' ');
    source.push_str(operator.name());
    source.push(' ');
    push_operand(
        &mut source,
        right,
        grouping_needed(right.grouping, operator, Operand::Right),
    );
    Term {
        source,
        kind,
        grouping: Grouping::Infix(operator),
    }
}

fn push_operand(source: &mut String, term: &Term, grouped: bool) {
    if grouped {
        source.push_str("{ ");
    }
    source.push_str(&term.source);
    if grouped {
        source.push_str(" }");
    }
}

pub(in crate::cli::migration) fn binary(
    left: &Term,
    op: &str,
    right: &Term,
    node: &impl Node,
) -> Translation<Term> {
    use Scalar::{Boolean, Number, Text};
    let (operator, kind) = match (left.kind, right.kind, op) {
        (Number, Number, "+") => (BinOp::AddFloat, Number),
        (Number, Number, "-") => (BinOp::SubFloat, Number),
        (Number, Number, "*") => (BinOp::MultFloat, Number),
        (Number, Number, "<") => (BinOp::LtFloat, Boolean),
        (Number, Number, ">") => (BinOp::GtFloat, Boolean),
        (Number, Number, "<=") => (BinOp::LtEqFloat, Boolean),
        (Number, Number, ">=") => (BinOp::GtEqFloat, Boolean),
        (Boolean, Boolean, "and") => (BinOp::And, Boolean),
        (Boolean, Boolean, "or") => (BinOp::Or, Boolean),
        (Text, Text, "..") => (BinOp::Concatenate, Text),
        (a, b, "==") if a == b => (BinOp::Eq, Boolean),
        (a, b, "~=") if a == b => (BinOp::NotEq, Boolean),
        _ => {
            return Err(Finding::at(
                node,
                format!(
                    "native operator {op} for {} and {}",
                    left.kind.gleam(),
                    right.kind.gleam()
                ),
            ));
        }
    };
    Ok(infix(left, operator, right, kind))
}

pub(in crate::cli::migration) fn unary(
    value: &Term,
    operator: &str,
    node: &impl Node,
) -> Translation<Term> {
    match (operator, value.kind) {
        ("not", Scalar::Boolean) => {
            let mut source = "!".to_owned();
            let grouped = match value.grouping {
                Grouping::Tight => false,
                Grouping::Infix(_) => true,
            };
            push_operand(&mut source, value, grouped);
            Ok(Term::new(source, Scalar::Boolean))
        }
        ("-", Scalar::Number) => Ok(infix(
            &Term::new("-1.0".to_owned(), Scalar::Number),
            BinOp::MultFloat,
            value,
            Scalar::Number,
        )),
        _ => Err(Finding::at(node, "native unary operator")),
    }
}

fn decimal(token: &TokenReference) -> Translation<Term> {
    let literal = name(token);
    let whole = literal.split('.').next().map_or("", |part| part);
    if !literal.bytes().all(|b| b.is_ascii_digit() || b == b'.')
        || whole.is_empty()
        || literal.ends_with('.')
        || (whole.starts_with('0') && whole.len() > 1)
    {
        return Err(Finding::at(token, "non-decimal or abbreviated literal"));
    }
    if literal.contains('.') {
        return Ok(Term::new(literal, Scalar::Number));
    }
    Ok(Term::new(format!("{literal}.0"), Scalar::Number))
}

pub(in crate::cli::migration) fn expression(expr: &Expression, scope: &Scope) -> Translation<Term> {
    match expr {
        Expression::Var(Var::Name(id)) => variable(id, scope),
        Expression::Parentheses {
            expression: inner, ..
        } => expression(inner, scope),
        Expression::BinaryOperator { lhs, binop, rhs } => binary(
            &expression(lhs, scope)?,
            &name(binop.token()),
            &expression(rhs, scope)?,
            expr,
        ),
        Expression::Number(token) => decimal(token),
        Expression::String(token) => {
            let raw = name(token);
            let inner = raw
                .strip_prefix('"')
                .and_then(|s| s.strip_suffix('"'))
                .filter(|s| !s.contains('\\'))
                .ok_or_else(|| Finding::at(token, "native string escape or delimiter"))?;
            Ok(Term::new(format!("\"{inner}\""), Scalar::Text))
        }
        Expression::Symbol(token) => {
            let source = match name(token).as_str() {
                "true" => "True",
                "false" => "False",
                _ => return Err(Finding::at(token, "non-boolean symbol")),
            };
            Ok(Term::new(source.to_owned(), Scalar::Boolean))
        }
        Expression::UnaryOperator {
            unop,
            expression: operand,
        } => unary(&expression(operand, scope)?, &name(unop.token()), expr),
        Expression::Function(_)
        | Expression::FunctionCall(_)
        | Expression::IfExpression(_)
        | Expression::InterpolatedString(_)
        | Expression::TableConstructor(_)
        | Expression::TypeAssertion { .. }
        | Expression::Var(_)
        | _ => Err(Finding::at(expr, "expression requires Luau evaluation")),
    }
}
