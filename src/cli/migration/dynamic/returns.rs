use super::super::translate::{Finding, name};
use super::bindings::{Names, adapter_names, claim};
use super::{
    Binding, BranchResult, FunctionKind, Result, Scope, can_expand, generated_name, identifier,
    number, string,
};
use full_moon::{
    ast::{
        Block, Call, Expression, FunctionArgs, FunctionBody, Index, LastStmt, Parameter, Prefix,
        Stmt, Suffix,
    },
    node::Node,
};
use gleam_luau::supports_direct_function_arity;

enum NativeReturnValue {
    Scalar { luau: String, gleam: String },
    LuauLiteral(String),
    GlobalCall(NativeGlobalCall),
}

struct NativeGlobalCall {
    global: String,
    member: String,
}

enum DirectReturnValue<'a> {
    Scalar(&'a str),
    GlobalCall(&'a NativeGlobalCall),
}

fn native_scalar(luau: String, gleam: Result<String>) -> NativeReturnValue {
    match gleam {
        Ok(gleam) => NativeReturnValue::Scalar { luau, gleam },
        Err(_) => NativeReturnValue::LuauLiteral(luau),
    }
}

fn native_suffix(expr: &Expression, scope: &Scope, block: &Block) -> Option<NativeReturnValue> {
    if let Expression::Symbol(token) = expr {
        let luau = name(token);
        let gleam = match luau.as_str() {
            "nil" => "from_nil(Nil)",
            "true" => "from_bool(True)",
            "false" => "from_bool(False)",
            _ => return None,
        };
        return Some(NativeReturnValue::Scalar {
            luau,
            gleam: gleam.to_owned(),
        });
    }
    if let Expression::Number(token) = expr {
        return Some(native_scalar(name(token), number(token)));
    }
    if let Expression::String(token) = expr {
        return Some(native_scalar(name(token), string(token)));
    }
    let Expression::FunctionCall(call) = expr else {
        return None;
    };
    let Prefix::Name(id) = call.prefix() else {
        return None;
    };
    let root = name(id);
    if scope.locals.contains_key(&root)
        || !scope.builtins.contains_key(root.as_str())
        || block
            .stmts()
            .any(|stmt| stmt.tokens().any(|token| name(token) == root))
    {
        return None;
    }
    let parts = call.suffixes().collect::<Vec<_>>();
    let [
        Suffix::Index(Index::Dot { name: field, .. }),
        Suffix::Call(Call::AnonymousCall(args)),
    ] = parts.as_slice()
    else {
        return None;
    };
    if !matches!(args.as_ref(),FunctionArgs::Parentheses{arguments,..} if arguments.is_empty()) {
        return None;
    }
    Some(NativeReturnValue::GlobalCall(NativeGlobalCall {
        global: root,
        member: name(field),
    }))
}

fn fits_native_return_registers(parameters: usize, returned: usize) -> bool {
    supports_direct_function_arity(parameters) && supports_direct_function_arity(returned)
}

fn direct_return_values(
    arity: usize,
    tail: &[NativeReturnValue],
) -> Option<Vec<DirectReturnValue<'_>>> {
    if !fits_native_return_registers(arity, tail.len().saturating_add(1)) {
        return None;
    }
    tail.iter()
        .map(|value| match value {
            NativeReturnValue::Scalar { gleam, .. } => Some(DirectReturnValue::Scalar(gleam)),
            NativeReturnValue::LuauLiteral(_) => None,
            NativeReturnValue::GlobalCall(call) => Some(DirectReturnValue::GlobalCall(call)),
        })
        .collect()
}

fn emit_direct_native_return(
    scope: &Scope,
    first: String,
    suffix: Vec<DirectReturnValue<'_>>,
    parameter_count: usize,
    parameter_types: &str,
    lines: &mut Vec<String>,
) -> String {
    let count = suffix.len() + 1;
    let returned = std::iter::once(first)
        .chain(suffix.into_iter().map(|value| match value {
            DirectReturnValue::Scalar(literal) => literal.to_owned(),
            DirectReturnValue::GlobalCall(NativeGlobalCall { global, member }) => {
                let function = generated_name(&format!(
                    "return_call_{}_member_{}",
                    identifier(global),
                    identifier(member)
                ));
                scope.declarations.borrow_mut().insert(format!(
                    "@external(javascript, \"roblox:call:{global}\", \"{member}\")\nfn {function}() -> Value"
                ));
                format!("{function}()")
            }
        }))
        .collect::<Vec<_>>()
        .join(", ");
    lines.push(format!("#({returned})"));
    let wrapper = generated_name(&format!("native_returns_{parameter_count}_to_{count}"));
    let result_types = vec!["Value"; count].join(", ");
    scope.declarations.borrow_mut().insert(format!(
        "@external(javascript, \"roblox:op\", \"native_returns\")\nfn {wrapper}(callback: fn({parameter_types}) -> #({result_types})) -> Value"
    ));
    wrapper
}

fn native_return_adapter(parameters: &[String], tail: Vec<NativeReturnValue>) -> String {
    let mut names = adapter_names(parameters.iter().cloned().chain(tail.iter().filter_map(
        |value| match value {
            NativeReturnValue::Scalar { .. } | NativeReturnValue::LuauLiteral(_) => None,
            NativeReturnValue::GlobalCall(NativeGlobalCall { global, .. }) => Some(global.clone()),
        },
    )));
    let body = claim(&mut names, "return_body");
    let forwarded = forward_parameters(&mut names, parameters, tail.len().saturating_add(1));
    let returned = tail
        .into_iter()
        .map(|value| match value {
            NativeReturnValue::Scalar { luau, .. } | NativeReturnValue::LuauLiteral(luau) => luau,
            NativeReturnValue::GlobalCall(NativeGlobalCall { global, member }) => {
                format!("{global}.{member}()")
            }
        })
        .collect::<Vec<_>>()
        .join(", ");
    format!(
        "function({body})\n    return function({forwarded}) return {body}({forwarded}), {returned} end\nend"
    )
}

fn forward_parameters(names: &mut Names, parameters: &[String], returned: usize) -> String {
    if !fits_native_return_registers(parameters.len(), returned) {
        return "...".to_owned();
    }
    parameters
        .iter()
        .map(|parameter| claim(names, &format!("forward_{parameter}")))
        .collect::<Vec<_>>()
        .join(", ")
}

fn straight(block: &Block) -> bool {
    block.stmts().all(effect_only)
}
pub(super) fn falls_through(block: &Block) -> bool {
    block.last_stmt().is_none() && straight(block)
}

pub(super) fn branch_result(statement: &Stmt) -> BranchResult {
    if effect_only(statement) {
        return BranchResult::Effect;
    }
    BranchResult::Flow
}

fn effect_only(statement: &Stmt) -> bool {
    match statement {
        Stmt::If(branch) => {
            falls_through(branch.block())
                && branch
                    .else_if()
                    .into_iter()
                    .flatten()
                    .all(|arm| falls_through(arm.block()))
                && branch.else_block().is_none_or(falls_through)
        }
        Stmt::Do(body) => falls_through(body.block()),
        Stmt::LocalAssignment(_)
        | Stmt::Assignment(_)
        | Stmt::CompoundAssignment(_)
        | Stmt::FunctionCall(_)
        | Stmt::LocalFunction(_)
        | Stmt::FunctionDeclaration(_)
        | Stmt::TypeDeclaration(_)
        | Stmt::ExportedTypeDeclaration(_) => true,
        Stmt::GenericFor(_)
        | Stmt::NumericFor(_)
        | Stmt::Repeat(_)
        | Stmt::While(_)
        | Stmt::ConstAssignment(_)
        | Stmt::ConstFunction(_)
        | Stmt::ExportedTypeFunction(_)
        | Stmt::ExportedLocalAssignment(_)
        | Stmt::ExportedConstAssignment(_)
        | Stmt::ExportedFunction(_)
        | Stmt::TypeFunction(_)
        | _ => false,
    }
}

enum ReturnPlan<'a> {
    Single {
        steps: Vec<SingleStep<'a>>,
        value: &'a Expression,
    },
    NativeTail {
        first: &'a Expression,
        tail: Vec<NativeReturnValue>,
    },
    Flow,
}

enum SingleStep<'a> {
    Effect(&'a Stmt),
    Guard {
        condition: &'a Expression,
        arm: &'a Block,
        returned: &'a Expression,
    },
}

fn direct_branch(block: &Block) -> Option<&Expression> {
    let Some(LastStmt::Return(returned)) = block.last_stmt() else {
        return None;
    };
    let mut values = returned.returns().iter();
    let value = values.next()?;
    if values.next().is_none() && !can_expand(value) && straight(block) {
        return Some(value);
    }
    None
}

fn single_step(statement: &Stmt) -> Option<SingleStep<'_>> {
    if effect_only(statement) {
        return Some(SingleStep::Effect(statement));
    }
    let Stmt::If(branch) = statement else {
        return None;
    };
    if branch.else_if().is_some() || branch.else_block().is_some() {
        return None;
    }
    Some(SingleStep::Guard {
        condition: branch.condition(),
        arm: branch.block(),
        returned: direct_branch(branch.block())?,
    })
}

fn return_plan<'a>(scope: &Scope, block: &'a Block) -> ReturnPlan<'a> {
    let Some(LastStmt::Return(returned)) = block.last_stmt() else {
        return ReturnPlan::Flow;
    };
    let mut values = returned.returns().iter();
    let Some(first) = values.next() else {
        return ReturnPlan::Flow;
    };
    if returned.returns().len() == 1
        && !can_expand(first)
        && let Some(steps) = block.stmts().map(single_step).collect()
    {
        return ReturnPlan::Single {
            steps,
            value: first,
        };
    }
    if returned.returns().len() > 1
        && straight(block)
        && let Some(tail) = values
            .map(|value| native_suffix(value, scope, block))
            .collect()
    {
        return ReturnPlan::NativeTail { first, tail };
    }
    ReturnPlan::Flow
}

fn module_export_is_present(scope: &Scope, block: &Block, value: &Expression) -> bool {
    match value {
        Expression::TableConstructor(_) | Expression::Number(_) | Expression::String(_) => true,
        Expression::Symbol(token) => matches!(name(token).as_str(), "true" | "false"),
        Expression::Parentheses { expression, .. }
        | Expression::TypeAssertion { expression, .. } => {
            module_export_is_present(scope, block, expression)
        }
        Expression::Var(full_moon::ast::Var::Name(token)) => {
            let exported = name(token);
            if scope.writes.0.contains(&exported) {
                return false;
            }
            let assigned = block
                .stmts()
                .filter_map(|statement| {
                    let Stmt::LocalAssignment(assignment) = statement else {
                        return None;
                    };
                    assignment
                        .names()
                        .iter()
                        .any(|local| name(local) == exported)
                        .then_some(assignment)
                })
                .last();
            let Some(assigned) = assigned else {
                return false;
            };
            assigned.names().len() == 1
                && assigned.expressions().len() == 1
                && matches!(
                    assigned.expressions().iter().next(),
                    Some(Expression::TableConstructor(_))
                )
        }
        Expression::BinaryOperator { .. }
        | Expression::UnaryOperator { .. }
        | Expression::Function(_)
        | Expression::FunctionCall(_)
        | Expression::IfExpression(_)
        | Expression::InterpolatedString(_)
        | Expression::Var(_)
        | _ => false,
    }
}

impl Scope {
    fn effects(&mut self, block: &Block, lines: &mut Vec<String>) -> Result<()> {
        for stmt in block.stmts() {
            if self.statement(stmt, lines)?.is_some() {
                return Err(Finding::at(stmt, "unexpected control transfer"));
            }
        }
        Ok(())
    }
    pub(super) fn effect_arm(&self, body: &Block) -> Result<String> {
        let mut arm = Vec::new();
        self.clone().effects(body, &mut arm)?;
        if arm.is_empty() {
            return Ok("Nil".to_owned());
        }
        arm.push("Nil".to_owned());
        Ok(format!("{{ {} }}", arm.join("\n")))
    }
    pub(super) fn module_body(&mut self, block: &Block) -> Result<String> {
        if let Some(value) = direct_branch(block)
            && module_export_is_present(self, block, value)
        {
            let mut lines = Vec::new();
            self.effects(block, &mut lines)?;
            lines.push(self.value(value)?);
            return Ok(lines.join("\n"));
        }
        Ok(format!("finish({{ {} }})", self.block(block)?))
    }
    pub(super) fn condition(&self, expr: &Expression) -> Result<String> {
        if let Expression::UnaryOperator { unop, expression } = expr
            && unop.to_string().trim() == "not"
        {
            return Ok(format!("is_falsy({})", self.value(expression)?));
        }
        Ok(format!("truth({})", self.value(expr)?))
    }
    fn emit_single_return(
        &mut self,
        steps: Vec<SingleStep<'_>>,
        value: &Expression,
        lines: &mut Vec<String>,
    ) -> Result<()> {
        let mut guards = 0;
        for step in steps {
            match step {
                SingleStep::Effect(statement) => {
                    if self.statement(statement, lines)?.is_some() {
                        return Err(Finding::at(statement, "unexpected control transfer"));
                    }
                }
                SingleStep::Guard {
                    condition,
                    arm,
                    returned,
                } => {
                    let condition = self.condition(condition)?;
                    let mut then = Vec::new();
                    let mut branch = self.clone();
                    branch.effects(arm, &mut then)?;
                    then.push(branch.value(returned)?);
                    lines.push(format!(
                        "case {condition} {{ True -> {{ {} }} False -> {{",
                        then.join("\n")
                    ));
                    guards += 1;
                }
            }
        }
        lines.push(self.value(value)?);
        lines.push("} }".repeat(guards));
        Ok(())
    }
    pub(super) fn bind_parameter(&mut self, original: &str) -> (String, String) {
        if self.writes.0.contains(original) {
            let initial = self.fresh_local(&format!("initial_{original}"));
            let binding = self.bind_name(original, &initial);
            return (initial, binding);
        }
        let parameter = self.fresh_local(original);
        self.locals
            .insert(original.to_owned(), Binding::Fixed(parameter.clone()));
        (parameter, String::new())
    }
    pub(super) fn function(&self, body: &FunctionBody, kind: FunctionKind<'_>) -> Result<String> {
        let mut child = self.clone();
        child.varargs = None;
        let mut args = Vec::new();
        let pack = child.fresh_local("arguments");
        let fixed = body
            .parameters()
            .iter()
            .all(|p| matches!(p, Parameter::Name(_)));
        let mut params = Vec::new();
        let mut pos = 1;
        if let FunctionKind::Method(_) = kind {
            if fixed {
                let (parameter, binding) = child.bind_parameter("self");
                params.push(parameter);
                args.push(binding);
            } else {
                args.push(child.bind_name("self", &format!("item({pack},1.0)")));
            }
            pos += 1;
        }
        for param in body.parameters() {
            match param {
                Parameter::Name(id) if fixed => {
                    let (parameter, binding) = child.bind_parameter(&name(id));
                    params.push(parameter);
                    args.push(binding);
                }
                Parameter::Name(id) => args.push(child.bind(id, &format!("item({pack},{pos}.0)"))),
                Parameter::Ellipsis(_) => {
                    child.varargs = Some(format!("remaining({pack},{pos}.0)"));
                }
                _ => return Err(Finding::at(param, "unsupported parameter")),
            }
            pos += 1;
        }
        args.retain(|binding| !binding.is_empty());
        if !fixed {
            args.push(child.block(body.block())?);
            return Ok(format!("closure(fn({pack}) {{\n{}\n}})", args.join("\n")));
        }
        let arity = params.len();
        let types = vec!["Value"; arity].join(", ");
        let block = body.block();
        let wrapper = match return_plan(&child, block) {
            ReturnPlan::Single { steps, value } => {
                child.emit_single_return(steps, value, &mut args)?;
                let expose = generated_name(&format!("expose_{arity}"));
                self.declarations.borrow_mut().insert(format!(
                    "@external(javascript, \"roblox:identity\", \"identity\")\nfn {expose}(callback: fn({types}) -> Value) -> Value"
                ));
                expose
            }
            ReturnPlan::NativeTail { first, tail } => {
                child.effects(block, &mut args)?;
                let value = child.value(first)?;
                if let Some(suffix) = direct_return_values(arity, &tail) {
                    emit_direct_native_return(self, value, suffix, arity, &types, &mut args)
                } else {
                    args.push(value);
                    let label = match kind {
                        FunctionKind::Plain(label) | FunctionKind::Method(label) => label,
                    };
                    self.adapter_field(
                        &format!("return_{label}"),
                        &native_return_adapter(&params, tail),
                        &format!("fn(fn({types}) -> Value) -> Value"),
                    )
                }
            }
            ReturnPlan::Flow => {
                args.push(child.block(block)?);
                self.fixed.borrow_mut().insert(arity);
                generated_name(&format!("fixed_{arity}"))
            }
        };
        Ok(format!(
            "{wrapper}(fn({}) {{\n{}\n}})",
            params.join(", "),
            args.join("\n")
        ))
    }
}
