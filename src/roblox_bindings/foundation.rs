/// Basename of the generated `roblox/types.gleam` module.
pub(super) const TYPES_MODULE_NAME: &str = "types";

/// Gleam module path of the generated `roblox/types.gleam` module.
pub(crate) const TYPES_MODULE_PATH: &str = "roblox/types";

/// Target subdirectory under `roblox/` for a static foundation module.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum FoundationGroup {
    /// Core runtime modules emitted directly under `roblox/<module>.gleam`.
    Root,
    /// Roblox value-type modules emitted under `roblox/data_types/<module>.gleam`.
    DataTypes,
}

/// Returns the relative `.gleam` path under `<out>` for a foundation module.
#[must_use]
pub(super) fn foundation_relative_path(group: FoundationGroup, module_name: &str) -> String {
    match group {
        FoundationGroup::Root => format!("roblox/{module_name}.gleam"),
        FoundationGroup::DataTypes => format!("roblox/data_types/{module_name}.gleam"),
    }
}

/// One static foundation module emitted under `roblox/` or `roblox/data_types/`.
pub(super) struct FoundationModule {
    /// Subdirectory group under `roblox/`.
    pub(super) group: FoundationGroup,
    /// Module basename within its group, such as `task` or `vector3`.
    pub(super) module_name: &'static str,
    /// Complete Gleam source text for the module.
    pub(super) source: &'static str,
}

/// All static foundation modules emitted under `roblox/` and `roblox/data_types/`.
pub(super) const FOUNDATION_MODULES: &[FoundationModule] = &[
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "task",
        source: include_str!("../../packages/gleam_roblox/src/roblox/task.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "connection",
        source: include_str!("../../packages/gleam_roblox/src/roblox/connection.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "signal",
        source: include_str!("../../packages/gleam_roblox/src/roblox/signal.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "store",
        source: include_str!("../../packages/gleam_roblox/src/roblox/store.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "pcall",
        source: include_str!("../../packages/gleam_roblox/src/roblox/pcall.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "variant",
        source: include_str!("../../packages/gleam_roblox/src/roblox/variant.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "array",
        source: include_str!("../../packages/gleam_roblox/src/roblox/array.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "vector3",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/vector3.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "cframe",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/cframe.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "color3",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/color3.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "vector2",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/vector2.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "udim",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/udim.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "udim2",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/udim2.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "brick_color",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/brick_color.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "tween_info",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/tween_info.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "raycast_params",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/raycast_params.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "overlap_params",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/overlap_params.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "raycast_result",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/raycast_result.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "date_time",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/date_time.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "random",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/random.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "number_range",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/number_range.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "number_sequence",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/number_sequence.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "color_sequence",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/color_sequence.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "physical_properties",
        source: include_str!(
            "../../packages/gleam_roblox/src/roblox/data_types/physical_properties.gleam"
        ),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "rect",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/rect.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "ray",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/ray.gleam"),
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "region3",
        source: include_str!("../../packages/gleam_roblox/src/roblox/data_types/region3.gleam"),
    },
];

/// Core Roblox foundation types declared in `roblox/types.gleam`, each written as its Gleam
/// type name.
#[derive(Debug, Clone, Copy, strum::EnumString, strum::IntoStaticStr, strum::EnumIter)]
pub(crate) enum FoundationPreludeType {
    Array,
    ClassToken,
    Connection,
    Exact,
    Instance,
    LuauBuffer,
    LuauFunction,
    Signal,
    Thread,
    Unknown,
    Variant,
    Yield,
}

/// The label of the class name inside `ClassToken`, as `TYPES_PRELUDE_SOURCE` declares it.
/// The narrowing intrinsics and the TypeScript declarations read the field by this label.
pub(crate) const CLASS_TOKEN_NAME_LABEL: &str = "class_name";

/// Core type definitions prepended to `roblox/types.gleam`.
pub(super) const TYPES_PRELUDE_SOURCE: &str = "\
/// Root Roblox `Instance` handle parameterized by its phantom class chain.
pub type Instance(sub)

/// Concrete terminal phantom marker for non-leaf creatable and service classes.
pub type Exact

/// Unknown-subclass phantom marker for dynamically narrowed or returned instances.
pub type Unknown

/// Token representing a Roblox class for runtime `IsA` narrowing.
pub opaque type ClassToken(target) {
  ClassToken(class_name: String)
}

/// Builds a class token for generated Roblox class bindings.
@internal
pub fn class_token(class_name: String) -> ClassToken(target) {
  ClassToken(class_name:)
}

/// Capability token proving the current Luau coroutine may yield.
pub type Yield

/// Live Roblox `RBXScriptConnection` handle.
pub type Connection

/// Typed Roblox `RBXScriptSignal` carrying `payload`.
pub type Signal(payload)

/// Roblox coroutine handle returned by `task` scheduling functions.
pub type Thread

/// Untyped Luau value at dynamic Roblox boundaries.
pub type Variant

/// Native Luau `buffer` value.
pub type LuauBuffer

/// Native Luau function value.
pub type LuauFunction

/// A frozen Luau array of `element`, read and passed to Roblox in place without a copy.
/// Build and read one with `roblox/array`.
pub type Array(element)
";

/// Extra hand-authored helpers appended to `roblox/instances/instance.gleam`.
pub(super) const INSTANCE_EXTRAS_SOURCE: &str = "\
/// Narrows an instance to a target Roblox class when `IsA` succeeds.
@external(javascript, \"roblox:narrow\", \"IsA\")
pub fn narrow(
  instance: Instance(sub),
  to class: ClassToken(target),
) -> Option(target)

/// Finds a direct child by name and narrows it to a target Roblox class.
@external(javascript, \"roblox:find_child_as\", \"FindFirstChild\")
pub fn find_first_child_as(
  parent: Instance(sub),
  named name: String,
  class class: ClassToken(target),
) -> Option(target)

/// Waits for a direct child by name and narrows it to a target Roblox class.
@external(javascript, \"roblox:wait_child_as\", \"WaitForChild\")
pub fn wait_for_child_as(
  parent: Instance(sub),
  named name: String,
  class class: ClassToken(target),
  yield yield: Yield,
) -> Option(target)

/// Finds the first child matching a target Roblox class token.
@external(javascript, \"roblox:find_child_which_is_a\", \"FindFirstChildWhichIsA\")
pub fn find_first_child_which_is_a(
  parent: Instance(sub),
  class class: ClassToken(target),
  recursive recursive: Bool,
) -> Option(target)

/// Finds the first ancestor matching a target Roblox class token.
@external(javascript, \"roblox:find_ancestor_which_is_a\", \"FindFirstAncestorWhichIsA\")
pub fn find_first_ancestor_which_is_a(
  child: Instance(sub),
  class class: ClassToken(target),
) -> Option(target)

/// Subscribes to changes to the instance's `Name` property.
@external(javascript, \"roblox:property_changed_connect\", \"Name\")
pub fn on_name_changed(
  instance: Instance(sub),
  notify: fn(String) -> Nil,
) -> Connection

/// Clones an instance while preserving its static Roblox class type.
/// Returns `None` when `Archivable` is `false`.
@external(javascript, \"roblox:method_option\", \"Clone\")
pub fn clone(instance: Instance(sub)) -> Option(Instance(sub))";

/// Template for the global `game` accessor appended to `roblox/instances/data_model.gleam`.
pub(super) const DATA_MODEL_EXTRAS_SOURCE: &str = "\
/// Returns the global Roblox `game` data model.
@external(javascript, \"roblox:global\", \"game\")
pub fn game() -> {EXACT_TYPE}";

/// Template for the global `workspace` accessor appended to `roblox/services/workspace.gleam`.
pub(super) const WORKSPACE_EXTRAS_SOURCE: &str = "\
/// Returns the global Roblox `workspace`.
@external(javascript, \"roblox:global\", \"workspace\")
pub fn current() -> {EXACT_TYPE}";
