use super::super::translate::{Finding, Scalar, name, valid_name};
use full_moon::{
    ast::{
        Block, Stmt,
        luau::{TypeDeclaration, TypeFieldKey, TypeInfo},
    },
    node::Node,
    tokenizer::{Position, TokenReference},
};
use std::collections::{BTreeMap, BTreeSet};

pub(super) enum Shape {
    Scalar(Scalar),
    Optional(Scalar),
    Record(Record),
    Choice(Choice),
}

#[derive(Clone, PartialEq, Eq)]
pub(super) struct Record {
    pub(super) name: String,
    pub(super) fields: Vec<RecordField>,
}

#[derive(Clone, PartialEq, Eq)]
pub(super) struct RecordField {
    pub(super) source_name: String,
    pub(super) label: String,
    pub(super) scalar: Scalar,
}

#[derive(Clone, PartialEq, Eq)]
pub(super) struct Choice {
    pub(super) name: String,
    pub(super) text_function: String,
    pub(super) alternatives: Vec<Alternative>,
}

#[derive(Clone, PartialEq, Eq)]
pub(super) struct Alternative {
    pub(super) text: String,
    pub(super) constructor: String,
}

pub(super) struct Aliases<'source>(BTreeMap<String, &'source TypeInfo>);

pub(super) fn aliases(block: &Block) -> Result<Aliases<'_>, Finding> {
    let mut definitions = BTreeMap::new();
    for statement in block.stmts() {
        let declaration: &TypeDeclaration = if let Stmt::TypeDeclaration(local) = statement {
            local
        } else if let Stmt::ExportedTypeDeclaration(export) = statement {
            export.type_declaration()
        } else {
            continue;
        };
        let alias = name(declaration.type_name());
        if declaration.generics().is_some() {
            return Err(Finding::at(declaration, "generic type declaration"));
        }
        if definitions
            .insert(alias, declaration.type_definition())
            .is_some()
        {
            return Err(Finding::at(declaration, "duplicate type declaration"));
        }
    }
    Ok(Aliases(definitions))
}

pub(super) fn position(node: &impl Node) -> usize {
    node.start_position().map_or(0, Position::bytes)
}

fn title(name: &str) -> String {
    let title = name
        .split(|character: char| !character.is_ascii_alphanumeric())
        .filter_map(|word| {
            let mut letters = word.chars();
            let first = letters.next()?;
            Some(format!(
                "{}{}",
                first.to_ascii_uppercase(),
                letters.as_str()
            ))
        })
        .collect::<String>();
    if title.starts_with(|character: char| character.is_ascii_uppercase()) {
        return title;
    }
    format!("Value{title}")
}

pub(super) fn field(source_name: String, scalar: Scalar, ordinal: usize) -> RecordField {
    let label = source_name.to_ascii_lowercase();
    let label = match gleam_core::parse::lexer::string_to_keyword(&label) {
        None if valid_name(&label)
            && label == source_name
            && !label.starts_with("migration_field_") =>
        {
            label
        }
        None | Some(_) => format!("migration_field_{ordinal}"),
    };
    RecordField {
        source_name,
        label,
        scalar,
    }
}

pub(super) fn record_name(name: &str, node: &impl Node) -> String {
    format!("{}Record{}", title(name), position(node))
}

pub(super) fn input_record_name(record: &Record) -> String {
    format!("{}Input", record.name)
}

fn primitive(name: &str) -> Option<Scalar> {
    match name {
        "number" => Some(Scalar::Number),
        "boolean" => Some(Scalar::Boolean),
        "string" => Some(Scalar::Text),
        _ => None,
    }
}

pub(super) fn string(token: &TokenReference) -> Result<String, Finding> {
    let raw = name(token);
    let inner = ['"', '\'']
        .into_iter()
        .find_map(|quote| raw.strip_prefix(quote)?.strip_suffix(quote))
        .ok_or_else(|| Finding::at(token, "unsupported singleton string delimiter"))?;
    let mut text = String::new();
    let mut characters = inner.chars();
    while let Some(character) = characters.next() {
        let character = match character {
            '\\' => match characters.next() {
                Some('n') => '\n',
                Some('r') => '\r',
                Some('t') => '\t',
                Some(character @ ('\'' | '"' | '\\')) => character,
                Some(_) | None => {
                    return Err(Finding::at(token, "unsupported singleton string escape"));
                }
            },
            character if character.is_control() => {
                return Err(Finding::at(
                    token,
                    "unsupported singleton string control character",
                ));
            }
            character => character,
        };
        text.push(character);
    }
    Ok(text)
}

fn resolve<'source>(
    mut source: &'source TypeInfo,
    aliases: &'source Aliases<'source>,
    mut label: String,
) -> Result<(&'source TypeInfo, String), Finding> {
    let mut visited = BTreeSet::new();
    loop {
        if let TypeInfo::Tuple { types, .. } = source
            && types.len() == 1
        {
            let Some(only) = types.iter().next() else {
                return Err(Finding::at(source, "empty parenthesized type"));
            };
            source = only;
        } else if let TypeInfo::Basic(token) = source {
            let key = name(token);
            let Some((alias, declaration)) = aliases.0.get_key_value(&key) else {
                return Ok((source, label));
            };
            if !visited.insert(alias) {
                return Err(Finding::at(token, "recursive type alias"));
            }
            source = declaration;
            label.clone_from(alias);
        } else {
            return Ok((source, label));
        }
    }
}

fn read_scalar(source: &TypeInfo, aliases: &Aliases<'_>) -> Result<Scalar, Finding> {
    let (source, _) = resolve(source, aliases, String::new())?;
    let TypeInfo::Basic(token) = source else {
        return Err(Finding::at(source, "expected a scalar annotation"));
    };
    primitive(&name(token)).ok_or_else(|| Finding::at(source, "unknown scalar annotation"))
}

fn read_choice<'source>(
    name: &str,
    site: &TypeInfo,
    members: impl Iterator<Item = &'source TypeInfo>,
) -> Result<Choice, Finding> {
    let position = position(site);
    let name = format!("{}Choice{position}", title(name));
    let mut alternatives = Vec::new();
    let mut seen = BTreeSet::new();
    for (ordinal, member) in members.enumerate() {
        let TypeInfo::String(literal) = member else {
            return Err(Finding::at(
                member,
                "expected a closed string literal union",
            ));
        };
        let text = string(literal)?;
        if !seen.insert(text.clone()) {
            continue;
        }
        let constructor = format!("{name}{}At{ordinal}", title(&text));
        alternatives.push(Alternative { text, constructor });
    }
    if alternatives.is_empty() {
        return Err(Finding::at(site, "empty string literal union"));
    }
    Ok(Choice {
        name,
        text_function: format!("migration_choice_{position}_text"),
        alternatives,
    })
}

pub(super) fn read(
    source: &TypeInfo,
    aliases: &Aliases<'_>,
    label: &str,
) -> Result<Shape, Finding> {
    let (source, label) = resolve(source, aliases, label.to_owned())?;
    match source {
        TypeInfo::Basic(_) => Ok(Shape::Scalar(read_scalar(source, aliases)?)),
        TypeInfo::Optional { base, .. } => Ok(Shape::Optional(read_scalar(base, aliases)?)),
        TypeInfo::Union(union) => {
            let mut members = union.types().iter();
            if let (Some(first), Some(second), None) =
                (members.next(), members.next(), members.next())
            {
                if matches!(first, TypeInfo::Basic(token) if name(token) == "nil") {
                    return Ok(Shape::Optional(read_scalar(second, aliases)?));
                }
                if matches!(second, TypeInfo::Basic(token) if name(token) == "nil") {
                    return Ok(Shape::Optional(read_scalar(first, aliases)?));
                }
            }
            Ok(Shape::Choice(read_choice(
                &label,
                source,
                union.types().iter(),
            )?))
        }
        TypeInfo::String(_) => Ok(Shape::Choice(read_choice(
            &label,
            source,
            std::iter::once(source),
        )?)),
        TypeInfo::Table { fields, .. } => {
            let mut seen = BTreeSet::new();
            let mut record_fields = Vec::new();
            for (ordinal, annotated) in fields.iter().enumerate() {
                let TypeFieldKey::Name(key) = annotated.key() else {
                    return Err(Finding::at(annotated, "record has a computed key"));
                };
                if annotated
                    .access()
                    .is_some_and(|access| name(access) == "write")
                {
                    return Err(Finding::at(annotated, "write-only record field"));
                }
                let key = name(key);
                if !seen.insert(key.clone()) {
                    return Err(Finding::at(annotated, "duplicate record field"));
                }
                record_fields.push(field(
                    key,
                    read_scalar(annotated.value(), aliases)?,
                    ordinal,
                ));
            }
            if record_fields.is_empty() {
                return Err(Finding::at(source, "empty record annotation"));
            }
            Ok(Shape::Record(Record {
                name: record_name(&label, source),
                fields: record_fields,
            }))
        }
        TypeInfo::Array { .. }
        | TypeInfo::Boolean(_)
        | TypeInfo::Callback { .. }
        | TypeInfo::Generic { .. }
        | TypeInfo::GenericPack { .. }
        | TypeInfo::Intersection(_)
        | TypeInfo::Module { .. }
        | TypeInfo::Typeof { .. }
        | TypeInfo::Tuple { .. }
        | TypeInfo::Variadic { .. }
        | TypeInfo::VariadicPack { .. }
        | _ => Err(Finding::at(source, "annotation needs the Luau runtime")),
    }
}
