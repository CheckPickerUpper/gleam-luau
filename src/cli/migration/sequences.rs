use super::translate::Scalar;
use full_moon::ast::FunctionBody;

mod plan_iteration;
mod render_iteration;

struct Parameter {
    position: usize,
    gleam_name: String,
    scalar: Scalar,
}

enum SequenceInput {
    Parameter(Parameter),
    DenseLiteral {
        elements: Vec<String>,
        scalar: Scalar,
    },
}

struct ItemFunction {
    binding: String,
    body: GleamBlock,
}

struct GleamBlock {
    local_bindings: Vec<String>,
    expression: String,
}

enum Operation {
    Map {
        transform: ItemFunction,
        output: Scalar,
    },
    Filter {
        keep: ItemFunction,
    },
    FilterMap {
        keep: ItemFunction,
        transform: GleamBlock,
        reversed: String,
        output: Scalar,
    },
    Fold {
        accumulator: String,
        seed: String,
        reduce: ItemFunction,
        output: Scalar,
    },
}

struct Sequence {
    input: SequenceInput,
    scalar_parameters: Vec<Parameter>,
    local_bindings: Vec<String>,
    operation: Operation,
}

fn element_type(input: &SequenceInput) -> Scalar {
    match input {
        SequenceInput::Parameter(parameter) => parameter.scalar,
        SequenceInput::DenseLiteral { scalar, .. } => *scalar,
    }
}

fn output_type(sequence: &Sequence) -> Scalar {
    match &sequence.operation {
        Operation::Map { output, .. }
        | Operation::FilterMap { output, .. }
        | Operation::Fold { output, .. } => *output,
        Operation::Filter { .. } => element_type(&sequence.input),
    }
}

pub(super) fn function(export: &str, body: &FunctionBody) -> Option<(String, String)> {
    let plan = plan_iteration::read_sequence(body)?;
    Some(render_iteration::render_sequence(export, &plan))
}
