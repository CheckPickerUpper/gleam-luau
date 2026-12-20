mod boundary;
mod function;
mod shape;
mod value;

use super::{
    sequences,
    translate::{self, name, valid_name},
};
use full_moon::ast::{Block, Expression, FunctionBody, LastStmt, Var};

pub(super) struct Program {
    pub(super) gleam: String,
    pub(super) adapter: String,
}

fn shadows_sequence_builtin(block: &Block) -> bool {
    let Some(LastStmt::Return(returned)) = block.last_stmt() else {
        return false;
    };
    matches!(returned.returns().iter().next(), Some(Expression::Var(Var::Name(token))) if matches!(name(token).as_str(), "ipairs" | "table"))
}

fn internal_name(export: &str, ordinal: usize) -> String {
    let spelling = export.to_ascii_lowercase();
    if valid_name(&spelling) {
        return format!("export_{ordinal}_{spelling}");
    }
    format!("export_{ordinal}")
}

enum ExportLowering<'source> {
    Function(function::Function),
    Sequence { gleam: String, adapter: String },
    Scalar(&'source FunctionBody),
}

struct Export<'source> {
    original: String,
    internal: String,
    lowering: ExportLowering<'source>,
}

pub(super) fn module(block: &Block, leaf: &str) -> Option<Program> {
    let exports = translate::typed_exports(block).ok()?;
    let aliases = shape::aliases(block).ok()?;
    let allows_sequences = !shadows_sequence_builtin(block);
    let mut candidates = Vec::new();
    for (ordinal, (export, body)) in exports.into_iter().enumerate() {
        let internal = internal_name(&export, ordinal);
        let lowered = lower_export(&internal, body, &aliases, allows_sequences);
        candidates.push(Export {
            original: export,
            internal,
            lowering: lowered,
        });
    }
    if !candidates
        .iter()
        .any(|candidate| match &candidate.lowering {
            ExportLowering::Function(function) => function.declarations.has_structured_values(),
            ExportLowering::Sequence { .. } => true,
            ExportLowering::Scalar(_) => false,
        })
    {
        return None;
    }
    let mut declarations = boundary::Declarations::default();
    let mut implementation = String::new();
    let mut fields = Vec::new();
    for Export {
        original,
        internal,
        lowering,
    } in candidates
    {
        let adapter = match lowering {
            ExportLowering::Function(function) => {
                implementation.push_str(&function.gleam);
                let adapter = boundary::export(&internal, &function);
                declarations.include(function.declarations);
                adapter
            }
            ExportLowering::Sequence { gleam, adapter } => {
                implementation.push_str(&gleam);
                adapter
            }
            ExportLowering::Scalar(body) => {
                implementation.push_str(&translate::direct_function(&internal, body)?);
                format!("m.{internal}")
            }
        };
        fields.push(format!("    [{original:?}] = {adapter},"));
        implementation.push('\n');
    }
    let gleam = format!("{}\n{implementation}", boundary::gleam(&declarations));
    let adapter = format!(
        "local m = require(\"./{leaf}_impl\")\n{}return {{\n{}\n}}\n",
        boundary::luau(&declarations),
        fields.join("\n")
    );
    Some(Program { gleam, adapter })
}

fn lower_export<'source>(
    internal: &str,
    body: &'source FunctionBody,
    aliases: &shape::Aliases<'_>,
    allows_sequences: bool,
) -> ExportLowering<'source> {
    if let Ok(function) = function::lower(internal, body, aliases) {
        return ExportLowering::Function(function);
    }
    if allows_sequences && let Some((gleam, adapter)) = sequences::function(internal, body) {
        return ExportLowering::Sequence { gleam, adapter };
    }
    ExportLowering::Scalar(body)
}
