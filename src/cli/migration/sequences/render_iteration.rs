use super::{GleamBlock, ItemFunction, Operation, Parameter, Sequence, SequenceInput, output_type};

#[derive(Clone, Copy)]
enum ReturnValue {
    Array,
    Scalar,
}

pub(super) fn render_sequence(export: &str, sequence: &Sequence) -> (String, String) {
    let mut gleam = String::new();
    if let SequenceInput::Parameter(parameter) = &sequence.input {
        gleam.push_str(&input_bridge(export, parameter));
    }
    let input = match &sequence.input {
        SequenceInput::Parameter(parameter) => parameter.gleam_name.clone(),
        SequenceInput::DenseLiteral { elements, .. } => format!("[{}]", elements.join(", ")),
    };
    let mut bindings = sequence.local_bindings.clone();
    let (value, return_value) = match &sequence.operation {
        Operation::Map { transform, .. } => {
            gleam.push_str(&map_declaration(export));
            let transform = item_function(transform, &[]);
            (
                format!("sequence_map_{export}({input}, {transform}, [])"),
                ReturnValue::Array,
            )
        }
        Operation::Filter { keep } => {
            gleam.push_str(&filter_declaration(export));
            let keep = item_function(keep, &[]);
            (
                format!("sequence_filter_{export}({input}, {keep}, [])"),
                ReturnValue::Array,
            )
        }
        Operation::FilterMap {
            keep,
            transform,
            reversed,
            ..
        } => {
            gleam.push_str(&fold_declaration(export));
            let select = filter_map_function(keep, transform, reversed);
            let call = format!("sequence_fold_{export}({input}, [], {select})");
            (
                format!("{call}\n    |> sequence_reverse_{export}([])"),
                ReturnValue::Array,
            )
        }
        Operation::Fold {
            accumulator,
            seed,
            reduce,
            ..
        } => {
            gleam.push_str(&fold_declaration(export));
            bindings.push(format!("let {accumulator} = {seed}"));
            let reduce = item_function(reduce, &[accumulator]);
            (
                format!("sequence_fold_{export}({input}, {accumulator}, {reduce})"),
                ReturnValue::Scalar,
            )
        }
    };
    let scalar = output_type(sequence).gleam();
    let output_type = match return_value {
        ReturnValue::Array => {
            gleam.push_str(&reverse_declaration(export));
            gleam.push_str(&output_bridge(export, scalar));
            format!("List({scalar})")
        }
        ReturnValue::Scalar => {
            if let SequenceInput::Parameter(_) = &sequence.input {
                gleam.push_str(&reverse_declaration(export));
            }
            scalar.to_owned()
        }
    };
    bindings.push(value);
    let parameters = ordered_parameters(sequence);
    let gleam_parameters = parameters
        .iter()
        .map(parameter_declaration)
        .collect::<Vec<_>>()
        .join(", ");
    let body = bindings.join("\n    ");
    let gleam =
        format!("{gleam}pub fn {export}({gleam_parameters}) -> {output_type} {{\n    {body}\n}}\n");

    (gleam, render_adapter(export, &parameters, return_value))
}

enum CallParameter<'a> {
    Array(&'a Parameter),
    Scalar(&'a Parameter),
}

fn ordered_parameters(sequence: &Sequence) -> Vec<CallParameter<'_>> {
    let mut parameters = sequence
        .scalar_parameters
        .iter()
        .map(CallParameter::Scalar)
        .collect::<Vec<_>>();
    if let SequenceInput::Parameter(parameter) = &sequence.input {
        parameters.push(CallParameter::Array(parameter));
    }
    parameters.sort_unstable_by_key(|parameter| match parameter {
        CallParameter::Array(parameter) | CallParameter::Scalar(parameter) => parameter.position,
    });
    parameters
}

fn parameter_declaration(parameter: &CallParameter<'_>) -> String {
    match parameter {
        CallParameter::Array(parameter) => {
            format!(
                "{}: List({})",
                parameter.gleam_name,
                parameter.scalar.gleam()
            )
        }
        CallParameter::Scalar(parameter) => {
            format!("{}: {}", parameter.gleam_name, parameter.scalar.gleam())
        }
    }
}

fn item_function(function: &ItemFunction, preceding: &[&str]) -> String {
    let parameters = preceding
        .iter()
        .copied()
        .chain([function.binding.as_str()])
        .collect::<Vec<_>>()
        .join(", ");
    let body = render_block(&function.body, &function.body.expression, "\n        ");
    format!("fn({parameters}) {{\n        {body}\n    }}")
}

fn filter_map_function(keep: &ItemFunction, transform: &GleamBlock, reversed: &str) -> String {
    let kept_value = format!("[{}, ..{reversed}]", transform.expression);
    let keep_body = render_block(transform, &kept_value, "\n                ");
    let condition = &keep.body.expression;
    let selection = format!(
        "case {condition} {{\n            True -> {{\n                {keep_body}\n            }}\n            False -> {reversed}\n        }}"
    );
    let body = render_block(&keep.body, &selection, "\n        ");
    format!(
        "fn({reversed}, {}) {{\n        {body}\n    }}",
        keep.binding
    )
}

fn render_block(block: &GleamBlock, tail: &str, separator: &str) -> String {
    block
        .local_bindings
        .iter()
        .map(String::as_str)
        .chain([tail])
        .collect::<Vec<_>>()
        .join(separator)
}

fn render_adapter(
    export: &str,
    parameters: &[CallParameter<'_>],
    return_value: ReturnValue,
) -> String {
    let signature = (1..=parameters.len())
        .map(|position| format!("argument_{position}"))
        .collect::<Vec<_>>()
        .join(", ");
    let mut body = format!("function({signature})\n");
    let mut call_arguments = Vec::new();
    for (position, parameter) in parameters.iter().enumerate() {
        let argument = format!("argument_{}", position + 1);
        match parameter {
            CallParameter::Array(_) => {
                body.push_str(&array_input(export, &argument));
                call_arguments.push("items".to_owned());
            }
            CallParameter::Scalar(_) => call_arguments.push(argument),
        }
    }
    let call_arguments = call_arguments.join(", ");
    let call = format!("m.{export}({call_arguments})");
    match return_value {
        ReturnValue::Array => format!(
            "{body}    local result = {{}}\n    local index = 1\n    m.sequence_visit_{export}({call}, function(item)\n        result[index] = item\n        index += 1\n    end)\n    return result\nend"
        ),
        ReturnValue::Scalar => format!("{body}    return {call}\nend"),
    }
}

fn array_input(export: &str, argument: &str) -> String {
    format!(
        "    local reversed = m.sequence_empty_{export}()\n    for _, item in ipairs({argument}) do\n        reversed = m.sequence_prepend_{export}(item, reversed)\n    end\n    local items = m.sequence_input_order_{export}(reversed)\n"
    )
}

fn input_bridge(export: &str, parameter: &Parameter) -> String {
    let scalar = parameter.scalar.gleam();
    format!(
        "pub fn sequence_empty_{export}() -> List({scalar}) {{
    []
}}

pub fn sequence_prepend_{export}(item: {scalar}, items: List({scalar})) -> List({scalar}) {{
    [item, ..items]
}}

pub fn sequence_input_order_{export}(reversed: List({scalar})) -> List({scalar}) {{
    sequence_reverse_{export}(reversed, [])
}}

"
    )
}

fn output_bridge(export: &str, scalar: &str) -> String {
    format!(
        "pub fn sequence_visit_{export}(items: List({scalar}), append: fn({scalar}) -> Nil) -> Nil {{
    case items {{
        [] -> Nil
        [item, ..rest] -> {{
            append(item)
            sequence_visit_{export}(rest, append)
        }}
    }}
}}

"
    )
}

fn reverse_declaration(export: &str) -> String {
    format!(
        "fn sequence_reverse_{export}(items: List(a), reversed: List(a)) -> List(a) {{
    case items {{
        [] -> reversed
        [item, ..rest] -> sequence_reverse_{export}(rest, [item, ..reversed])
    }}
}}

"
    )
}

fn map_declaration(export: &str) -> String {
    format!(
        "fn sequence_map_{export}(items: List(a), transform: fn(a) -> b, reversed: List(b)) -> List(b) {{
    case items {{
        [] -> sequence_reverse_{export}(reversed, [])
        [item, ..rest] -> sequence_map_{export}(rest, transform, [transform(item), ..reversed])
    }}
}}

"
    )
}

fn filter_declaration(export: &str) -> String {
    format!(
        "fn sequence_filter_{export}(items: List(a), keep: fn(a) -> Bool, reversed: List(a)) -> List(a) {{
    case items {{
        [] -> sequence_reverse_{export}(reversed, [])
        [item, ..rest] -> case keep(item) {{
            True -> sequence_filter_{export}(rest, keep, [item, ..reversed])
            False -> sequence_filter_{export}(rest, keep, reversed)
        }}
    }}
}}

"
    )
}

fn fold_declaration(export: &str) -> String {
    format!(
        "fn sequence_fold_{export}(items: List(a), accumulator: b, reduce: fn(b, a) -> b) -> b {{
    case items {{
        [] -> accumulator
        [item, ..rest] -> sequence_fold_{export}(rest, reduce(accumulator, item), reduce)
    }}
}}

"
    )
}
