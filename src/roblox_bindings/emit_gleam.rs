use std::collections::{BTreeMap, BTreeSet, btree_map::Entry};

use camino::{Utf8Path, Utf8PathBuf};
use ecow::EcoString;

use crate::luau::roblox_intrinsic::{
    SPEC_CALLBACK_SET, SPEC_ENUM_PREFIX, SPEC_EVENT_CONNECT, SPEC_EVENT_ONCE, SPEC_EVENT_WAIT,
    SPEC_EVENT_WAIT_TUPLE, SPEC_NEW, SPEC_SERVICE,
};

use super::{
    GenerateRobloxError, GeneratedRobloxPackage,
    api_dump::PropertyAccess,
    api_model::{
        ClassCreationKind, ClassLeafKind, ClassServiceKind, EnumModel, InstanceClassModel,
        ModuleEmission, ResolvedMember, ResolvedParameter, ResolvedReturn, RobloxApiModel,
        TypedSlot, YieldKind,
    },
    foundation::{
        DATA_MODEL_EXTRAS_SOURCE, FOUNDATION_MODULES, FoundationGroup, INSTANCE_EXTRAS_SOURCE,
        TYPES_MODULE_NAME, TYPES_PRELUDE_SOURCE, WORKSPACE_EXTRAS_SOURCE, foundation_relative_path,
    },
    gleam_names::{
        IdentifierKind, MemberPrefix, claim_unique_identifier, prefixed_member_identifier,
        sanitize_gleam_identifier,
    },
    render_types::{
        ClassTypePosition, ModuleImports, render_callback_return_type, render_class_type,
        render_event_slot_type, render_getter_spec, render_method_return_spec,
        render_param_slot_type, render_setter_spec,
    },
};

struct StagedSource {
    origin: String,
    contents: String,
}

struct ClassModuleTarget {
    relative_path: Utf8PathBuf,
    origin: String,
}

#[derive(Clone, Copy)]
struct EmittedClassView<'a> {
    class_model: &'a InstanceClassModel,
    creation_kind: ClassCreationKind,
    service_kind: ClassServiceKind,
    members: &'a [ResolvedMember],
}

struct ClassModuleWriter<'a> {
    model: &'a RobloxApiModel,
    class: EmittedClassView<'a>,
    imports: ModuleImports,
    claimed_names: BTreeSet<String>,
    sections: Vec<String>,
}

/// Emits the complete 2-layer acyclic `gleam_roblox` source tree from a resolved API model.
pub(super) fn emit_gleam_package(
    model: &RobloxApiModel,
) -> Result<GeneratedRobloxPackage, GenerateRobloxError> {
    let mut staged: BTreeMap<Utf8PathBuf, StagedSource> = BTreeMap::new();

    let types_path = Utf8PathBuf::from(foundation_relative_path(
        FoundationGroup::Root,
        TYPES_MODULE_NAME,
    ));
    let types_origin = format!("foundation module {types_path}");
    let types_contents = format_generated_module(&types_path, &emit_types_module(model))?;
    insert_staged(
        &mut staged,
        types_path,
        StagedSource {
            origin: types_origin,
            contents: types_contents,
        },
    )?;

    for foundation in FOUNDATION_MODULES {
        let relative_path = foundation_relative_path(foundation.group, foundation.module_name);
        insert_staged(
            &mut staged,
            Utf8PathBuf::from(&relative_path),
            StagedSource {
                origin: format!("foundation module {relative_path}"),
                contents: foundation.source.to_owned(),
            },
        )?;
    }

    let mut enum_count = 0_usize;
    for enum_model in model.enums.values() {
        let relative_path =
            Utf8PathBuf::from(format!("roblox/enums/{}.gleam", enum_model.module_name));
        let contents = format_generated_module(&relative_path, &emit_enum_module(enum_model))?;
        insert_staged(
            &mut staged,
            relative_path,
            StagedSource {
                origin: format!("Roblox enum {}", enum_model.raw_name),
                contents,
            },
        )?;
        enum_count += 1;
    }

    let mut class_count = 0_usize;
    for class_model in model.instance_classes.values() {
        let (module_name, emitted_view) = match &class_model.emit_module {
            ModuleEmission::TypeOnly => continue,
            ModuleEmission::Emit {
                module_name,
                creation_kind,
                service_kind,
                members,
            } => (
                module_name,
                EmittedClassView {
                    class_model,
                    creation_kind: *creation_kind,
                    service_kind: *service_kind,
                    members,
                },
            ),
        };
        let target = class_module_target(module_name, emitted_view);
        let raw_source = emit_class_module(model, emitted_view);
        let contents = format_generated_module(&target.relative_path, &raw_source)?;
        insert_staged(
            &mut staged,
            target.relative_path,
            StagedSource {
                origin: target.origin,
                contents,
            },
        )?;
        class_count += 1;
    }

    let files = staged
        .into_iter()
        .map(|(path, source)| (path, source.contents))
        .collect();

    Ok(GeneratedRobloxPackage {
        files,
        class_count,
        enum_count,
    })
}

#[must_use]
fn class_module_target(module_name: &str, class: EmittedClassView<'_>) -> ClassModuleTarget {
    let raw_name = &class.class_model.raw_name;
    match class.service_kind {
        ClassServiceKind::Service => ClassModuleTarget {
            relative_path: Utf8PathBuf::from(format!("roblox/services/{module_name}.gleam")),
            origin: format!("Roblox service {raw_name}"),
        },
        ClassServiceKind::NonService => ClassModuleTarget {
            relative_path: Utf8PathBuf::from(format!("roblox/instances/{module_name}.gleam")),
            origin: format!("Roblox instance class {raw_name}"),
        },
    }
}

fn format_generated_module(path: &Utf8Path, raw: &str) -> Result<String, GenerateRobloxError> {
    let source = EcoString::from(raw);
    let mut formatted = String::with_capacity(raw.len());
    gleam_format::pretty(&mut formatted, &source, path).map_err(|cause| {
        GenerateRobloxError::FormatGeneratedModule {
            path: path.to_owned(),
            cause: Box::new(cause),
        }
    })?;
    Ok(formatted)
}

fn insert_staged(
    staged: &mut BTreeMap<Utf8PathBuf, StagedSource>,
    relative_path: Utf8PathBuf,
    source: StagedSource,
) -> Result<(), GenerateRobloxError> {
    match staged.entry(relative_path) {
        Entry::Vacant(slot) => {
            slot.insert(source);
            Ok(())
        }
        Entry::Occupied(existing) => Err(GenerateRobloxError::FileCollision {
            path: existing.key().clone(),
            existing: existing.get().origin.clone(),
            incoming: source.origin,
        }),
    }
}

#[must_use]
fn emit_types_module(model: &RobloxApiModel) -> String {
    let mut sections = vec![TYPES_PRELUDE_SOURCE.trim_end().to_owned()];

    for data_type in &model.data_types {
        sections.push(format!(
            "/// Roblox `{}` data type.\npub type {}",
            data_type.raw_name, data_type.gleam_type_name
        ));
    }

    for opaque_class in &model.opaque_class_types {
        sections.push(format!(
            "/// Roblox `{}` object.\npub type {}",
            opaque_class.raw_name, opaque_class.gleam_type_name
        ));
    }

    for class_model in model.instance_classes.values() {
        if class_model.raw_name == "Instance" {
            continue;
        }
        match class_model.leaf_kind {
            ClassLeafKind::NonLeaf => {
                sections.push(format!(
                    "/// Phantom type tag for `{}` and its subclasses.\npub type {}(sub)",
                    class_model.raw_name, class_model.gleam_type_name
                ));
            }
            ClassLeafKind::Leaf => {
                sections.push(format!(
                    "/// Phantom type tag for `{}`.\npub type {}",
                    class_model.raw_name, class_model.gleam_type_name
                ));
            }
        }
    }

    format!("{}\n", sections.join("\n\n"))
}

#[must_use]
fn emit_enum_module(enum_model: &EnumModel) -> String {
    let mut sections = vec![format!(
        "/// Roblox `Enum.{}` value.\npub type {}",
        enum_model.raw_name, enum_model.gleam_type_name
    )];

    for item in &enum_model.items {
        sections.push(format!(
            "/// `Enum.{raw_enum}.{raw_item}`.\n@external(javascript, \"{SPEC_ENUM_PREFIX}{raw_enum}:{raw_item}\", \"item\")\npub fn {fn_name}() -> {gleam_type}",
            raw_enum = enum_model.raw_name,
            raw_item = item.raw_name,
            fn_name = item.function_name,
            gleam_type = enum_model.gleam_type_name,
        ));
    }

    format!("{}\n", sections.join("\n\n"))
}

#[must_use]
fn emit_class_module(model: &RobloxApiModel, class: EmittedClassView<'_>) -> String {
    let mut writer = ClassModuleWriter {
        model,
        class,
        imports: ModuleImports::new(),
        claimed_names: BTreeSet::new(),
        sections: Vec::new(),
    };

    emit_class_constructors(&mut writer);
    emit_class_special_functions(&mut writer);

    for member in class.members {
        emit_member_functions(&mut writer, member);
    }

    let header = writer.imports.render_header();
    let body = writer.sections.join("\n\n");
    format!("{header}\n\n{body}\n")
}

fn emit_class_constructors(writer: &mut ClassModuleWriter<'_>) {
    writer.claimed_names.insert("class".to_owned());
    writer.imports.require_type("ClassToken");
    let token_target = render_class_type(
        writer.class.class_model,
        ClassTypePosition::Unknown,
        &mut writer.imports,
    );
    writer.sections.push(format!(
        "/// Class token for narrowing values to `{raw}`.\npub fn class() -> ClassToken({token_target}) {{\n  types.class_token(\"{raw}\")\n}}",
        raw = writer.class.class_model.raw_name,
    ));

    match writer.class.creation_kind {
        ClassCreationKind::Creatable => {
            writer.claimed_names.insert("new".to_owned());
            let exact_type = render_class_type(
                writer.class.class_model,
                ClassTypePosition::Exact,
                &mut writer.imports,
            );
            writer.sections.push(format!(
                "/// Creates a new `{raw}` instance.\n@external(javascript, \"{SPEC_NEW}\", \"{raw}\")\npub fn new() -> {exact_type}",
                raw = writer.class.class_model.raw_name,
            ));
        }
        ClassCreationKind::NotCreatable => {}
    }

    match writer.class.service_kind {
        ClassServiceKind::Service => {
            writer.claimed_names.insert("service".to_owned());
            let exact_type = render_class_type(
                writer.class.class_model,
                ClassTypePosition::Exact,
                &mut writer.imports,
            );
            writer.sections.push(format!(
                "/// Returns the `{raw}` singleton service.\n@external(javascript, \"{SPEC_SERVICE}\", \"{raw}\")\npub fn service() -> {exact_type}",
                raw = writer.class.class_model.raw_name,
            ));
        }
        ClassServiceKind::NonService => {}
    }
}

fn emit_class_special_functions(writer: &mut ClassModuleWriter<'_>) {
    match writer.class.class_model.raw_name.as_str() {
        "DataModel" => {
            writer.claimed_names.insert("game".to_owned());
            let exact_type = render_class_type(
                writer.class.class_model,
                ClassTypePosition::Exact,
                &mut writer.imports,
            );
            writer
                .sections
                .push(DATA_MODEL_EXTRAS_SOURCE.replace("{EXACT_TYPE}", &exact_type));
        }
        "Workspace" => {
            writer.claimed_names.insert("current".to_owned());
            let exact_type = render_class_type(
                writer.class.class_model,
                ClassTypePosition::Exact,
                &mut writer.imports,
            );
            writer
                .sections
                .push(WORKSPACE_EXTRAS_SOURCE.replace("{EXACT_TYPE}", &exact_type));
        }
        "Instance" => {
            for name in [
                "narrow",
                "find_first_child_as",
                "wait_for_child_as",
                "find_first_child_which_is_a",
                "find_first_ancestor_which_is_a",
                "on_name_changed",
                "clone",
            ] {
                writer.claimed_names.insert(name.to_owned());
            }
            writer.imports.require_option();
            writer.imports.require_type("Instance");
            writer.imports.require_type("ClassToken");
            writer.imports.require_type("Yield");
            writer.imports.require_type("Connection");
            writer.sections.push(INSTANCE_EXTRAS_SOURCE.to_owned());
        }
        _ => {}
    }
}

fn emit_member_functions(writer: &mut ClassModuleWriter<'_>, member: &ResolvedMember) {
    match member {
        ResolvedMember::Property {
            raw_name,
            access,
            slot,
        } => emit_property_functions(writer, raw_name, *access, slot),
        ResolvedMember::Method {
            raw_name,
            parameters,
            return_shape,
            yield_kind,
        } => emit_method_function(writer, raw_name, parameters, return_shape, *yield_kind),
        ResolvedMember::Event {
            raw_name,
            parameters,
        } => emit_event_functions(writer, raw_name, parameters),
        ResolvedMember::Callback {
            raw_name,
            parameters,
            return_shape,
        } => emit_callback_function(writer, raw_name, parameters, return_shape),
    }
}

fn emit_property_functions(
    writer: &mut ClassModuleWriter<'_>,
    raw_name: &str,
    access: PropertyAccess,
    slot: &TypedSlot,
) {
    match access {
        PropertyAccess::ReadOnly | PropertyAccess::ReadWrite => {
            let getter_base = sanitize_gleam_identifier(raw_name, IdentifierKind::MEMBER);
            let getter_name = claim_unique_identifier(&mut writer.claimed_names, &getter_base);
            let self_type = render_class_type(
                writer.class.class_model,
                ClassTypePosition::Polymorphic("sub"),
                &mut writer.imports,
            );
            let (directive, return_type) =
                render_getter_spec(writer.model, slot, &mut writer.imports);
            writer.sections.push(format!(
                "/// Reads the `{raw_name}` property of `{class_name}`.\n@external(javascript, \"{directive}\", \"{raw_name}\")\npub fn {getter_name}(self: {self_type}) -> {return_type}",
                class_name = writer.class.class_model.raw_name,
            ));
        }
        PropertyAccess::WriteOnly | PropertyAccess::Inaccessible => {}
    }

    match access {
        PropertyAccess::WriteOnly | PropertyAccess::ReadWrite => {
            let setter_base = prefixed_member_identifier(MemberPrefix::SET, raw_name);
            let setter_name = claim_unique_identifier(&mut writer.claimed_names, &setter_base);
            let self_type = render_class_type(
                writer.class.class_model,
                ClassTypePosition::Polymorphic("sub"),
                &mut writer.imports,
            );
            let mut next_type_var = 1_usize;
            let (directive, value_type) =
                render_setter_spec(writer.model, slot, &mut next_type_var, &mut writer.imports);
            writer.sections.push(format!(
                "/// Sets the `{raw_name}` property of `{class_name}`.\n@external(javascript, \"{directive}\", \"{raw_name}\")\npub fn {setter_name}(self: {self_type}, value value: {value_type}) -> Nil",
                class_name = writer.class.class_model.raw_name,
            ));
        }
        PropertyAccess::ReadOnly | PropertyAccess::Inaccessible => {}
    }
}

fn emit_method_function(
    writer: &mut ClassModuleWriter<'_>,
    raw_name: &str,
    parameters: &[ResolvedParameter],
    return_shape: &ResolvedReturn,
    yield_kind: YieldKind,
) {
    let method_base = sanitize_gleam_identifier(raw_name, IdentifierKind::MEMBER);
    let method_name = claim_unique_identifier(&mut writer.claimed_names, &method_base);
    let self_type = render_class_type(
        writer.class.class_model,
        ClassTypePosition::Polymorphic("sub"),
        &mut writer.imports,
    );

    let mut used_params = BTreeSet::new();
    used_params.insert("self".to_owned());
    match yield_kind {
        YieldKind::Yielding => {
            used_params.insert("yield".to_owned());
        }
        YieldKind::Synchronous => {}
    }

    let mut param_parts = vec![format!("self: {self_type}")];
    let mut next_type_var = 1_usize;
    for parameter in parameters {
        let param_base = sanitize_gleam_identifier(&parameter.raw_name, IdentifierKind::PARAMETER);
        let param_name = claim_unique_identifier(&mut used_params, &param_base);
        let param_type = render_param_slot_type(
            writer.model,
            &parameter.slot,
            &mut next_type_var,
            &mut writer.imports,
        );
        param_parts.push(format!("{param_name} {param_name}: {param_type}"));
    }

    match yield_kind {
        YieldKind::Yielding => {
            writer.imports.require_type("Yield");
            param_parts.push("yield yield: Yield".to_owned());
        }
        YieldKind::Synchronous => {}
    }

    let (directive, return_type) =
        render_method_return_spec(writer.model, return_shape, yield_kind, &mut writer.imports);
    let rendered_params = param_parts.join(", ");
    writer.sections.push(format!(
        "/// Calls `{class_name}:{raw_name}`.\n@external(javascript, \"{directive}\", \"{raw_name}\")\npub fn {method_name}({rendered_params}) -> {return_type}",
        class_name = writer.class.class_model.raw_name,
    ));
}

fn emit_event_functions(
    writer: &mut ClassModuleWriter<'_>,
    raw_name: &str,
    parameters: &[ResolvedParameter],
) {
    let self_type = render_class_type(
        writer.class.class_model,
        ClassTypePosition::Polymorphic("sub"),
        &mut writer.imports,
    );
    let payload_types: Vec<String> = parameters
        .iter()
        .map(|parameter| render_event_slot_type(writer.model, &parameter.slot, &mut writer.imports))
        .collect();
    let callback_params = payload_types.join(", ");

    let on_base = prefixed_member_identifier(MemberPrefix::ON, raw_name);
    let on_name = claim_unique_identifier(&mut writer.claimed_names, &on_base);
    writer.imports.require_type("Connection");
    writer.sections.push(format!(
        "/// Connects to the `{class_name}.{raw_name}` event.\n@external(javascript, \"{SPEC_EVENT_CONNECT}\", \"{raw_name}\")\npub fn {on_name}(self: {self_type}, notify: fn({callback_params}) -> Nil) -> Connection",
        class_name = writer.class.class_model.raw_name,
    ));

    let once_base = prefixed_member_identifier(MemberPrefix::ONCE, raw_name);
    let once_name = claim_unique_identifier(&mut writer.claimed_names, &once_base);
    writer.sections.push(format!(
        "/// Connects once to the `{class_name}.{raw_name}` event.\n@external(javascript, \"{SPEC_EVENT_ONCE}\", \"{raw_name}\")\npub fn {once_name}(self: {self_type}, notify: fn({callback_params}) -> Nil) -> Connection",
        class_name = writer.class.class_model.raw_name,
    ));

    let wait_base = prefixed_member_identifier(MemberPrefix::WAIT, raw_name);
    let wait_name = claim_unique_identifier(&mut writer.claimed_names, &wait_base);
    writer.imports.require_type("Yield");
    let (wait_directive, wait_return) = match payload_types.as_slice() {
        [] => (SPEC_EVENT_WAIT, "Nil".to_owned()),
        [single] => (SPEC_EVENT_WAIT, single.clone()),
        multiple => (SPEC_EVENT_WAIT_TUPLE, format!("#({})", multiple.join(", "))),
    };
    writer.sections.push(format!(
        "/// Yields until `{class_name}.{raw_name}` fires.\n@external(javascript, \"{wait_directive}\", \"{raw_name}\")\npub fn {wait_name}(self: {self_type}, yield: Yield) -> {wait_return}",
        class_name = writer.class.class_model.raw_name,
    ));
}

fn emit_callback_function(
    writer: &mut ClassModuleWriter<'_>,
    raw_name: &str,
    parameters: &[ResolvedParameter],
    return_shape: &ResolvedReturn,
) {
    let setter_base = prefixed_member_identifier(MemberPrefix::SET, raw_name);
    let setter_name = claim_unique_identifier(&mut writer.claimed_names, &setter_base);
    let self_type = render_class_type(
        writer.class.class_model,
        ClassTypePosition::Polymorphic("sub"),
        &mut writer.imports,
    );
    let arg_types = parameters
        .iter()
        .map(|parameter| render_event_slot_type(writer.model, &parameter.slot, &mut writer.imports))
        .collect::<Vec<_>>()
        .join(", ");
    let mut next_type_var = 1_usize;
    let callback_return = render_callback_return_type(
        writer.model,
        return_shape,
        &mut next_type_var,
        &mut writer.imports,
    );

    writer.sections.push(format!(
        "/// Assigns the `{class_name}.{raw_name}` callback.\n@external(javascript, \"{SPEC_CALLBACK_SET}\", \"{raw_name}\")\npub fn {setter_name}(self: {self_type}, callback: fn({arg_types}) -> {callback_return}) -> Nil",
        class_name = writer.class.class_model.raw_name,
    ));
}
