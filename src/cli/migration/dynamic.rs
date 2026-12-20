mod bindings;
mod calls;
mod records;
mod returns;
use super::translate::{Finding, name};
use bindings::{LOADERS, Names, adapter_names, claim, generated_name, lexical_names};
use full_moon::visitors::{Visit, Visitor};
use full_moon::{
    ast::{Block, Expression, Field, Index, LastStmt, Prefix, Stmt, Suffix, TableConstructor, Var},
    node::Node,
    tokenizer::TokenReference,
};
use gleam_core::parse::{Token, lexer::make_tokenizer};
use std::{
    cell::RefCell,
    collections::{BTreeMap, BTreeSet},
    rc::Rc,
};

type Result<T> = std::result::Result<T, Finding>;
const RUNTIME: &str = include_str!("runtime.luau");
const OPERATIONS: &str = include_str!("operations.gleam");

fn runtime_signatures() -> impl Iterator<Item = &'static str> {
    RUNTIME
        .lines()
        .filter_map(|line| line.strip_prefix("-- fn "))
}

struct TypedOperation {
    name: &'static str,
    source: &'static str,
    builtin: Option<&'static str>,
}

fn typed_operations() -> impl Iterator<Item = TypedOperation> {
    OPERATIONS.split("\n\n").filter_map(|source| {
        let (attribute, signature) = source.split_once("\nfn ")?;
        let (name, _) = signature.split_once('(')?;
        let builtin = attribute
            .strip_prefix("@external(javascript, \"roblox:global\", \"")
            .and_then(|target| target.strip_suffix("\")"));
        Some(TypedOperation {
            name,
            source,
            builtin,
        })
    })
}

pub(super) struct Program {
    pub(super) code: String,
    pub(super) adapter: String,
    pub(super) operations: BTreeSet<&'static str>,
}

pub(super) fn runtime_for(operations: &BTreeSet<&str>) -> std::result::Result<String, String> {
    let tree = full_moon::parse_fallible(RUNTIME, full_moon::LuaVersion::luau())
        .into_result()
        .map_err(|errors| format!("invalid runtime: {errors:?}"))?;
    let mut needed = operations.clone();
    let mut output = String::new();
    for (stmt, punctuation) in tree.nodes().stmts_with_semicolon() {
        if let Stmt::FunctionDeclaration(decl) = stmt
            && let Some(member) = decl.name().names().iter().last()
            && !needed.remove(name(member).as_str())
        {
            continue;
        }
        output.push_str(&stmt.to_string());
        if let Some(semi) = punctuation {
            output.push_str(&semi.to_string());
        }
    }
    if !needed.is_empty() {
        return Err(format!("missing operations: {needed:?}"));
    }
    if let Some(ret) = tree.nodes().last_stmt() {
        output.push_str(&ret.to_string());
    }
    Ok(output)
}

pub(super) fn module(block: &Block, leaf: &str) -> Result<Program> {
    if !matches!(block.last_stmt(), Some(LastStmt::Return(_))) {
        return Err(Finding::at(block, "module needs an explicit return"));
    }
    let mut writes = Writes::default();
    block.visit(&mut writes);
    let typed = typed_operations().collect::<Vec<_>>();
    let builtins = typed
        .iter()
        .filter_map(|operation| operation.builtin.map(|global| (global, operation.name)))
        .collect();
    let mut scope = Scope {
        builtins: Rc::new(builtins),
        records: Rc::new(records::infer(block)),
        declarations: Rc::new(RefCell::new(BTreeSet::new())),
        writes: Rc::new(writes),
        fixed: Rc::new(RefCell::new(BTreeSet::new())),
        adapter: Rc::new(RefCell::new(Adapter {
            names: adapter_names(std::iter::empty()),
            fields: Vec::new(),
            requirements: BTreeMap::new(),
        })),
        names: RefCell::new(lexical_names(typed.iter().map(|operation| operation.name))),
        locals: BTreeMap::new(),
        varargs: None,
    };
    let body = scope.module_body(block)?;
    let mentions = mentioned_functions(&body);
    let mut code = String::from("pub type Value\npub type Cell\npub type Pack\npub type Flow\n");
    let mut operations = BTreeSet::new();
    for signature in runtime_signatures() {
        if let Some((id, _)) = signature.split_once('(')
            && mentions.contains(id)
        {
            operations.insert(id);
            let declaration = format!(
                "@external(javascript, \"roblox:./migration_runtime\", \"{id}\")\nfn {signature}\n"
            );
            code.push_str(&declaration);
        }
    }
    for operation in typed {
        if mentions.contains(operation.name) {
            code.push_str(operation.source.trim_end());
            code.push('\n');
        }
    }
    for declaration in scope.declarations.borrow().iter() {
        code.push_str(declaration);
        code.push('\n');
    }
    for arity in scope.fixed.borrow().iter() {
        operations.insert("fixed");
        let params = vec!["Value"; *arity].join(", ");
        let declaration = format!(
            "@external(javascript, \"roblox:./migration_runtime\", \"fixed\")\nfn migration_fixed_{arity}(callback: fn({params}) -> Flow) -> Value\n"
        );
        code.push_str(&declaration);
    }
    let adapter = scope.adapter.borrow();
    let (parameter, argument) = if adapter.fields.is_empty() {
        (String::new(), String::new())
    } else {
        code.push_str("pub type Adapter\n");
        (
            format!("{LOADERS}: Adapter"),
            format!("{{\n{}\n}}", adapter.fields.join(",\n")),
        )
    };
    Ok(Program {
        code: format!("{code}\npub fn start({parameter}) -> Value {{ {body} }}\n"),
        adapter: format!("return require(\"./{leaf}_impl\").start({argument})\n"),
        operations,
    })
}

fn mentioned_functions(body: &str) -> BTreeSet<ecow::EcoString> {
    let mut mentions = BTreeSet::new();
    let mut previous = None;
    for token in make_tokenizer(body) {
        match token {
            Ok((_, Token::Name { name }, _)) => previous = Some(name),
            Ok((_, Token::LeftParen, _)) => mentions.extend(previous.take()),
            _ => previous = None,
        }
    }
    mentions
}
fn key(token: &TokenReference) -> String {
    format!("from_string(\"{}\")", name(token))
}
fn string(token: &TokenReference) -> Result<String> {
    let raw = name(token);
    let inner = ['"', '\'']
        .into_iter()
        .find_map(|quote| raw.strip_prefix(quote)?.strip_suffix(quote))
        .ok_or_else(|| Finding::at(token, "long string literal"))?;
    let mut out = String::new();
    let mut chars = inner.chars();
    while let Some(c) = chars.next() {
        match c {
            '"' => out.push_str("\\\""),
            '\\' => match chars.next() {
                Some('\'') => out.push('\''),
                Some(ch @ ('"' | 'n' | 't' | 'r' | '\\')) => {
                    out.push('\\');
                    out.push(ch);
                }
                _ => return Err(Finding::at(token, "unsupported string escape")),
            },
            _ => out.push(c),
        }
    }
    Ok(format!("from_string(\"{out}\")"))
}
fn number(token: &TokenReference) -> Result<String> {
    let raw = name(token).replace('_', "");
    let n = raw
        .parse::<f64>()
        .ok()
        .filter(|n| n.is_finite())
        .ok_or_else(|| Finding::at(token, "unsupported number literal"))?;
    let decimal = n.to_string();
    let suffix = if decimal.contains('.') { "" } else { ".0" };
    Ok(format!("from_float({decimal}{suffix})"))
}
fn binary(left: &str, op: &str, right: &str, node: &impl Node) -> Result<String> {
    let function = match op {
        "+" => "plus",
        "-" => "minus",
        "*" => "times",
        "/" => "divide",
        "//" => "floor_div",
        "%" => "modulo",
        "^" => "power",
        ".." => "join_text",
        "==" => "equal",
        "~=" => "unequal",
        "<" => "less",
        ">" => "greater",
        "<=" => "at_most",
        ">=" => "at_least",
        "and" => return Ok(format!("both({left},fn() {{ {right} }})")),
        "or" => return Ok(format!("either({left},fn() {{ {right} }})")),
        _ => return Err(Finding::at(node, format!("unsupported operator {op}"))),
    };
    Ok(format!("{function}({left},{right})"))
}

#[derive(Default)]
struct Writes(BTreeSet<String>);
impl Writes {
    fn record(&mut self, target: &Var) {
        if let Var::Name(id) = target {
            self.0.insert(name(id));
        }
    }
}
impl Visitor for Writes {
    fn visit_assignment(&mut self, set: &full_moon::ast::Assignment) {
        for var in set.variables() {
            self.record(var);
        }
    }
    fn visit_compound_assignment(&mut self, set: &full_moon::ast::CompoundAssignment) {
        self.record(set.lhs());
    }
    fn visit_local_function(&mut self, decl: &full_moon::ast::LocalFunction) {
        let local = name(decl.name());
        if decl.body().tokens().any(|token| name(token) == local) {
            self.0.insert(local);
        }
    }
    fn visit_function_declaration(&mut self, decl: &full_moon::ast::FunctionDeclaration) {
        if decl.name().method_name().is_none()
            && decl.name().names().len() == 1
            && let Some(id) = decl.name().names().iter().next()
        {
            self.0.insert(name(id));
        }
    }
}

#[derive(Clone)]
enum Binding {
    Fixed(String),
    Mutable(String),
    RecordCollection(records::Collection),
}

#[derive(Clone)]
struct Scope {
    builtins: Rc<BTreeMap<&'static str, &'static str>>,
    records: Rc<BTreeMap<String, records::Shape>>,
    declarations: Rc<RefCell<BTreeSet<String>>>,
    writes: Rc<Writes>,
    fixed: Rc<RefCell<BTreeSet<usize>>>,
    adapter: Rc<RefCell<Adapter>>,
    names: RefCell<Names>,
    locals: BTreeMap<String, Binding>,
    varargs: Option<String>,
}

struct Adapter {
    names: Names,
    fields: Vec<String>,
    requirements: BTreeMap<String, String>,
}

#[derive(Clone, Copy)]
enum CallResult {
    First,
    All,
}

#[derive(Clone, Copy)]
enum FunctionKind<'a> {
    Plain(&'a str),
    Method(&'a str),
}

#[derive(Clone, Copy)]
enum BranchResult {
    Effect,
    Flow,
}

fn can_expand(expression: &Expression) -> bool {
    matches!(expression, Expression::FunctionCall(_))
        || matches!(expression, Expression::Symbol(token) if name(token) == "...")
}

fn identifier(text: &str) -> String {
    let mut out = String::new();
    for ch in text.chars() {
        if ch.is_ascii_lowercase() || ch.is_ascii_digit() {
            out.push(ch);
        } else if ch == '_' {
            out.push_str("__");
        } else {
            let escaped = format!("_u{:x}_", u32::from(ch));
            out.push_str(&escaped);
        }
    }
    out
}
impl Scope {
    fn fresh_local(&self, preferred: &str) -> String {
        claim(&mut self.names.borrow_mut(), preferred)
    }
    fn adapter_field(&self, preferred: &str, value: &str, field_type: &str) -> String {
        let mut adapter = self.adapter.borrow_mut();
        let field = claim(&mut adapter.names, preferred);
        adapter.fields.push(format!("{field} = {value}"));
        let accessor = generated_name(&field);
        self.declarations.borrow_mut().insert(format!(
            "@external(javascript, \"roblox:get\", \"{field}\")\nfn {accessor}(loaders: Adapter) -> {field_type}"
        ));
        format!("{accessor}({LOADERS})")
    }
    fn property(&self, field: &str, access: Access) -> String {
        let (verb, params) = match access {
            Access::Read => ("get", "record: Value) -> Value"),
            Access::Write => ("set", "record: Value, value: Value) -> Nil"),
        };
        let id = generated_name(&format!("{verb}_{}", identifier(field)));
        self.declarations.borrow_mut().insert(format!(
            "@external(javascript, \"roblox:{verb}\", \"{field}\")\nfn {id}({params}"
        ));
        id
    }
    fn read_index(&self, receiver: &str, idx: &Index) -> Result<String> {
        if let Index::Dot { name, .. } = idx {
            return Ok(format!(
                "{}({receiver})",
                self.property(&super::translate::name(name), Access::Read)
            ));
        }
        Ok(format!("field({receiver},{})", self.index(idx)?))
    }
    fn lookup(&self, id: &TokenReference) -> Result<String> {
        let symbol = name(id);
        if let Some(binding) = self.locals.get(&symbol) {
            return Ok(match binding {
                Binding::Fixed(value) => value.clone(),
                Binding::Mutable(slot) => format!("read_slot({slot})"),
                Binding::RecordCollection(_) => {
                    return Err(Finding::at(id, "record collection needs a direct index"));
                }
            });
        }
        if let Some(builtin) = self.builtins.get(symbol.as_str()) {
            return Ok(format!("{builtin}()"));
        }
        Err(Finding::at(id, format!("unknown global {symbol}")))
    }
    fn index(&self, index: &Index) -> Result<String> {
        match index {
            Index::Dot { name, .. } => Ok(key(name)),
            Index::Brackets { expression, .. } => self.value(expression),
            _ => Err(Finding::at(index, "unknown field access")),
        }
    }
    fn expanded(&self, expr: &Expression) -> Result<Option<String>> {
        if let Expression::FunctionCall(call) = expr {
            return self.lower_call(call, CallResult::All).map(Some);
        }
        if matches!(expr,Expression::Symbol(t) if name(t)=="...") {
            return self
                .varargs
                .clone()
                .map(Some)
                .ok_or_else(|| Finding::at(expr, "varargs outside variadic function"));
        }
        Ok(None)
    }
    fn pack<'a>(&self, items: impl Iterator<Item = &'a Expression>) -> Result<String> {
        let items = items.collect::<Vec<_>>();
        let Some((last, first)) = items.split_last() else {
            return Ok("empty_pack()".into());
        };
        let mut tail = if let Some(expanded) = self.expanded(last)? {
            expanded
        } else {
            format!("single({})", self.value(last)?)
        };
        for item in first.iter().rev() {
            tail = format!("cons({},{tail})", self.value(item)?);
        }
        Ok(tail)
    }
    fn table(&self, table: &TableConstructor) -> Result<String> {
        if table.fields().is_empty() {
            return Ok("new_table()".to_owned());
        }
        let target = self.fresh_local("table_target");
        let mut lines = vec![format!("let {target} = new_table()")];
        let mut pos = 1;
        for (i, field) in table.fields().iter().enumerate() {
            let (idx, value) = match field {
                Field::NameKey {
                    key: name, value, ..
                } => {
                    let set = self.property(&super::translate::name(name), Access::Write);
                    lines.push(format!("let _ = {set}({target}, {})", self.value(value)?));
                    continue;
                }
                Field::ExpressionKey { key, value, .. } => (self.value(key)?, self.value(value)?),
                Field::NoKey(value) => {
                    if i + 1 == table.fields().len()
                        && let Some(pack) = self.expanded(value)?
                    {
                        lines.push(format!("let _ = append_all({target},{pos}.0,{pack})"));
                        break;
                    }
                    let idx = format!("from_float({pos}.0)");
                    pos += 1;
                    (idx, self.value(value)?)
                }
                _ => return Err(Finding::at(field, "unknown table field")),
            };
            lines.push(format!("let _ = assign({target},{idx},{value})"));
        }
        lines.push(target);
        Ok(format!("{{\n{}\n}}", lines.join("\n")))
    }

    fn choice(&self, condition: &Expression, yes: &Expression, no: &str) -> Result<String> {
        Ok(format!(
            "case {} {{ True -> {{ {} }} False -> {{ {no} }} }}",
            self.condition(condition)?,
            self.value(yes)?
        ))
    }
    fn value(&self, expr: &Expression) -> Result<String> {
        match expr {
            Expression::Var(Var::Name(id)) => self.lookup(id),
            Expression::Var(Var::Expression(var)) => {
                if let Some(entry) = self.read_entry(var)? {
                    return Ok(entry);
                }
                self.chain(var.prefix(), &var.suffixes().collect::<Vec<_>>())
            }
            Expression::Parentheses { expression, .. }
            | Expression::TypeAssertion { expression, .. } => self.value(expression),
            Expression::BinaryOperator { lhs, binop, rhs } => binary(
                &self.value(lhs)?,
                binop.to_string().trim(),
                &self.value(rhs)?,
                expr,
            ),
            Expression::UnaryOperator { unop, expression } => {
                let op = match unop.to_string().trim() {
                    "-" => "negate",
                    "#" => "length",
                    "not" => "invert",
                    _ => return Err(Finding::at(expr, "unknown unary operator")),
                };
                Ok(format!("{op}({})", self.value(expression)?))
            }
            Expression::Function(func) => {
                self.function(func.body(), FunctionKind::Plain("function"))
            }
            Expression::FunctionCall(call) => self.lower_call(call, CallResult::First),
            Expression::TableConstructor(table) => self.table(table),
            Expression::Number(token) => number(token),
            Expression::String(token) => string(token),
            Expression::Symbol(token) => match name(token).as_str() {
                "nil" => Ok("missing()".into()),
                "true" => Ok("from_bool(True)".into()),
                "false" => Ok("from_bool(False)".into()),
                "..." => Ok(format!(
                    "item({},1.0)",
                    self.varargs
                        .as_ref()
                        .ok_or_else(|| Finding::at(expr, "missing varargs"))?
                )),
                _ => Err(Finding::at(expr, "unknown symbol")),
            },
            Expression::IfExpression(branch) => {
                let mut other = self.value(branch.else_expression())?;
                for part in branch.else_if_expressions().into_iter().flatten().rev() {
                    other = self.choice(part.condition(), part.expression(), &other)?;
                }
                self.choice(branch.condition(), branch.if_expression(), &other)
            }
            Expression::InterpolatedString(_) | Expression::Var(_) | _ => {
                Err(Finding::at(expr, "unsupported expression"))
            }
        }
    }

    fn bind(&mut self, id: &TokenReference, value: &str) -> String {
        self.bind_name(&name(id), value)
    }
    fn bind_name(&mut self, original: &str, value: &str) -> String {
        let binding = self.fresh_local(original);
        if self.writes.0.contains(original) {
            self.locals
                .insert(original.to_owned(), Binding::Mutable(binding.clone()));
            return format!("let {binding} = slot({value})");
        }
        self.locals
            .insert(original.to_owned(), Binding::Fixed(binding.clone()));
        format!("let {binding} = {value}")
    }
    fn address(&self, var: &Var, lines: &mut Vec<String>) -> Result<Address> {
        match var {
            Var::Name(id) => self.local(id),
            Var::Expression(expr) => {
                let parts = expr.suffixes().collect::<Vec<_>>();
                let Some((Suffix::Index(last), prefix)) = parts.split_last() else {
                    return Err(Finding::at(var, "invalid assignment target"));
                };
                if let Index::Dot { name, .. } = last {
                    let receiver = if prefix.is_empty()
                        && let Prefix::Name(owner) = expr.prefix()
                        && let Some(Binding::Fixed(binding)) =
                            self.locals.get(&super::translate::name(owner))
                    {
                        binding.clone()
                    } else {
                        let target = self.fresh_local("assignment_target");
                        lines.push(format!(
                            "let {target} = {}",
                            self.chain(expr.prefix(), prefix)?
                        ));
                        target
                    };
                    return Ok(Address::Property {
                        receiver,
                        field: super::translate::name(name),
                    });
                }
                let table = self.fresh_local("assignment_target");
                let field = self.fresh_local("assignment_key");
                lines.push(format!(
                    "let {table} = {}",
                    self.chain(expr.prefix(), prefix)?
                ));
                lines.push(format!("let {field} = {}", self.index(last)?));
                Ok(Address::Field { table, key: field })
            }
            _ => Err(Finding::at(var, "unknown assignment target")),
        }
    }
    fn local(&self, id: &TokenReference) -> Result<Address> {
        let Some(Binding::Mutable(slot)) = self.locals.get(&name(id)) else {
            return Err(Finding::at(id, "assignment needs a mutable local"));
        };
        Ok(Address::Local(slot.clone()))
    }
    fn declaration(&self, decl: &full_moon::ast::FunctionDeclaration) -> Result<String> {
        let mut names = decl.name().names().iter().chain(decl.name().method_name());
        let first = names
            .next()
            .ok_or_else(|| Finding::at(decl, "missing function name"))?;
        let mut rest = names.collect::<Vec<_>>();
        let Some(last) = rest.pop() else {
            let label = name(first);
            let value = self.function(decl.body(), FunctionKind::Plain(&label))?;
            return Ok(self.local(first)?.write(self, &value));
        };
        let mut parent = self.lookup(first)?;
        for id in rest {
            let getter = self.property(&name(id), Access::Read);
            parent = format!("{getter}({parent})");
        }
        let label = name(last);
        let kind = if decl.name().method_name().is_some() {
            FunctionKind::Method(&label)
        } else {
            FunctionKind::Plain(&label)
        };
        let value = self.function(decl.body(), kind)?;
        let setter = self.property(&name(last), Access::Write);
        Ok(format!("let _ = {setter}({parent}, {value})"))
    }
    fn branch_arm(&self, block: &Block, result: BranchResult) -> Result<String> {
        match result {
            BranchResult::Effect => self.effect_arm(block),
            BranchResult::Flow => Ok(format!("{{ {} }}", self.clone().block(block)?)),
        }
    }
    fn branch(
        &self,
        condition: &Expression,
        yes: &Block,
        no: &str,
        result: BranchResult,
    ) -> Result<String> {
        Ok(format!(
            "case {} {{ True -> {} False -> {{ {no} }} }}",
            self.condition(condition)?,
            self.branch_arm(yes, result)?
        ))
    }
    fn generic_loop(&self, body: &full_moon::ast::GenericFor, pack: &str) -> Result<String> {
        if body.names().len() > 2 {
            return Err(Finding::at(body, "iterator with more than two variables"));
        }
        let mut child = self.clone();
        let bindings = body
            .names()
            .iter()
            .enumerate()
            .map(|(i, id)| child.bind(id, &format!("item({pack},{}.0)", i + 1)))
            .collect::<Vec<_>>()
            .join("\n");
        Ok(format!(
            "run_each({},fn({pack}) {{ {bindings}\n{} }})",
            self.pack(body.expressions().iter())?,
            child.block(body.block())?
        ))
    }
    fn declare_locals(
        &mut self,
        set: &full_moon::ast::LocalAssignment,
        lines: &mut Vec<String>,
    ) -> Result<()> {
        if set.names().len() == 1
            && set.expressions().len() == 1
            && let Some(id) = set.names().iter().next()
            && let Some(value) = set.expressions().iter().next()
        {
            if let Some(initialization) = self.new_index(id) {
                lines.push(initialization);
                return Ok(());
            }
            let value = self.value(value)?;
            lines.push(self.bind(id, &value));
            return Ok(());
        }
        if !set.expressions().iter().last().is_some_and(can_expand) {
            let values = set
                .expressions()
                .iter()
                .map(|expression| self.value(expression))
                .collect::<Result<Vec<_>>>()?;
            let mut values = values.into_iter();
            for id in set.names() {
                let value = values.next().unwrap_or_else(|| "missing()".to_owned());
                lines.push(self.bind(id, &value));
            }
            lines.extend(values.map(|value| format!("let _ = {value}")));
            return Ok(());
        }
        let pack = self.fresh_local("local_values");
        lines.push(format!(
            "let {pack} = {}",
            self.pack(set.expressions().iter())?
        ));
        for (i, id) in set.names().iter().enumerate() {
            lines.push(self.bind(id, &format!("item({pack},{}.0)", i + 1)));
        }
        Ok(())
    }
    fn assign_values(
        &mut self,
        set: &full_moon::ast::Assignment,
        lines: &mut Vec<String>,
    ) -> Result<()> {
        if let Some(assignment) = self.insert_entry(set)? {
            lines.push(assignment);
            return Ok(());
        }
        let targets = set
            .variables()
            .iter()
            .map(|var| self.address(var, lines))
            .collect::<Result<Vec<_>>>()?;
        if let [target] = targets.as_slice()
            && set.expressions().len() == 1
            && let Some(value) = set.expressions().iter().next()
        {
            lines.push(target.write(self, &self.value(value)?));
            return Ok(());
        }
        let pack = self.fresh_local("assigned_values");
        lines.push(format!(
            "let {pack} = {}",
            self.pack(set.expressions().iter())?
        ));
        for (i, addr) in targets.iter().enumerate() {
            lines.push(addr.write(self, &format!("item({pack},{}.0)", i + 1)));
        }
        Ok(())
    }
    fn conditional(&self, branch: &full_moon::ast::If, result: BranchResult) -> Result<String> {
        let mut no = if let Some(block) = branch.else_block() {
            self.branch_arm(block, result)?
        } else {
            match result {
                BranchResult::Effect => "Nil".to_owned(),
                BranchResult::Flow => "normal()".to_owned(),
            }
        };
        for other in branch.else_if().into_iter().flatten().rev() {
            no = self.branch(other.condition(), other.block(), &no, result)?;
        }
        self.branch(branch.condition(), branch.block(), &no, result)
    }

    fn statement(&mut self, stmt: &Stmt, lines: &mut Vec<String>) -> Result<Option<String>> {
        let flow = match stmt {
            Stmt::LocalAssignment(set) => {
                self.declare_locals(set, lines)?;
                return Ok(None);
            }
            Stmt::Assignment(set) => {
                self.assign_values(set, lines)?;
                return Ok(None);
            }
            Stmt::CompoundAssignment(set) => {
                let addr = self.address(set.lhs(), lines)?;
                let op = set.compound_operator().to_string();
                let value = binary(
                    &addr.read(self),
                    op.trim().trim_end_matches('='),
                    &self.value(set.rhs())?,
                    stmt,
                )?;
                lines.push(addr.write(self, &value));
                return Ok(None);
            }
            Stmt::FunctionCall(call) => {
                let value = self.lower_call(call, CallResult::First)?;
                lines.push(format!("let _ = {value}"));
                return Ok(None);
            }
            Stmt::FunctionDeclaration(decl) => {
                lines.push(self.declaration(decl)?);
                return Ok(None);
            }
            Stmt::LocalFunction(decl) => {
                let label = name(decl.name());
                if self.writes.0.contains(&label) {
                    lines.push(self.bind(decl.name(), "missing()"));
                    let value = self.function(decl.body(), FunctionKind::Plain(&label))?;
                    lines.push(self.local(decl.name())?.write(self, &value));
                } else {
                    let value = self.function(decl.body(), FunctionKind::Plain(&label))?;
                    lines.push(self.bind(decl.name(), &value));
                }
                return Ok(None);
            }
            Stmt::If(branch) => {
                let result = returns::branch_result(stmt);
                let source = self.conditional(branch, result)?;
                match result {
                    BranchResult::Effect => {
                        lines.push(format!("let _ = {source}"));
                        return Ok(None);
                    }
                    BranchResult::Flow => source,
                }
            }
            Stmt::Do(body) if returns::falls_through(body.block()) => {
                let arm = self.effect_arm(body.block())?;
                if arm != "Nil" {
                    lines.push(format!("let _ = {arm}"));
                }
                return Ok(None);
            }
            Stmt::Do(body) => format!("{{ {} }}", self.clone().block(body.block())?),
            Stmt::While(body) => format!(
                "run_while(fn() {{ {} }},fn() {{ {} }})",
                self.value(body.condition())?,
                self.clone().block(body.block())?
            ),
            Stmt::NumericFor(body) => {
                let mut child = self.clone();
                let (argument, binding) = child.bind_parameter(&name(body.index_variable()));
                let step = body
                    .step()
                    .map(|e| self.value(e))
                    .transpose()?
                    .unwrap_or_else(|| "from_float(1.0)".into());
                format!(
                    "run_numeric({},{},{step},fn({argument}) {{ {binding}\n{} }})",
                    self.value(body.start())?,
                    self.value(body.end())?,
                    child.block(body.block())?
                )
            }
            Stmt::GenericFor(body) => {
                self.generic_loop(body, &self.fresh_local("iteration_values"))?
            }
            Stmt::ExportedTypeDeclaration(_) | Stmt::TypeDeclaration(_) => return Ok(None),
            Stmt::Repeat(_)
            | Stmt::ConstAssignment(_)
            | Stmt::ConstFunction(_)
            | Stmt::ExportedTypeFunction(_)
            | Stmt::ExportedLocalAssignment(_)
            | Stmt::ExportedConstAssignment(_)
            | Stmt::ExportedFunction(_)
            | Stmt::TypeFunction(_)
            | _ => return Err(Finding::at(stmt, "unsupported statement")),
        };
        Ok(Some(flow))
    }
    fn block(&mut self, block: &Block) -> Result<String> {
        let mut lines = Vec::new();
        let mut depth = 0;
        let mut statements = block.stmts().peekable();
        while let Some(stmt) = statements.next() {
            if let Some(flow) = self.statement(stmt, &mut lines)? {
                if statements.peek().is_none() && block.last_stmt().is_none() {
                    lines.push(flow);
                    lines.push("} }".repeat(depth));
                    return Ok(lines.join("\n"));
                }
                let result = self.fresh_local("control_flow");
                lines.push(format!("let {result} = {flow}\ncase continuing({result}) {{ False -> {result} True -> {{"));
                depth += 1;
            }
        }
        lines.push(match block.last_stmt() {
            None => "normal()".into(),
            Some(LastStmt::Break(_)) => "stop_loop()".into(),
            Some(LastStmt::Continue(_)) => "skip_loop()".into(),
            Some(LastStmt::Return(ret)) => {
                format!("returned({})", self.pack(ret.returns().iter())?)
            }
            Some(other) => return Err(Finding::at(other, "unknown exit")),
        });
        lines.push("} }".repeat(depth));
        Ok(lines.join("\n"))
    }
}

#[derive(Clone, Copy)]
enum Access {
    Read,
    Write,
}
enum Address {
    Property { receiver: String, field: String },
    Local(String),
    Field { table: String, key: String },
}
impl Address {
    fn read(&self, scope: &Scope) -> String {
        match self {
            Self::Property { receiver, field } => {
                let read = scope.property(field, Access::Read);
                format!("{read}({receiver})")
            }
            Self::Local(id) => format!("read_slot({id})"),
            Self::Field { table, key } => format!("field({table},{key})"),
        }
    }
    fn write(&self, scope: &Scope, value: &str) -> String {
        match self {
            Self::Property { receiver, field } => {
                let write = scope.property(field, Access::Write);
                format!("let _ = {write}({receiver},{value})")
            }
            Self::Local(id) => format!("let _ = store({id},{value})"),
            Self::Field { table, key } => format!("let _ = assign({table},{key},{value})"),
        }
    }
}
