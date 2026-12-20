use super::super::translate::{literal, name, valid_name};
use super::{Binding, Result, Scope, generated_name, identifier};
use full_moon::{
    ast::{
        Assignment, Block, CompoundAssignment, Expression, Field, Index, Prefix, Stmt, Suffix, Var,
        VarExpression,
    },
    node::Node,
    tokenizer::{Position, TokenReference},
    visitors::{Visit, Visitor},
};
use gleam_luau::supports_direct_function_arity;
use std::collections::{BTreeMap, BTreeSet};

#[derive(Clone, PartialEq, Eq)]
pub(super) struct Shape(Vec<FieldShape>);

#[derive(Clone, PartialEq, Eq)]
struct FieldShape {
    name: String,
    gleam_type: &'static str,
}

struct Row {
    fields: Vec<RowField>,
}

struct RowField {
    shape: FieldShape,
    value: String,
}

struct IndexedAssignment<'a> {
    collection: &'a TokenReference,
    index: &'a Expression,
    value: &'a Expression,
}

#[derive(Clone)]
pub(super) struct Collection {
    local: String,
    insertion: Insertion,
    lookup: String,
}

#[derive(Clone)]
enum Insertion {
    Direct(String),
    Adapter { insert: String, create: String },
}

fn row(expr: &Expression) -> Option<Row> {
    let Expression::TableConstructor(table) = expr else {
        return None;
    };
    if table.fields().is_empty() {
        return None;
    }
    let mut fields = Vec::new();
    let mut seen = BTreeSet::new();
    for field in table.fields() {
        let Field::NameKey { key, value, .. } = field else {
            return None;
        };
        let label = name(key);
        if !seen.insert(label.clone()) {
            return None;
        }
        let (gleam_type, value) = literal(value)?;
        fields.push(RowField {
            shape: FieldShape {
                name: label,
                gleam_type,
            },
            value,
        });
    }
    Some(Row { fields })
}

fn indexed(var: &VarExpression) -> Option<(&TokenReference, &Expression)> {
    let Prefix::Name(id) = var.prefix() else {
        return None;
    };
    let mut suffixes = var.suffixes();
    let Suffix::Index(Index::Brackets { expression, .. }) = suffixes.next()? else {
        return None;
    };
    suffixes
        .next()
        .is_none()
        .then_some((id, expression.as_ref()))
}
fn target(var: &Var) -> Option<(&TokenReference, &Expression)> {
    let Var::Expression(expr) = var else {
        return None;
    };
    indexed(expr)
}

fn indexed_assignment(set: &Assignment) -> Option<IndexedAssignment<'_>> {
    if set.variables().len() != 1 || set.expressions().len() != 1 {
        return None;
    }
    let (collection, index) = set.variables().iter().next().and_then(target)?;
    let value = set.expressions().iter().next()?;
    Some(IndexedAssignment {
        collection,
        index,
        value,
    })
}

#[derive(Default)]
struct Uses {
    covered: BTreeSet<Position>,
    shapes: BTreeMap<String, Shape>,
    unstable: BTreeSet<String>,
}
impl Visitor for Uses {
    fn visit_var_expression(&mut self, expr: &VarExpression) {
        if let Some((id, _)) = indexed(expr)
            && let Some(position) = id.start_position()
        {
            self.covered.insert(position);
        }
    }
    fn visit_compound_assignment(&mut self, set: &CompoundAssignment) {
        if let Some((id, _)) = target(set.lhs()) {
            self.unstable.insert(name(id));
        }
    }
    fn visit_assignment(&mut self, set: &Assignment) {
        if let Some(IndexedAssignment {
            collection, value, ..
        }) = indexed_assignment(set)
            && let Some(row) = row(value)
        {
            let key = name(collection);
            let shape = Shape(row.fields.into_iter().map(|field| field.shape).collect());
            if self.shapes.get(&key).is_none_or(|known| *known == shape) {
                self.shapes.insert(key, shape);
                return;
            }
            self.unstable.insert(key);
            return;
        }
        for (id, _) in set.variables().iter().filter_map(target) {
            self.unstable.insert(name(id));
        }
    }
}

pub(super) fn infer(block: &Block) -> BTreeMap<String, Shape> {
    let mut uses = Uses::default();
    block.visit(&mut uses);
    let mut tables = BTreeSet::new();
    for stmt in block.stmts() {
        if let Stmt::LocalAssignment(local) = stmt
            && local.names().len() == 1
            && local.expressions().len() == 1
            && matches!(local.expressions().iter().next(),Some(Expression::TableConstructor(t)) if t.fields().is_empty())
            && let Some(id) = local.names().iter().next()
            && valid_name(&name(id))
            && !name(id).contains('_')
            && let Some(position) = id.start_position()
            && tables.insert(name(id))
        {
            uses.covered.insert(position);
        }
    }
    for token in block.tokens() {
        if token
            .start_position()
            .is_none_or(|position| !uses.covered.contains(&position))
        {
            tables.remove(&name(token));
        }
    }
    uses.shapes
        .retain(|key, _| tables.contains(key) && !uses.unstable.contains(key));
    uses.shapes
}

impl Scope {
    pub(super) fn new_index(&mut self, id: &TokenReference) -> Option<String> {
        let key = name(id);
        let Shape(fields) = self.records.get(&key)?;
        let mut title = key.clone();
        title.get_mut(..1)?.make_ascii_uppercase();
        let new_collection = generated_name(&format!("new_{key}"));
        let lookup = generated_name(&format!("lookup_{key}"));
        self.declarations.borrow_mut().insert(format!(
            "pub type {title}Index\n\
            @external(javascript, \"roblox:op\", \"empty_table\")\nfn {new_collection}() -> {title}Index\n\
            @external(javascript, \"roblox:op\", \"index\")\nfn {lookup}(items: {title}Index, key: Value) -> Value"
        ));
        let insertion = self.declare_record_insertion(&key, &title, fields);
        let local = self.fresh_local(&key);
        let statement = format!("let {local} = {new_collection}()");
        self.locals.insert(
            key,
            Binding::RecordCollection(Collection {
                local,
                insertion,
                lookup,
            }),
        );
        Some(statement)
    }
    fn declare_record_insertion(&self, key: &str, title: &str, fields: &[FieldShape]) -> Insertion {
        let insert = generated_name(&format!("insert_{key}"));
        let field_parameters = fields
            .iter()
            .map(|field| format!("field_{}", identifier(&field.name)))
            .collect::<Vec<_>>();
        if supports_direct_function_arity(fields.len().saturating_add(2)) {
            let labels = fields
                .iter()
                .map(|field| field.name.as_str())
                .collect::<Vec<_>>()
                .join(":");
            let parameters = fields
                .iter()
                .zip(&field_parameters)
                .map(|(field, parameter)| format!("{parameter}: {}", field.gleam_type))
                .collect::<Vec<_>>()
                .join(", ");
            self.declarations.borrow_mut().insert(format!(
                "@external(javascript, \"roblox:insert_record:{labels}\", \"insert\")\nfn {insert}(items: {title}Index, key: Value, {parameters}) -> Nil"
            ));
            return Insertion::Direct(insert);
        }
        let types = fields
            .iter()
            .map(|field| field.gleam_type)
            .collect::<Vec<_>>()
            .join(", ");
        let fields = fields
            .iter()
            .zip(&field_parameters)
            .map(|(field, argument)| format!("{} = {argument}", field.name))
            .collect::<Vec<_>>()
            .join(", ");
        let create = self.adapter_field(
            &format!("create_{key}_entry"),
            &format!(
                "function({}) return {{ {fields} }} end",
                field_parameters.join(", ")
            ),
            &format!("fn({types}) -> {title}Entry"),
        );
        self.declarations.borrow_mut().insert(format!(
            "pub type {title}Entry\n\
            @external(javascript, \"roblox:call\", \"rawset\")\nfn {insert}(items: {title}Index, key: Value, entry: {title}Entry) -> {title}Index"
        ));
        Insertion::Adapter { insert, create }
    }
    pub(super) fn read_entry(&self, var: &VarExpression) -> Result<Option<String>> {
        if let Some((id, index)) = indexed(var)
            && let Some(Binding::RecordCollection(collection)) = self.locals.get(&name(id))
        {
            return Ok(Some(format!(
                "{}({}, {})",
                collection.lookup,
                collection.local,
                self.value(index)?
            )));
        }
        Ok(None)
    }
    pub(super) fn insert_entry(&self, set: &Assignment) -> Result<Option<String>> {
        let Some(IndexedAssignment {
            collection,
            index,
            value,
        }) = indexed_assignment(set)
        else {
            return Ok(None);
        };
        let Some(Binding::RecordCollection(collection)) = self.locals.get(&name(collection)) else {
            return Ok(None);
        };
        let Some(row) = row(value) else {
            return Ok(None);
        };
        let local = &collection.local;
        let key = self.value(index)?;
        let values = row
            .fields
            .into_iter()
            .map(|field| field.value)
            .collect::<Vec<_>>()
            .join(", ");
        let statement = match &collection.insertion {
            Insertion::Direct(insert) => format!("let _ = {insert}({local}, {key}, {values})"),
            Insertion::Adapter { insert, create } => {
                format!("let _ = {insert}({local}, {key}, {create}({values}))")
            }
        };
        Ok(Some(statement))
    }
}
