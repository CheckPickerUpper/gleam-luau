/// Basename of the generated `roblox/types.gleam` module.
pub(super) const TYPES_MODULE_NAME: &str = "types";

/// Target subdirectory under `roblox/` for a static foundation module.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum FoundationGroup {
    /// Core runtime modules emitted directly under `roblox/<module>.gleam`.
    Root,
    /// Roblox value-type modules emitted under `roblox/data_types/<module>.gleam`.
    DataTypes,
}

impl FoundationGroup {
    /// Returns the relative `.gleam` path under `<out>` for `module_name`.
    #[must_use]
    pub(super) fn relative_path(self, module_name: &str) -> String {
        match self {
            Self::Root => format!("roblox/{module_name}.gleam"),
            Self::DataTypes => format!("roblox/data_types/{module_name}.gleam"),
        }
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
        source: TASK_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "connection",
        source: CONNECTION_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "signal",
        source: SIGNAL_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::Root,
        module_name: "store",
        source: STORE_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "vector3",
        source: VECTOR3_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "cframe",
        source: CFRAME_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "color3",
        source: COLOR3_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "vector2",
        source: VECTOR2_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "udim",
        source: UDIM_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "udim2",
        source: UDIM2_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "brick_color",
        source: BRICK_COLOR_MODULE_SOURCE,
    },
    FoundationModule {
        group: FoundationGroup::DataTypes,
        module_name: "tween_info",
        source: TWEEN_INFO_MODULE_SOURCE,
    },
];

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

const TASK_MODULE_SOURCE: &str = "\
import roblox/types.{type Thread, type Yield}

/// Yields the current coroutine for `seconds` and returns elapsed seconds.
@external(javascript, \"roblox:yield_call:task\", \"wait\")
pub fn wait(yield: Yield, seconds seconds: Float) -> Float

/// Yields the current coroutine for one frame and returns elapsed seconds.
@external(javascript, \"roblox:yield_call:task\", \"wait\")
pub fn wait_frame(yield: Yield) -> Float

/// Starts a coroutine immediately and returns its thread handle.
@external(javascript, \"roblox:task_spawn\", \"spawn\")
pub fn spawn(run: fn(Yield) -> Nil) -> Thread

/// Schedules a coroutine for the next resumption cycle and returns its thread handle.
@external(javascript, \"roblox:task_spawn\", \"defer\")
pub fn defer(run: fn(Yield) -> Nil) -> Thread

/// Schedules a coroutine to run after `seconds` and returns its thread handle.
@external(javascript, \"roblox:task_delay\", \"delay\")
pub fn delay(seconds: Float, run: fn(Yield) -> Nil) -> Thread

/// Cancels a scheduled or suspended thread.
@external(javascript, \"roblox:call:task\", \"cancel\")
pub fn cancel(thread: Thread) -> Nil

/// Resumes serial execution on the main Luau thread.
@external(javascript, \"roblox:call:task\", \"synchronize\")
pub fn synchronize() -> Nil

/// Switches execution to parallel Luau mode inside an `Actor`.
@external(javascript, \"roblox:call:task\", \"desynchronize\")
pub fn desynchronize() -> Nil
";

const CONNECTION_MODULE_SOURCE: &str = "\
import roblox/types.{type Connection}

/// Disconnects an active `RBXScriptConnection`.
@external(javascript, \"roblox:method\", \"Disconnect\")
pub fn disconnect(connection: Connection) -> Nil

/// Returns whether the connection is still active.
@external(javascript, \"roblox:get\", \"Connected\")
pub fn is_connected(connection: Connection) -> Bool
";

const SIGNAL_MODULE_SOURCE: &str = "\
import roblox/types.{type Connection, type Signal, type Yield}

/// Connects a listener to a Roblox signal.
@external(javascript, \"roblox:signal_connect\", \"Connect\")
pub fn connect(
  signal: Signal(payload),
  notify: fn(payload) -> Nil,
) -> Connection

/// Connects a single-shot listener to a Roblox signal.
@external(javascript, \"roblox:signal_once\", \"Once\")
pub fn once(signal: Signal(payload), notify: fn(payload) -> Nil) -> Connection

/// Yields until the Roblox signal fires and returns its payload.
@external(javascript, \"roblox:signal_wait\", \"Wait\")
pub fn wait(signal: Signal(payload), yield: Yield) -> payload
";

const STORE_MODULE_SOURCE: &str = "\
import roblox/types.{type Connection}

type Cell(state)

@external(javascript, \"roblox:cell_new\", \"new\")
fn cell_new(initial: state) -> Cell(state)

@external(javascript, \"roblox:cell_get\", \"get\")
fn cell_get(cell: Cell(state)) -> state

@external(javascript, \"roblox:cell_set\", \"set\")
fn cell_set(cell: Cell(state), value: state) -> Nil

/// Mutable single-owner state container for wiring pure Gleam reducers to Roblox events.
pub opaque type Store(state) {
  Store(cell: Cell(state))
}

/// Creates a store initialized with `initial`.
pub fn new(initial: state) -> Store(state) {
  let cell = cell_new(initial)
  Store(cell:)
}

/// Reads the current state snapshot from the store.
pub fn get(store: Store(state)) -> state {
  cell_get(store.cell)
}

/// Applies `transition` to the current state, commits it synchronously, and returns it.
pub fn update(
  store: Store(state),
  with transition: fn(state) -> state,
) -> state {
  let current = cell_get(store.cell)
  let next = transition(current)
  cell_set(store.cell, next)
  next
}

/// Applies `step`, commits the next state before returning the produced effect.
pub fn transition(
  store: Store(state),
  with step: fn(state) -> #(state, effect),
) -> effect {
  let current = cell_get(store.cell)
  let #(next, effect) = step(current)
  cell_set(store.cell, next)
  effect
}

/// Subscribes a pure Gleam reducer to a single-argument Roblox event.
pub fn connect(
  store: Store(state),
  to subscribe: fn(fn(event) -> Nil) -> Connection,
  with reducer: fn(state, event) -> state,
) -> Connection {
  subscribe(fn(event) {
    let current = cell_get(store.cell)
    let next = reducer(current, event)
    cell_set(store.cell, next)
  })
}

/// Subscribes a reducer that commits the next state before running its effect.
pub fn connect_with_effect(
  store: Store(state),
  to subscribe: fn(fn(event) -> Nil) -> Connection,
  with reducer: fn(state, event) -> #(state, effect),
  then perform: fn(effect) -> Nil,
) -> Connection {
  subscribe(fn(event) {
    let current = cell_get(store.cell)
    let #(next, effect) = reducer(current, event)
    cell_set(store.cell, next)
    perform(effect)
  })
}
";

const VECTOR3_MODULE_SOURCE: &str = "\
import roblox/types.{type Vector3}

/// Constructs a `Vector3` from `x`, `y`, and `z` components.
@external(javascript, \"roblox:call:Vector3\", \"new\")
pub fn new(x x: Float, y y: Float, z z: Float) -> Vector3

/// Returns the zero `Vector3`.
@external(javascript, \"roblox:call:Vector3\", \"new\")
pub fn zero() -> Vector3

/// Returns the `Vector3` with all components set to `1.0`.
pub fn one() -> Vector3 {
  new(x: 1.0, y: 1.0, z: 1.0)
}

/// Returns the positive X-axis unit `Vector3` `(1.0, 0.0, 0.0)`.
pub fn x_axis() -> Vector3 {
  new(x: 1.0, y: 0.0, z: 0.0)
}

/// Returns the positive Y-axis unit `Vector3` `(0.0, 1.0, 0.0)`.
pub fn y_axis() -> Vector3 {
  new(x: 0.0, y: 1.0, z: 0.0)
}

/// Returns the positive Z-axis unit `Vector3` `(0.0, 0.0, 1.0)`.
pub fn z_axis() -> Vector3 {
  new(x: 0.0, y: 0.0, z: 1.0)
}

/// Returns the `X` component of a `Vector3`.
@external(javascript, \"roblox:get\", \"X\")
pub fn x(vector: Vector3) -> Float

/// Returns the `Y` component of a `Vector3`.
@external(javascript, \"roblox:get\", \"Y\")
pub fn y(vector: Vector3) -> Float

/// Returns the `Z` component of a `Vector3`.
@external(javascript, \"roblox:get\", \"Z\")
pub fn z(vector: Vector3) -> Float

/// Returns the Euclidean length of a `Vector3`.
@external(javascript, \"roblox:get\", \"Magnitude\")
pub fn magnitude(vector: Vector3) -> Float

/// Returns the unit-length direction vector of a `Vector3`.
@external(javascript, \"roblox:get\", \"Unit\")
pub fn unit(vector: Vector3) -> Vector3

/// Adds two `Vector3` values component-wise.
@external(javascript, \"roblox:op\", \"add\")
pub fn add(left left: Vector3, right right: Vector3) -> Vector3

/// Subtracts `right` from `left` component-wise.
@external(javascript, \"roblox:op\", \"sub\")
pub fn sub(left left: Vector3, right right: Vector3) -> Vector3

/// Multiplies two `Vector3` values component-wise.
@external(javascript, \"roblox:op\", \"mul\")
pub fn mul(left left: Vector3, right right: Vector3) -> Vector3

/// Scales a `Vector3` by `scalar`.
@external(javascript, \"roblox:op\", \"mul\")
pub fn scale(vector: Vector3, by scalar: Float) -> Vector3

/// Divides `left` by `right` component-wise.
@external(javascript, \"roblox:op\", \"div\")
pub fn div(left left: Vector3, right right: Vector3) -> Vector3

/// Divides each component of a `Vector3` by `scalar`.
@external(javascript, \"roblox:op\", \"div\")
pub fn div_scalar(vector: Vector3, by scalar: Float) -> Vector3

/// Negates each component of a `Vector3`.
@external(javascript, \"roblox:op\", \"neg\")
pub fn negate(vector: Vector3) -> Vector3

/// Computes the dot product of two `Vector3` values.
@external(javascript, \"roblox:method\", \"Dot\")
pub fn dot(left left: Vector3, right right: Vector3) -> Float

/// Computes the cross product of two `Vector3` values.
@external(javascript, \"roblox:method\", \"Cross\")
pub fn cross(left left: Vector3, right right: Vector3) -> Vector3

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, \"roblox:method\", \"Lerp\")
pub fn lerp(from a: Vector3, to b: Vector3, alpha alpha: Float) -> Vector3

/// Returns a `Vector3` with the absolute value of each component.
@external(javascript, \"roblox:method\", \"Abs\")
pub fn abs(vector: Vector3) -> Vector3

/// Rounds each component of a `Vector3` upward to the nearest integer.
@external(javascript, \"roblox:method\", \"Ceil\")
pub fn ceil(vector: Vector3) -> Vector3

/// Rounds each component of a `Vector3` downward to the nearest integer.
@external(javascript, \"roblox:method\", \"Floor\")
pub fn floor(vector: Vector3) -> Vector3

/// Returns a `Vector3` with each component replaced by its sign (`-1.0`, `0.0`, or `1.0`).
@external(javascript, \"roblox:method\", \"Sign\")
pub fn sign(vector: Vector3) -> Vector3

/// Returns the component-wise minimum of two `Vector3` values.
@external(javascript, \"roblox:method\", \"Min\")
pub fn min(left left: Vector3, right right: Vector3) -> Vector3

/// Returns the component-wise maximum of two `Vector3` values.
@external(javascript, \"roblox:method\", \"Max\")
pub fn max(left left: Vector3, right right: Vector3) -> Vector3

/// Returns whether two `Vector3` values are equal within `epsilon`.
@external(javascript, \"roblox:method\", \"FuzzyEq\")
pub fn fuzzy_eq(
  left left: Vector3,
  right right: Vector3,
  epsilon epsilon: Float,
) -> Bool

/// Returns the angle in radians between two `Vector3` directions.
@external(javascript, \"roblox:method\", \"Angle\")
pub fn angle(from left: Vector3, to right: Vector3) -> Float
";

const CFRAME_MODULE_SOURCE: &str = "\
import roblox/types.{type CFrame, type Vector3}

/// Constructs a `CFrame` at `(x, y, z)` with identity rotation.
@external(javascript, \"roblox:call:CFrame\", \"new\")
pub fn new(x x: Float, y y: Float, z z: Float) -> CFrame

/// Returns the identity `CFrame` at the origin with zero rotation.
@external(javascript, \"roblox:call:CFrame\", \"new\")
pub fn identity() -> CFrame

/// Constructs a `CFrame` positioned at `position`.
@external(javascript, \"roblox:call:CFrame\", \"new\")
pub fn at(position: Vector3) -> CFrame

/// Constructs a `CFrame` at `at` oriented toward `target`.
@external(javascript, \"roblox:call:CFrame\", \"lookAt\")
pub fn look_at(at at: Vector3, look_at target: Vector3) -> CFrame

/// Constructs a rotation-only `CFrame` from Euler angles in radians.
@external(javascript, \"roblox:call:CFrame\", \"Angles\")
pub fn angles(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` from XYZ Euler angles in radians.
@external(javascript, \"roblox:call:CFrame\", \"fromEulerAnglesXYZ\")
pub fn from_euler_angles_xyz(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` from YXZ Euler angles in radians.
@external(javascript, \"roblox:call:CFrame\", \"fromEulerAnglesYXZ\")
pub fn from_euler_angles_yxz(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` from orientation angles in radians (YXZ order).
@external(javascript, \"roblox:call:CFrame\", \"fromOrientation\")
pub fn from_orientation(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` rotated by `angle` radians around `axis`.
@external(javascript, \"roblox:call:CFrame\", \"fromAxisAngle\")
pub fn from_axis_angle(axis: Vector3, angle: Float) -> CFrame

/// Composes two `CFrame` transformations.
@external(javascript, \"roblox:op\", \"mul\")
pub fn mul(left left: CFrame, right right: CFrame) -> CFrame

/// Transforms `point` from local space into `cframe` space.
@external(javascript, \"roblox:op\", \"mul\")
pub fn transform_point(cframe: CFrame, point: Vector3) -> Vector3

/// Translates `cframe` in world space by `offset`.
@external(javascript, \"roblox:op\", \"add\")
pub fn add(cframe: CFrame, offset: Vector3) -> CFrame

/// Translates `cframe` in world space by the negation of `offset`.
@external(javascript, \"roblox:op\", \"sub\")
pub fn sub(cframe: CFrame, offset: Vector3) -> CFrame

/// Returns the translation `Position` component of a `CFrame`.
@external(javascript, \"roblox:get\", \"Position\")
pub fn position(cframe: CFrame) -> Vector3

/// Returns the `X` translation coordinate of a `CFrame`.
@external(javascript, \"roblox:get\", \"X\")
pub fn x(cframe: CFrame) -> Float

/// Returns the `Y` translation coordinate of a `CFrame`.
@external(javascript, \"roblox:get\", \"Y\")
pub fn y(cframe: CFrame) -> Float

/// Returns the `Z` translation coordinate of a `CFrame`.
@external(javascript, \"roblox:get\", \"Z\")
pub fn z(cframe: CFrame) -> Float

/// Returns the forward-facing unit direction of a `CFrame`.
@external(javascript, \"roblox:get\", \"LookVector\")
pub fn look_vector(cframe: CFrame) -> Vector3

/// Returns the right-facing unit direction of a `CFrame`.
@external(javascript, \"roblox:get\", \"RightVector\")
pub fn right_vector(cframe: CFrame) -> Vector3

/// Returns the upward-facing unit direction of a `CFrame`.
@external(javascript, \"roblox:get\", \"UpVector\")
pub fn up_vector(cframe: CFrame) -> Vector3

/// Returns a copy of `cframe` with its position zeroed and rotation preserved.
@external(javascript, \"roblox:get\", \"Rotation\")
pub fn rotation(cframe: CFrame) -> CFrame

/// Returns the inverse of a `CFrame`.
@external(javascript, \"roblox:method\", \"Inverse\")
pub fn inverse(cframe: CFrame) -> CFrame

/// Interpolates from `a` toward `b` by `alpha`.
@external(javascript, \"roblox:method\", \"Lerp\")
pub fn lerp(from a: CFrame, to b: CFrame, alpha alpha: Float) -> CFrame

/// Transforms `other` from the local space of `cframe` into world space.
@external(javascript, \"roblox:method\", \"ToWorldSpace\")
pub fn to_world_space(cframe cframe: CFrame, relative other: CFrame) -> CFrame

/// Transforms `other` from world space into the local space of `cframe`.
@external(javascript, \"roblox:method\", \"ToObjectSpace\")
pub fn to_object_space(cframe cframe: CFrame, world other: CFrame) -> CFrame

/// Transforms a local `point` into world space using `cframe`.
@external(javascript, \"roblox:method\", \"PointToWorldSpace\")
pub fn point_to_world_space(cframe: CFrame, point: Vector3) -> Vector3

/// Transforms a world `point` into the local space of `cframe`.
@external(javascript, \"roblox:method\", \"PointToObjectSpace\")
pub fn point_to_object_space(cframe: CFrame, point: Vector3) -> Vector3

/// Rotates a local direction `vector` into world space using `cframe`.
@external(javascript, \"roblox:method\", \"VectorToWorldSpace\")
pub fn vector_to_world_space(cframe: CFrame, vector: Vector3) -> Vector3

/// Rotates a world direction `vector` into the local space of `cframe`.
@external(javascript, \"roblox:method\", \"VectorToObjectSpace\")
pub fn vector_to_object_space(cframe: CFrame, vector: Vector3) -> Vector3

/// Returns the XYZ Euler angles of `cframe` in radians.
@external(javascript, \"roblox:method_tuple\", \"ToEulerAnglesXYZ\")
pub fn to_euler_angles_xyz(cframe: CFrame) -> #(Float, Float, Float)

/// Returns the YXZ Euler angles of `cframe` in radians.
@external(javascript, \"roblox:method_tuple\", \"ToEulerAnglesYXZ\")
pub fn to_euler_angles_yxz(cframe: CFrame) -> #(Float, Float, Float)

/// Returns the orientation angles of `cframe` in radians (YXZ order).
@external(javascript, \"roblox:method_tuple\", \"ToOrientation\")
pub fn to_orientation(cframe: CFrame) -> #(Float, Float, Float)
";

const COLOR3_MODULE_SOURCE: &str = "\
import roblox/types.{type Color3}

/// Constructs a `Color3` from normalized `[0.0, 1.0]` channel values.
@external(javascript, \"roblox:call:Color3\", \"new\")
pub fn new(red red: Float, green green: Float, blue blue: Float) -> Color3

/// Constructs a `Color3` from `0..255` RGB integer channels.
@external(javascript, \"roblox:call:Color3\", \"fromRGB\")
pub fn from_rgb(red red: Int, green green: Int, blue blue: Int) -> Color3

/// Constructs a `Color3` from normalized HSV components.
@external(javascript, \"roblox:call:Color3\", \"fromHSV\")
pub fn from_hsv(
  hue hue: Float,
  saturation saturation: Float,
  value value: Float,
) -> Color3

/// Constructs a `Color3` from a hexadecimal string such as `\"#ff6d2b\"`.
@external(javascript, \"roblox:call:Color3\", \"fromHex\")
pub fn from_hex(hex: String) -> Color3

/// Returns the red channel of a `Color3`.
@external(javascript, \"roblox:get\", \"R\")
pub fn r(color: Color3) -> Float

/// Returns the green channel of a `Color3`.
@external(javascript, \"roblox:get\", \"G\")
pub fn g(color: Color3) -> Float

/// Returns the blue channel of a `Color3`.
@external(javascript, \"roblox:get\", \"B\")
pub fn b(color: Color3) -> Float

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, \"roblox:method\", \"Lerp\")
pub fn lerp(from a: Color3, to b: Color3, alpha alpha: Float) -> Color3

/// Returns the normalized `#(hue, saturation, value)` components of a `Color3`.
@external(javascript, \"roblox:method_tuple\", \"ToHSV\")
pub fn to_hsv(color: Color3) -> #(Float, Float, Float)

/// Returns the six-digit hexadecimal RGB string of a `Color3`.
@external(javascript, \"roblox:method\", \"ToHex\")
pub fn to_hex(color: Color3) -> String
";

const VECTOR2_MODULE_SOURCE: &str = "\
import roblox/types.{type Vector2}

/// Constructs a `Vector2` from `x` and `y` components.
@external(javascript, \"roblox:call:Vector2\", \"new\")
pub fn new(x x: Float, y y: Float) -> Vector2

/// Returns the zero `Vector2`.
@external(javascript, \"roblox:call:Vector2\", \"new\")
pub fn zero() -> Vector2

/// Returns the `Vector2` with both components set to `1.0`.
pub fn one() -> Vector2 {
  new(x: 1.0, y: 1.0)
}

/// Returns the `X` component of a `Vector2`.
@external(javascript, \"roblox:get\", \"X\")
pub fn x(vector: Vector2) -> Float

/// Returns the `Y` component of a `Vector2`.
@external(javascript, \"roblox:get\", \"Y\")
pub fn y(vector: Vector2) -> Float

/// Returns the Euclidean length of a `Vector2`.
@external(javascript, \"roblox:get\", \"Magnitude\")
pub fn magnitude(vector: Vector2) -> Float

/// Returns the unit-length direction vector of a `Vector2`.
@external(javascript, \"roblox:get\", \"Unit\")
pub fn unit(vector: Vector2) -> Vector2

/// Adds two `Vector2` values component-wise.
@external(javascript, \"roblox:op\", \"add\")
pub fn add(left left: Vector2, right right: Vector2) -> Vector2

/// Subtracts `right` from `left` component-wise.
@external(javascript, \"roblox:op\", \"sub\")
pub fn sub(left left: Vector2, right right: Vector2) -> Vector2

/// Multiplies two `Vector2` values component-wise.
@external(javascript, \"roblox:op\", \"mul\")
pub fn mul(left left: Vector2, right right: Vector2) -> Vector2

/// Scales a `Vector2` by `scalar`.
@external(javascript, \"roblox:op\", \"mul\")
pub fn scale(vector: Vector2, by scalar: Float) -> Vector2

/// Divides `left` by `right` component-wise.
@external(javascript, \"roblox:op\", \"div\")
pub fn div(left left: Vector2, right right: Vector2) -> Vector2

/// Divides each component of a `Vector2` by `scalar`.
@external(javascript, \"roblox:op\", \"div\")
pub fn div_scalar(vector: Vector2, by scalar: Float) -> Vector2

/// Negates each component of a `Vector2`.
@external(javascript, \"roblox:op\", \"neg\")
pub fn negate(vector: Vector2) -> Vector2

/// Computes the dot product of two `Vector2` values.
@external(javascript, \"roblox:method\", \"Dot\")
pub fn dot(left left: Vector2, right right: Vector2) -> Float

/// Computes the scalar 2D cross product of two `Vector2` values.
@external(javascript, \"roblox:method\", \"Cross\")
pub fn cross(left left: Vector2, right right: Vector2) -> Float

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, \"roblox:method\", \"Lerp\")
pub fn lerp(from a: Vector2, to b: Vector2, alpha alpha: Float) -> Vector2

/// Returns a `Vector2` with the absolute value of each component.
@external(javascript, \"roblox:method\", \"Abs\")
pub fn abs(vector: Vector2) -> Vector2

/// Returns the component-wise minimum of two `Vector2` values.
@external(javascript, \"roblox:method\", \"Min\")
pub fn min(left left: Vector2, right right: Vector2) -> Vector2

/// Returns the component-wise maximum of two `Vector2` values.
@external(javascript, \"roblox:method\", \"Max\")
pub fn max(left left: Vector2, right right: Vector2) -> Vector2
";

const UDIM_MODULE_SOURCE: &str = "\
import roblox/types.{type UDim}

/// Constructs a `UDim` from `scale` and pixel `offset`.
@external(javascript, \"roblox:call:UDim\", \"new\")
pub fn new(scale scale: Float, offset offset: Int) -> UDim

/// Returns the `Scale` component of a `UDim`.
@external(javascript, \"roblox:get\", \"Scale\")
pub fn scale(udim: UDim) -> Float

/// Returns the `Offset` component of a `UDim`.
@external(javascript, \"roblox:get\", \"Offset\")
pub fn offset(udim: UDim) -> Int

/// Adds two `UDim` values component-wise.
@external(javascript, \"roblox:op\", \"add\")
pub fn add(left left: UDim, right right: UDim) -> UDim

/// Subtracts `right` from `left` component-wise.
@external(javascript, \"roblox:op\", \"sub\")
pub fn sub(left left: UDim, right right: UDim) -> UDim
";

const UDIM2_MODULE_SOURCE: &str = "\
import roblox/types.{type UDim, type UDim2}

/// Constructs a `UDim2` from X and Y scale and pixel offset components.
@external(javascript, \"roblox:call:UDim2\", \"new\")
pub fn new(
  x_scale x_scale: Float,
  x_offset x_offset: Int,
  y_scale y_scale: Float,
  y_offset y_offset: Int,
) -> UDim2

/// Constructs a `UDim2` with zero pixel offsets.
@external(javascript, \"roblox:call:UDim2\", \"fromScale\")
pub fn from_scale(x x: Float, y y: Float) -> UDim2

/// Constructs a `UDim2` with zero scale components.
@external(javascript, \"roblox:call:UDim2\", \"fromOffset\")
pub fn from_offset(x x: Int, y y: Int) -> UDim2

/// Adds two `UDim2` values component-wise.
@external(javascript, \"roblox:op\", \"add\")
pub fn add(left left: UDim2, right right: UDim2) -> UDim2

/// Subtracts `right` from `left` component-wise.
@external(javascript, \"roblox:op\", \"sub\")
pub fn sub(left left: UDim2, right right: UDim2) -> UDim2

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, \"roblox:method\", \"Lerp\")
pub fn lerp(from a: UDim2, to b: UDim2, alpha alpha: Float) -> UDim2

/// Returns the horizontal `X` component of a `UDim2`.
@external(javascript, \"roblox:get\", \"X\")
pub fn x(value: UDim2) -> UDim

/// Returns the vertical `Y` component of a `UDim2`.
@external(javascript, \"roblox:get\", \"Y\")
pub fn y(value: UDim2) -> UDim
";

const BRICK_COLOR_MODULE_SOURCE: &str = "\
import roblox/types.{type BrickColor, type Color3}

/// Constructs a `BrickColor` by Roblox color name.
@external(javascript, \"roblox:call:BrickColor\", \"new\")
pub fn new(name: String) -> BrickColor

/// Returns the `Color3` equivalent of a `BrickColor`.
@external(javascript, \"roblox:get\", \"Color\")
pub fn color(brick_color: BrickColor) -> Color3

/// Returns the Roblox name of a `BrickColor`.
@external(javascript, \"roblox:get\", \"Name\")
pub fn name(brick_color: BrickColor) -> String
";

const TWEEN_INFO_MODULE_SOURCE: &str = "\
import roblox/types.{type TweenInfo}

/// Constructs a `TweenInfo` with duration `time` in seconds.
@external(javascript, \"roblox:call:TweenInfo\", \"new\")
pub fn new(time: Float) -> TweenInfo
";
