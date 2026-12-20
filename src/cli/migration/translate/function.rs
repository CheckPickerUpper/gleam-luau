use super::{
    Finding, LOOP_PREFIX, Scalar, Scope, Signature, Translation, allocate_name, assignment,
    expression, returned,
};
use full_moon::ast::{Block, FunctionBody, If, Stmt, While};
use std::collections::BTreeSet;

struct Body {
    bindings: Vec<String>,
    tail: String,
}

fn render_body(body: Body) -> String {
    let mut lines = body.bindings;
    lines.push(body.tail);
    lines.join("\n")
}

fn render_arm(body: Body) -> String {
    if body.bindings.is_empty() {
        return body.tail;
    }
    format!("{{\n{}\n}}", render_body(body))
}

fn render_case(condition: &str, yes: Body, no: Body) -> String {
    format!(
        "case {condition} {{\nTrue -> {}\nFalse -> {}\n}}",
        render_arm(yes),
        render_arm(no),
    )
}

#[derive(Clone, Copy)]
enum Entry<'a> {
    Function { arguments: &'a str },
    Continuation,
}

struct Function<'a> {
    export: &'a str,
    result: Scalar,
    names: &'a mut BTreeSet<String>,
    loop_declarations: Vec<String>,
}

fn lower_block(
    function: &mut Function<'_>,
    block: &Block,
    scope: &mut Scope,
    entry: Entry<'_>,
) -> Translation<Body> {
    let statements = block.stmts().collect::<Vec<_>>();
    lower_sequence(function, &statements, block, scope, entry)
}

fn lower_sequence(
    function: &mut Function<'_>,
    mut statements: &[&Stmt],
    block: &Block,
    scope: &mut Scope,
    mut entry: Entry<'_>,
) -> Translation<Body> {
    let mut bindings = Vec::new();
    while let Some((&stmt, rest)) = statements.split_first() {
        match stmt {
            Stmt::If(branch) => {
                let tail = lower_branch(function, branch, rest, block, scope)?;
                return Ok(Body { bindings, tail });
            }
            Stmt::While(repeat) => {
                let tail = lower_while(function, repeat, rest, block, scope, entry)?;
                return Ok(Body { bindings, tail });
            }
            Stmt::Do(_)
            | Stmt::FunctionCall(_)
            | Stmt::FunctionDeclaration(_)
            | Stmt::GenericFor(_)
            | Stmt::LocalFunction(_)
            | Stmt::NumericFor(_)
            | Stmt::Repeat(_)
            | Stmt::ConstAssignment(_)
            | Stmt::ConstFunction(_)
            | Stmt::ExportedTypeDeclaration(_)
            | Stmt::TypeDeclaration(_)
            | Stmt::ExportedTypeFunction(_)
            | Stmt::ExportedLocalAssignment(_)
            | Stmt::ExportedConstAssignment(_)
            | Stmt::ExportedFunction(_)
            | Stmt::TypeFunction(_)
            | Stmt::LocalAssignment(_)
            | Stmt::Assignment(_)
            | Stmt::CompoundAssignment(_)
            | _ => bindings.push(assignment(stmt, scope)?),
        }
        statements = rest;
        entry = Entry::Continuation;
    }
    let result = returned(block)?;
    let tail = expression(result, scope)?.typed(function.result, result)?;
    Ok(Body { bindings, tail })
}

fn lower_branch(
    function: &mut Function<'_>,
    branch: &If,
    rest: &[&Stmt],
    block: &Block,
    scope: &mut Scope,
) -> Translation<String> {
    if branch.else_if().is_some() {
        return Err(Finding::at(branch, "branch needs the native runtime"));
    }
    let condition = expression(branch.condition(), scope)?.typed(Scalar::Boolean, branch)?;
    let yes = lower_block(
        function,
        branch.block(),
        &mut scope.clone(),
        Entry::Continuation,
    )?;
    let no = match branch.else_block() {
        Some(other) => {
            if !rest.is_empty() || block.last_stmt().is_some() {
                return Err(Finding::at(branch, "branch has a continuation"));
            }
            lower_block(function, other, &mut scope.clone(), Entry::Continuation)?
        }
        None => lower_sequence(function, rest, block, scope, Entry::Continuation)?,
    };
    Ok(render_case(&condition, yes, no))
}

fn lower_while(
    function: &mut Function<'_>,
    repeat: &While,
    rest: &[&Stmt],
    block: &Block,
    scope: &mut Scope,
    entry: Entry<'_>,
) -> Translation<String> {
    if repeat.block().last_stmt().is_some() {
        return Err(Finding::at(repeat, "early loop exit"));
    }
    let condition = expression(repeat.condition(), scope)?.typed(Scalar::Boolean, repeat)?;
    let mut inner = scope.clone();
    let bindings = repeat
        .block()
        .stmts()
        .map(|stmt| assignment(stmt, &mut inner))
        .collect::<Translation<Vec<_>>>()?;
    match entry {
        Entry::Function { arguments } => {
            let tail = format!("{}({arguments})", function.export);
            let after = lower_sequence(function, rest, block, scope, Entry::Continuation)?;
            Ok(render_case(&condition, Body { bindings, tail }, after))
        }
        Entry::Continuation => {
            let parameters = scope
                .bindings
                .values()
                .map(|binding| format!("{}: {}", binding.spelling, binding.kind.gleam()))
                .collect::<Vec<_>>()
                .join(", ");
            let arguments = scope
                .bindings
                .values()
                .map(|binding| binding.spelling.as_str())
                .collect::<Vec<_>>()
                .join(", ");
            let preferred = format!("{LOOP_PREFIX}{}", function.export);
            let name = allocate_name(function.names, preferred);
            let call = format!("{name}({arguments})");
            let after = lower_sequence(function, rest, block, scope, Entry::Continuation)?;
            let code = render_case(
                &condition,
                Body {
                    bindings,
                    tail: call.clone(),
                },
                after,
            );
            function.loop_declarations.push(format!(
                "fn {name}({parameters}) -> {} {{\n{code}\n}}\n",
                function.result.gleam()
            ));
            Ok(call)
        }
    }
}

pub(super) struct FunctionSource {
    pub(super) declaration: String,
    pub(super) loop_declarations: Vec<String>,
}

pub(super) fn translate_function(
    export: &str,
    body: &FunctionBody,
    signature: Signature,
    names: &mut BTreeSet<String>,
) -> Translation<FunctionSource> {
    let Signature {
        declaration,
        result,
        mut scope,
        arguments,
        typing: _,
    } = signature;
    let mut function = Function {
        export,
        result,
        names,
        loop_declarations: Vec::new(),
    };
    let code = render_body(lower_block(
        &mut function,
        body.block(),
        &mut scope,
        Entry::Function {
            arguments: &arguments,
        },
    )?);
    Ok(FunctionSource {
        declaration: format!("{declaration} {{\n{code}\n}}\n"),
        loop_declarations: function.loop_declarations,
    })
}
