use full_moon::{
    ast::{
        Block, CompoundAssignment, Expression, Field, FunctionBody, LastStmt, Parameter, Stmt, Var,
    },
    node::Node,
    tokenizer::{Position, TokenReference},
};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Debug, serde::Serialize)]
pub(super) struct Finding {
    line: usize,
    column: usize,
    reason: String,
}

impl Finding {
    pub(super) fn at(node: &impl Node, reason: impl Into<String>) -> Self {
        let start = node.start_position();
        Self {
            line: start.map_or(1, Position::line),
            column: start.map_or(1, Position::character),
            reason: reason.into(),
        }
    }
}

type Translation<T> = Result<T, Finding>;

mod function;
mod term;

use function::translate_function;
pub(super) use term::{Scalar, Term, binary, expression, unary};

pub(super) fn name(token: &TokenReference) -> String {
    token.token().to_string()
}

pub(super) fn literal(expr: &Expression) -> Option<(&'static str, String)> {
    if !matches!(
        expr,
        Expression::Number(_) | Expression::String(_) | Expression::Symbol(_)
    ) {
        return None;
    }
    let value = expression(expr, &Scope::new()).ok()?;
    Some((value.kind.gleam(), value.source))
}

const LOOP_PREFIX: &str = "run_loop_";

#[derive(Clone)]
struct Binding {
    spelling: String,
    kind: Scalar,
}

#[derive(Clone)]
pub(super) struct Scope {
    bindings: BTreeMap<String, Binding>,
    occupied: BTreeSet<String>,
}

impl Scope {
    pub(super) const fn new() -> Self {
        Self {
            bindings: BTreeMap::new(),
            occupied: BTreeSet::new(),
        }
    }

    pub(super) fn reserve(&mut self, spelling: String) {
        self.occupied.insert(spelling);
    }

    pub(super) fn insert(&mut self, original_name: String, kind: Scalar) -> String {
        let mut preferred = original_name.clone();
        if !gleam_name(&preferred) || preferred.starts_with(LOOP_PREFIX) {
            preferred = format!("v_{}", preferred.to_ascii_lowercase());
        }
        self.bind(original_name, preferred, kind)
    }

    fn bind(&mut self, original_name: String, preferred: String, kind: Scalar) -> String {
        let spelling = allocate_name(&mut self.occupied, preferred);
        self.bindings.insert(
            original_name,
            Binding {
                spelling: spelling.clone(),
                kind,
            },
        );
        spelling
    }
}

fn allocate_name(occupied: &mut BTreeSet<String>, preferred: String) -> String {
    if occupied.insert(preferred.clone()) {
        return preferred;
    }
    let mut suffix = 2_usize;
    loop {
        let spelling = format!("{preferred}_{suffix}");
        if occupied.insert(spelling.clone()) {
            return spelling;
        }
        suffix += 1;
    }
}

fn variable(token: &TokenReference, scope: &Scope) -> Translation<Term> {
    let id = name(token);
    match scope.bindings.get(&id) {
        Some(binding) => Ok(Term::new(binding.spelling.clone(), binding.kind)),
        None => Err(Finding::at(
            token,
            format!("captures {id} outside the function"),
        )),
    }
}

fn only<T>(mut entries: impl Iterator<Item = T>, node: &impl Node) -> Translation<T> {
    match (entries.next(), entries.next()) {
        (Some(one), None) => Ok(one),
        _ => Err(Finding::at(node, "requires Luau's multiple-value rules")),
    }
}

fn assignment(stmt: &Stmt, scope: &mut Scope) -> Translation<String> {
    let (spelling, value) = match stmt {
        Stmt::LocalAssignment(local) => {
            let id = only(local.names().iter(), stmt)?;
            let value = expression(only(local.expressions().iter(), stmt)?, scope)?;
            if let Some(Some(spec)) = local.type_specifiers().next()
                && Scalar::read(spec)? != value.kind
            {
                return Err(Finding::at(
                    spec,
                    "initializer disagrees with its annotation",
                ));
            }
            let original_name = name(id);
            if scope.bindings.contains_key(&original_name) {
                return Err(Finding::at(id, "local shadows a binding"));
            }
            let spelling = scope.insert(original_name, value.kind);
            (spelling, value.source)
        }
        Stmt::Assignment(set) => {
            let Var::Name(id) = only(set.variables().iter(), stmt)? else {
                return Err(Finding::at(stmt, "shared table mutation"));
            };
            let binding = variable(id, scope)?;
            let value = expression(only(set.expressions().iter(), stmt)?, scope)?;
            (binding.source, value.typed(binding.kind, stmt)?)
        }
        Stmt::CompoundAssignment(set) => {
            let Var::Name(id) = set.lhs() else {
                return Err(Finding::at(stmt, "shared table mutation"));
            };
            let op = compound_operator(set);
            let binding = variable(id, scope)?;
            let value = binary(
                &binding,
                op.trim_end_matches('='),
                &expression(set.rhs(), scope)?,
                stmt,
            )?;
            (binding.source, value.typed(binding.kind, stmt)?)
        }
        Stmt::Do(_)
        | Stmt::FunctionCall(_)
        | Stmt::FunctionDeclaration(_)
        | Stmt::GenericFor(_)
        | Stmt::If(_)
        | Stmt::LocalFunction(_)
        | Stmt::NumericFor(_)
        | Stmt::Repeat(_)
        | Stmt::While(_)
        | Stmt::ConstAssignment(_)
        | Stmt::ConstFunction(_)
        | Stmt::ExportedTypeDeclaration(_)
        | Stmt::TypeDeclaration(_)
        | Stmt::ExportedTypeFunction(_)
        | Stmt::ExportedLocalAssignment(_)
        | Stmt::ExportedConstAssignment(_)
        | Stmt::ExportedFunction(_)
        | Stmt::TypeFunction(_)
        | _ => return Err(Finding::at(stmt, "statement needs the native runtime")),
    };
    Ok(format!("let {spelling} = {value}"))
}

fn compound_operator(set: &CompoundAssignment) -> String {
    name(set.compound_operator().token())
}

fn returned(block: &Block) -> Translation<&Expression> {
    let Some(LastStmt::Return(ret)) = block.last_stmt() else {
        return Err(Finding::at(block, "no explicit return"));
    };
    only(ret.returns().iter(), ret)
}

#[derive(Default)]
struct NumericInputs {
    names: BTreeSet<String>,
}

fn without_parentheses(mut expr: &Expression) -> &Expression {
    while let Expression::Parentheses { expression, .. } = expr {
        expr = expression;
    }
    expr
}

fn numeric_operand(inputs: &mut NumericInputs, expr: &Expression) {
    if let Expression::Var(Var::Name(id)) = without_parentheses(expr) {
        inputs.names.insert(name(id));
    }
}

impl full_moon::visitors::Visitor for NumericInputs {
    fn visit_expression(&mut self, expr: &Expression) {
        if let Expression::BinaryOperator { lhs, binop, rhs } = expr {
            let operator = name(binop.token());
            let has_numeric_literal = matches!(without_parentheses(lhs), Expression::Number(_))
                || matches!(without_parentheses(rhs), Expression::Number(_));
            if matches!(operator.as_str(), "+" | "-" | "*")
                || has_numeric_literal && matches!(operator.as_str(), "<" | ">" | "<=" | ">=")
            {
                numeric_operand(self, lhs);
                numeric_operand(self, rhs);
            }
        }
        if let Expression::UnaryOperator { unop, expression } = expr
            && name(unop.token()) == "-"
        {
            numeric_operand(self, expression);
        }
    }

    fn visit_compound_assignment(&mut self, set: &CompoundAssignment) {
        if matches!(compound_operator(set).as_str(), "+=" | "-=" | "*=")
            && let Var::Name(id) = set.lhs()
        {
            self.names.insert(name(id));
            numeric_operand(self, set.rhs());
        }
    }
}

#[derive(Clone, Copy)]
enum ParameterTyping {
    Annotated,
    Inferred,
}

struct Signature {
    declaration: String,
    arguments: String,
    result: Scalar,
    scope: Scope,
    typing: ParameterTyping,
}

fn signature(export: &str, body: &FunctionBody) -> Translation<Signature> {
    if !gleam_name(export) || body.generics().is_some() {
        return Err(Finding::at(body, "generic or incompatible export name"));
    }
    let mut scope = Scope::new();
    scope.reserve(export.to_owned());
    let mut inferred = NumericInputs::default();
    if body.type_specifiers().any(|ty| ty.is_none()) {
        full_moon::visitors::Visit::visit(body.block(), &mut inferred);
    }
    let mut typing = ParameterTyping::Annotated;
    let mut params = Vec::new();
    let mut arguments = Vec::new();
    for (param, spec) in body.parameters().iter().zip(body.type_specifiers()) {
        let Parameter::Name(id) = param else {
            return Err(Finding::at(param, "variadic parameter"));
        };
        let key = name(id);
        if scope.bindings.contains_key(&key) {
            return Err(Finding::at(id, "ambiguous parameter name"));
        }
        let parameter = if let Some(spec) = spec {
            let kind = Scalar::read(spec)?;
            Binding {
                spelling: scope.insert(key, kind),
                kind,
            }
        } else {
            if !inferred.names.contains(&key) {
                return Err(Finding::at(id, "unconstrained parameter"));
            }
            typing = ParameterTyping::Inferred;
            let spelling = format!("v_{}", key.to_ascii_lowercase());
            Binding {
                spelling: scope.bind(key, spelling, Scalar::Number),
                kind: Scalar::Number,
            }
        };
        params.push(format!(
            "{}: {}",
            parameter.spelling,
            parameter.kind.gleam()
        ));
        arguments.push(parameter.spelling);
    }
    let result = match body.return_type() {
        Some(spec) => Scalar::read(spec)?,
        None => infer_return(body.block(), &scope)?,
    };
    Ok(Signature {
        declaration: format!(
            "pub fn {export}({}) -> {}",
            params.join(", "),
            result.gleam()
        ),
        arguments: arguments.join(", "),
        result,
        scope,
        typing,
    })
}

fn infer_return(block: &Block, scope: &Scope) -> Translation<Scalar> {
    let mut locals = scope.clone();
    for stmt in block.stmts() {
        drop(assignment(stmt, &mut locals)?);
    }
    Ok(expression(returned(block)?, &locals)?.kind)
}

pub(super) fn direct_function(export: &str, body: &FunctionBody) -> Option<String> {
    let signature = signature(export, body).ok()?;
    let source = translate_function(export, body, signature, &mut BTreeSet::new()).ok()?;
    if source.loop_declarations.is_empty() {
        return Some(source.declaration);
    }
    None
}

fn gleam_name(id: &str) -> bool {
    valid_name(id) && gleam_core::parse::lexer::string_to_keyword(id).is_none()
}

pub(super) fn valid_name(id: &str) -> bool {
    id.starts_with(|c: char| c.is_ascii_lowercase())
        && id
            .bytes()
            .all(|b| b.is_ascii_lowercase() || b == b'_' || b.is_ascii_digit())
}

pub(super) fn typed_exports(block: &Block) -> Translation<BTreeMap<String, &FunctionBody>> {
    exports(
        block,
        block.stmts().filter(|stmt| {
            !matches!(
                stmt,
                Stmt::TypeDeclaration(_) | Stmt::ExportedTypeDeclaration(_)
            )
        }),
    )
}

fn exports<'a>(
    block: &'a Block,
    mut statements: impl Iterator<Item = &'a Stmt>,
) -> Translation<BTreeMap<String, &'a FunctionBody>> {
    let mut exports = BTreeMap::new();
    let result = returned(block)?;
    match result {
        Expression::TableConstructor(table) if statements.next().is_none() => {
            for field in table.fields() {
                let Field::NameKey { key, value, .. } = field else {
                    return Err(Finding::at(field, "computed export"));
                };
                let Expression::Function(function) = value.as_ref() else {
                    return Err(Finding::at(field, "non-function export"));
                };
                if exports.insert(name(key), function.body()).is_some() {
                    return Err(Finding::at(key, "duplicate export"));
                }
            }
        }
        Expression::Var(Var::Name(id)) => {
            let Some(Stmt::LocalAssignment(init)) = statements.next() else {
                return Err(Finding::at(block, "native module initialization"));
            };
            let binding = only(init.names().iter(), init)?;
            if name(binding) != name(id)
                || !matches!(only(init.expressions().iter(),init)?,Expression::TableConstructor(t) if t.fields().is_empty())
            {
                return Err(Finding::at(init, "expected an empty export table"));
            }
            for stmt in statements {
                let Stmt::FunctionDeclaration(decl) = stmt else {
                    return Err(Finding::at(stmt, "native module state or initialization"));
                };
                let mut names = decl.name().names().iter();
                match (
                    names.next(),
                    names.next(),
                    names.next(),
                    decl.name().method_name(),
                ) {
                    (Some(owner), Some(key), None, None) if name(owner) == name(id) => {
                        if exports.insert(name(key), decl.body()).is_some() {
                            return Err(Finding::at(key, "duplicate export"));
                        }
                    }
                    _ => return Err(Finding::at(stmt, "method or nested export")),
                }
            }
        }
        Expression::BinaryOperator { .. }
        | Expression::Parentheses { .. }
        | Expression::UnaryOperator { .. }
        | Expression::Function(_)
        | Expression::FunctionCall(_)
        | Expression::IfExpression(_)
        | Expression::InterpolatedString(_)
        | Expression::TableConstructor(_)
        | Expression::Number(_)
        | Expression::String(_)
        | Expression::Symbol(_)
        | Expression::TypeAssertion { .. }
        | Expression::Var(_)
        | _ => return Err(Finding::at(result, "native module result")),
    }
    if exports.is_empty() {
        return Err(Finding::at(result, "empty module"));
    }
    Ok(exports)
}

pub(super) enum Module {
    Gleam(String),
    Aliased {
        code: String,
        adapter: String,
    },
    Native {
        bindings: String,
        native_exports: BTreeMap<String, Finding>,
        translated: Vec<String>,
    },
}

#[derive(Clone, Copy)]
enum ExportNames {
    Original,
    Prefixed,
}

fn export_names(functions: &BTreeMap<String, &FunctionBody>) -> ExportNames {
    if functions
        .keys()
        .any(|id| gleam_core::parse::lexer::string_to_keyword(id).is_some())
    {
        return ExportNames::Prefixed;
    }
    ExportNames::Original
}

pub(super) fn module(block: &Block, leaf: &str) -> Translation<Module> {
    let mut code = String::new();
    let mut native_exports = BTreeMap::new();
    let mut translated = Vec::new();
    let functions = exports(block, block.stmts())?;
    let export_names = export_names(&functions);
    let functions = functions
        .into_iter()
        .map(|(export, body)| {
            let internal = export_name(&export, export_names);
            (export, internal, body)
        })
        .collect::<Vec<_>>();
    let mut names = functions
        .iter()
        .map(|(_, internal, _)| internal.clone())
        .collect();
    for (export, internal, body) in functions {
        let signature = signature(&internal, body)?;
        let typing = signature.typing;
        let declaration = signature.declaration.clone();

        match translate_function(&internal, body, signature, &mut names) {
            Ok(function) => {
                for helper in function.loop_declarations {
                    code.push_str(&helper);
                }
                code.push_str(&function.declaration);
                translated.push(export);
            }
            Err(finding) => match typing {
                ParameterTyping::Annotated => {
                    use std::fmt::Write as _;
                    writeln!(
                        code,
                        "@external(javascript, \"roblox:./{leaf}\", \"{export}\")\n{declaration}",
                    )
                    .map_err(|error| Finding::at(body, error.to_string()))?;
                    native_exports.insert(export, finding);
                }
                ParameterTyping::Inferred => return Err(finding),
            },
        }
    }
    if !native_exports.is_empty() {
        return Ok(Module::Native {
            bindings: code,
            native_exports,
            translated,
        });
    }
    match export_names {
        ExportNames::Original => Ok(Module::Gleam(code)),
        ExportNames::Prefixed => {
            let fields = translated
                .iter()
                .map(|id| format!("[\"{id}\"] = m.{}", export_name(id, export_names)))
                .collect::<Vec<_>>()
                .join(",\n");
            let adapter =
                format!("local m = require(\"./{leaf}_impl\")\nreturn {{\n{fields}\n}}\n");
            Ok(Module::Aliased { code, adapter })
        }
    }
}

fn export_name(source: &str, names: ExportNames) -> String {
    match names {
        ExportNames::Original => source.to_owned(),
        ExportNames::Prefixed => format!("export_{source}"),
    }
}
