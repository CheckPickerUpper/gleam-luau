use super::{
    function::{Function, ReturnShape},
    shape::{self, Choice, Record, Shape},
};
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone, Copy, Default, PartialEq, Eq, PartialOrd, Ord)]
enum OptionalBoundary {
    #[default]
    Unused,
    InUse,
    Returned,
}

#[derive(Default)]
pub(super) struct Declarations {
    option: OptionalBoundary,
    input_records: BTreeMap<String, Record>,
    fresh_records: BTreeMap<String, Record>,
    returned_records: BTreeSet<String>,
    choices: BTreeMap<String, Choice>,
    decoded_choices: BTreeSet<String>,
}

impl Declarations {
    pub(super) fn require_option(&mut self) {
        self.option = self.option.max(OptionalBoundary::InUse);
    }

    pub(super) fn register_choice(&mut self, choice: &Choice) {
        self.choices.insert(choice.name.clone(), choice.clone());
    }

    pub(super) fn local_record(&mut self, record: &Record) {
        self.fresh_records
            .insert(record.name.clone(), record.clone());
    }

    pub(super) fn argument(&mut self, shape: &Shape) {
        match shape {
            Shape::Scalar(_) => {}
            Shape::Optional(_) => self.require_option(),
            Shape::Record(record) => {
                self.input_records
                    .insert(record.name.clone(), record.clone());
            }
            Shape::Choice(choice) => {
                self.register_choice(choice);
                self.decoded_choices.insert(choice.name.clone());
            }
        }
    }

    pub(super) fn result(&mut self, shape: &ReturnShape) {
        match shape {
            ReturnShape::Scalar(_) => {}
            ReturnShape::Optional(_) => self.option = OptionalBoundary::Returned,
            ReturnShape::Choice(choice) => self.register_choice(choice),
            ReturnShape::FreshRecord(record) => {
                self.local_record(record);
                self.returned_records.insert(record.name.clone());
            }
        }
    }

    pub(super) fn has_structured_values(&self) -> bool {
        self.option != OptionalBoundary::Unused
            || !self.input_records.is_empty()
            || !self.fresh_records.is_empty()
            || !self.choices.is_empty()
    }

    pub(super) fn include(&mut self, declarations: Self) {
        self.option = self.option.max(declarations.option);
        self.input_records.extend(declarations.input_records);
        self.fresh_records.extend(declarations.fresh_records);
        self.returned_records.extend(declarations.returned_records);
        self.choices.extend(declarations.choices);
        self.decoded_choices.extend(declarations.decoded_choices);
    }
}

const OPTION: &str = "pub type Option(a) {\n  Some(value: a)\n  None\n}\n";
const ENCODE_OPTION: &str = "pub fn migration_encode_option(value: Option(a), when_present: fn(a) -> b, when_missing: fn() -> b) -> b {\n  case value {\n    Some(value:) -> when_present(value)\n    None -> when_missing()\n  }\n}\n";
const LUAU_OPTION_FUNCTIONS: &str = "local function present(value)\n    return value\nend\n\nlocal function missing()\n    return nil\nend\n\n";

pub(super) fn gleam(declarations: &Declarations) -> String {
    let mut source = String::new();
    match declarations.option {
        OptionalBoundary::Unused => {}
        OptionalBoundary::InUse => source.push_str(OPTION),
        OptionalBoundary::Returned => {
            source.push_str(OPTION);
            source.push_str(ENCODE_OPTION);
        }
    }
    for record in declarations.input_records.values() {
        let name = shape::input_record_name(record);
        let fields = record
            .fields
            .iter()
            .map(|field| format!("{}: fn() -> {}", field.label, field.scalar.gleam()));
        source.push_str(&record_declaration(&name, "pub ", fields));
    }
    for record in declarations.fresh_records.values() {
        let visibility = match declarations.returned_records.get(&record.name) {
            Some(_) => "pub ",
            None => "",
        };
        let fields = record
            .fields
            .iter()
            .map(|field| format!("{}: {}", field.label, field.scalar.gleam()));
        source.push_str(&record_declaration(&record.name, visibility, fields));
    }
    for choice in declarations.choices.values() {
        source.push_str(&choice_declaration(choice));
    }
    source
}

fn choice_declaration(choice: &Choice) -> String {
    let constructors = choice
        .alternatives
        .iter()
        .map(|alternative| alternative.constructor.as_str())
        .collect::<Vec<_>>()
        .join("\n");
    let arms = choice
        .alternatives
        .iter()
        .map(|alternative| format!("{} -> {:?}", alternative.constructor, alternative.text))
        .collect::<Vec<_>>()
        .join("\n");
    format!(
        "pub type {} {{\n{constructors}\n}}\npub fn {}(choice: {}) -> String {{\ncase choice {{\n{arms}\n}}\n}}\n",
        choice.name, choice.text_function, choice.name
    )
}

fn record_declaration(
    name: &str,
    visibility: &str,
    fields: impl Iterator<Item = String>,
) -> String {
    let fields = fields.collect::<Vec<_>>().join(", ");
    format!("{visibility}type {name} {{\n{name}({fields})\n}}\n")
}

fn decode_name(choice: &Choice) -> String {
    format!("decode_{}", choice.name)
}

pub(super) fn luau(declarations: &Declarations) -> String {
    let mut source = String::new();
    if declarations.option == OptionalBoundary::Returned {
        source.push_str(LUAU_OPTION_FUNCTIONS);
    }
    for (name, choice) in &declarations.choices {
        if !declarations.decoded_choices.contains(name) {
            continue;
        }
        source.push_str(&choice_decoder(name, choice));
    }
    source
}

fn choice_decoder(name: &str, choice: &Choice) -> String {
    let cases = choice
        .alternatives
        .iter()
        .map(|alternative| {
            format!(
                "    if value == {:?} then return m.{} end",
                alternative.text, alternative.constructor
            )
        })
        .collect::<Vec<_>>()
        .join("\n");
    let decoder = decode_name(choice);
    format!(
        "local function {decoder}(value)\n{cases}\n    if type(value) == \"string\" then\n        error(\"invalid {name} literal: \" .. value)\n    end\n    error(\"expected a {name} string literal, got \" .. type(value))\nend\n\n"
    )
}

pub(super) fn export(internal: &str, function: &Function) -> String {
    let mut parameters = Vec::new();
    let mut arguments = Vec::new();
    let mut code = String::new();
    for (ordinal, parameter) in function.parameters.iter().enumerate() {
        let wire = format!("argument_{ordinal}");
        let decoded = format!("decoded_{ordinal}");
        let binding = match &parameter.shape {
            Shape::Scalar(_) => {
                parameters.push(wire.clone());
                arguments.push(wire);
                continue;
            }
            Shape::Optional(_) => format!(
                "    local {decoded}\n    if {wire} == nil then\n        {decoded} = m.None\n    else\n        {decoded} = m.Some({wire})\n    end\n"
            ),
            Shape::Choice(choice) => {
                format!("    local {decoded} = {}({wire})\n", decode_name(choice))
            }
            Shape::Record(record) => {
                let name = shape::input_record_name(record);
                let fields = record
                    .fields
                    .iter()
                    .map(|field| format!("function() return {wire}[{:?}] end", field.source_name))
                    .collect::<Vec<_>>()
                    .join(", ");
                format!("    local {decoded} = m.{name}({fields})\n")
            }
        };
        code.push_str(&binding);
        parameters.push(wire);
        arguments.push(decoded);
    }
    let call = format!("m.{internal}({})", arguments.join(", "));
    let result = match &function.result {
        ReturnShape::Scalar(_) => format!("    return {call}\n"),
        ReturnShape::Optional(_) => {
            format!("    return m.migration_encode_option({call}, present, missing)\n")
        }
        ReturnShape::Choice(choice) => format!("    return m.{}({call})\n", choice.text_function),
        ReturnShape::FreshRecord(record) => {
            let fields = record
                .fields
                .iter()
                .map(|field| format!("[{:?}] = result[{:?}]", field.source_name, field.label))
                .collect::<Vec<_>>()
                .join(", ");
            format!("    local result = {call}\n    return {{ {fields} }}\n")
        }
    };
    format!("function({})\n{code}{result}end", parameters.join(", "))
}
