# Roblox foundations for `gleam_roblox` and `gleam-luau`

Three coupled foundations govern how `gleam_roblox` types Roblox APIs and how `gleam-luau` compiles them to Luau: phantom-type inheritance with safe narrowing, direct compiler lowering of Roblox intrinsics, and explicit event and yielding boundaries.

## Phantom-type inheritance and safe narrowing

Every Roblox object is represented by the parameterized opaque type `Instance(sub)`. Subclass relationships are encoded by nesting phantom marker types along the Roblox class hierarchy.

Empty `NotCreatable` intermediaries that no Roblox API references (such as `FormFactorPart`) are collapsed out of the chain so signatures stay short without losing subtyping:

- `Part` is `Instance(PVInstance(BasePart(Part(Exact))))`.
- `SpawnLocation` is `Instance(PVInstance(BasePart(Part(SpawnLocation))))`.
- `MeshPart` is `Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart))))`.

Functions defined on a base class accept a polymorphic tail parameter. Any `BasePart` function takes `Instance(PVInstance(BasePart(a)))`, so it accepts a `Part`, a `SpawnLocation`, a `MeshPart`, or any other `BasePart` subclass without conversion.

Two leaf marker types keep narrowing sound:

- `Exact` marks an instance known to be that concrete leaf class (for example, `Part(Exact)`).
- `Unknown` marks an instance whose more specific subclass is not statically known (for example, `Instance(Unknown)` returned from `parent`, `children`, or `find_first_child`).

Runtime narrowing uses an opaque `ClassToken(target)` witness constructed by each class module (`part.class()`, `base_part.class()`, `model.class()`, and so on). Callers cannot forge a `ClassToken` with an arbitrary string, so the runtime `IsA` check always agrees with the resulting Gleam type. The narrowing primitives are:

- `instance.narrow(value, token)` checks `value:IsA(class_name)` and returns `Option(target)`.
- `instance.find_first_child_as(parent, name, token)` calls `FindFirstChild(name)` and checks `IsA`, returning `Option(target)`.
- `instance.find_first_child_which_is_a(parent, token, recursive)` calls `FindFirstChildWhichIsA(class_name, recursive)` and returns `Option(target)`.
- `instance.find_first_ancestor_which_is_a(child, token)` calls `FindFirstAncestorWhichIsA(class_name)` and returns `Option(target)`.
- `instance.wait_for_child_as(parent, name, token, yield)` calls `WaitForChild(name)` and checks `IsA`, returning `Option(target)`.

Module imports follow a two-layer acyclic DAG:

1. Layer 1 (`roblox/types` and `roblox/enums/*`) defines phantom markers, `Instance(sub)`, `ClassToken(target)`, `Connection`, `Signal(payload)`, core value types, and enum types with zero dependencies on class modules.
2. Layer 2 holds core runtime modules (`roblox/task`, `roblox/connection`, `roblox/signal`, `roblox/store`), value-type modules under `roblox/data_types/*` (`vector3`, `cframe`, `color3`, `vector2`, `udim`, `udim2`, `brick_color`, `tween_info`), service modules under `roblox/services/*` (such as `roblox/services/workspace`, `roblox/services/players`), and non-service instance classes under `roblox/instances/*` (such as `roblox/instances/instance`, `roblox/instances/base_part`, `roblox/instances/part`). Layer 2 modules import only Layer 1 modules and never import sibling modules.

## Direct compiler lowering

`gleam-luau` lowers a closed set of `@external(javascript, "roblox:<directive>", "<target>")` declarations directly into Luau syntax. External specifiers starting with `"roblox:./"`, `"roblox:../"`, or `"roblox:@"` remain `ModuleScript` `require(...)` imports. Any other `"roblox:..."` specifier is refused as an invalid `ModuleScript` path.

When a Gleam module calls an intrinsic directly, the compiler inlines the Luau operation at the call site without emitting a `MemberReference` to the declaring module. Modules that contain only directly called intrinsics produce no wrapper `.luau` file in project output. In statement position (discarded expressions and terminal `Nil` mutations), assignments and calls emit as direct Luau statements without wrapper closures. When an intrinsic is referenced as a first-class value (such as `list.map(parts, instance.name)`), the declaring module emits a direct Luau function body with no `require(...)`.

### Closed intrinsic table

| Specifier | Target | Gleam arity | Lowered Luau (expression form) |
| --- | --- | --- | --- |
| `roblox:get` | property name | 1 `(self)` | `self.Name` (or `self["Name"]`) |
| `roblox:get_option` | property name | 1 `(self)` | `gleam_roblox_option(self.Name)` |
| `roblox:get_list` | property name | 1 `(self)` | `gleam_roblox_array_to_list(self.Name)` |
| `roblox:set` | property name | 2 `(self, value)` | Statement: `self.Name = value`; expression: IIFE returning `nil` |
| `roblox:set_option` | property name | 2 `(self, opt)` | Statement: `self.Name = gleam_roblox_from_option(opt)`; expression: IIFE returning `nil` |
| `roblox:method` | method name | >= 1 `(self, args...)` | `(self:Method(args...))` |
| `roblox:method_option` | method name | >= 1 `(self, args...)` | `gleam_roblox_option((self:Method(args...)))` |
| `roblox:method_list` | method name | >= 1 `(self, args...)` | `gleam_roblox_array_to_list((self:Method(args...)))` |
| `roblox:method_tuple` | method name | >= 1 `(self, args...)` | `gleam_roblox_pack_tuple(self:Method(args...))` |
| `roblox:yield_method` | method name | >= 2 `(self, args..., yield)` | `(self:Method(args...))` (trailing `yield` erased) |
| `roblox:yield_method_option` | method name | >= 2 `(self, args..., yield)` | `gleam_roblox_option((self:Method(args...)))` (trailing `yield` erased) |
| `roblox:yield_method_list` | method name | >= 2 `(self, args..., yield)` | `gleam_roblox_array_to_list((self:Method(args...)))` (trailing `yield` erased) |
| `roblox:yield_method_tuple` | method name | >= 2 `(self, args..., yield)` | `gleam_roblox_pack_tuple(self:Method(args...))` (trailing `yield` erased) |
| `roblox:new` | class name | 0 `()` | `Instance.new("Part")` |
| `roblox:service` | service name | 0 `()` | `game:GetService("Players")` |
| `roblox:global` | global identifier | 0 `()` | `workspace` |
| `roblox:enum:<EnumName>:<ItemName>` | `item` | 0 `()` | `Enum.Material.Neon` (uses `["..."]` for non-identifiers such as `2D`) |
| `roblox:call` / `roblox:call:<Namespace>` | function identifier | >= 0 `(args...)` | `(Vector3.new(args...))` or `(print(args...))` |
| `roblox:yield_call` / `roblox:yield_call:<Namespace>` | function identifier | >= 1 `(yield, args...)` | `(task.wait(args...))` (leading `yield` erased) |
| `roblox:task_spawn` | `spawn` or `defer` | 1 `(run)` | `(task.spawn(function() return run(nil) end))` |
| `roblox:task_delay` | `delay` | 2 `(seconds, run)` | `(task.delay(seconds, function() return run(nil) end))` |
| `roblox:event_connect` | event name | 2 `(self, callback)` | `(self.Touched:Connect(callback))` |
| `roblox:event_once` | event name | 2 `(self, callback)` | `(self.Touched:Once(callback))` |
| `roblox:event_wait` | event name | 2 `(self, yield)` | `(self.Touched:Wait())` (trailing `yield` erased) |
| `roblox:event_wait_tuple` | event name | 2 `(self, yield)` | `gleam_roblox_pack_tuple(self.AncestryChanged:Wait())` (trailing `yield` erased) |
| `roblox:property_changed_connect` | property name | 2 `(self, callback)` | `gleam_roblox_property_changed(self, "Name", callback)` |
| `roblox:signal_connect` | `Connect` | 2 `(signal, callback)` | `(signal:Connect(callback))` |
| `roblox:signal_once` | `Once` | 2 `(signal, callback)` | `(signal:Once(callback))` |
| `roblox:signal_wait` | `Wait` | 2 `(signal, yield)` | `(signal:Wait())` (trailing `yield` erased) |
| `roblox:narrow` | `IsA` | 2 `(self, class_token)` | `gleam_roblox_narrow(self, (class_token)[1])` |
| `roblox:find_child_as` | `FindFirstChild` | 3 `(parent, name, class_token)` | `gleam_roblox_find_child_as(parent, name, (class_token)[1])` |
| `roblox:wait_child_as` | `WaitForChild` | 4 `(parent, name, class_token, yield)` | `gleam_roblox_wait_child_as(parent, name, (class_token)[1])` (trailing `yield` erased) |
| `roblox:find_child_which_is_a` | `FindFirstChildWhichIsA` | 3 `(parent, class_token, recursive)` | `gleam_roblox_option((parent:FindFirstChildWhichIsA((class_token)[1], recursive)))` |
| `roblox:find_ancestor_which_is_a` | `FindFirstAncestorWhichIsA` | 2 `(child, class_token)` | `gleam_roblox_option((child:FindFirstAncestorWhichIsA((class_token)[1])))` |
| `roblox:callback_set` | callback name | 2 `(self, callback)` | Statement: `self.OnServerInvoke = callback`; expression: IIFE returning `nil` |
| `roblox:cell_new` | `new` | 1 `(initial)` | `{ value = initial }` |
| `roblox:cell_get` | `get` | 1 `(cell)` | `cell.value` |
| `roblox:cell_set` | `set` | 2 `(cell, next)` | Statement: `cell.value = next`; expression: IIFE returning `nil` |
| `roblox:op` | `add`, `sub`, `mul`, `div`, or `neg` | 2 `(left, right)` or 1 `(operand)` | `((left) + (right))`, `((left) - (right))`, `((left) * (right))`, `((left) / (right))`, or `(-(operand))` |

### Value conversions and inline helpers

For `roblox:method*` and `roblox:call` / `roblox:yield_call` (and not `roblox:cell_*` or `roblox:op`), the compiler inspects each argument's Gleam type:

- `gleam/option.Option(a)` arguments are wrapped in `gleam_roblox_from_option(...)` so `None` becomes `nil` and `Some(x)` unwraps to `x`.
- `List(a)` arguments are wrapped in `gleam_roblox_list_to_array(...)` so Gleam linked lists become 1-indexed Luau arrays.
- `gleam/option.Option(List(a))` arguments are wrapped in `gleam_roblox_from_option_list_to_array(...)` so `None` becomes `nil` and `Some(xs)` becomes a 1-indexed Luau array.

Return values from `roblox:event_wait`, `roblox:signal_wait`, `roblox:event_wait_tuple`, `roblox:method_tuple`, and `roblox:yield_method_tuple` (as well as `Option(List(a))` values on `roblox:get_option`, `roblox:set_option`, `roblox:method_option`, and `roblox:yield_method_option`) are marshalled according to their Gleam type:

- Single returns typed as `gleam/option.Option(a)`, `List(a)`, or `gleam/option.Option(List(a))` wrap through `gleam_roblox_option`, `gleam_roblox_array_to_list`, or `gleam_roblox_option_array_to_list`.
- Tuple returns whose elements are all direct values emit `gleam_roblox_pack_tuple(...)`. When any tuple slot is `gleam/option.Option(a)`, `List(a)`, or `gleam/option.Option(List(a))` (such as `instance.wait_ancestry_changed` returning `#(Instance(Unknown), Option(Instance(Unknown)))`), an inline IIFE converts each slot before packing the tuple.
- Nullable Roblox methods such as `instance.clone` (which returns `nil` when `Archivable` is `false`) bind through `roblox:method_option` and return `Option(Instance(sub))`.

For event and signal callbacks (`roblox:event_connect`, `roblox:event_once`, `roblox:signal_connect`, `roblox:signal_once`, `roblox:property_changed_connect`), the compiler inspects the callback's Gleam parameter types. When any callback parameter has type `gleam/option.Option(a)`, `List(a)`, or `gleam/option.Option(List(a))`, the compiler wraps the callback so incoming Luau values convert through `gleam_roblox_option`, `gleam_roblox_array_to_list`, or `gleam_roblox_option_array_to_list`. When no callback parameter requires conversion, the callback passes directly to `:Connect` or `:Once` with no wrapper closure.

For `roblox:callback_set`, the compiler inspects both the callback's Gleam parameter types and its return type. Incoming `Option`, `List`, and `Option(List)` parameters convert from Luau to Gleam, and return values typed as `Option`, `List`, `Option(List)`, or a Gleam tuple convert back to Luau (`gleam_roblox_from_option`, `gleam_roblox_list_to_array`, `gleam_roblox_from_option_list_to_array`, or multi-value `return gleam_result[1], ...` with per-slot conversion). When all parameters and the return type are direct values, the callback is assigned directly with no wrapper closure.

Each inline runtime helper (`gleam_roblox_option`, `gleam_roblox_from_option`, `gleam_roblox_array_to_list`, `gleam_roblox_list_to_array`, `gleam_roblox_option_array_to_list`, `gleam_roblox_from_option_list_to_array`, `gleam_roblox_pack_tuple`, `gleam_roblox_narrow`, `gleam_roblox_find_child_as`, `gleam_roblox_wait_child_as`, `gleam_roblox_property_changed`) is emitted into a module only when that module uses it.

## Events and yielding

Roblox events are exposed through three typed bindings per event:

- `on_<event>(instance, callback)` connects a persistent listener and returns a `Connection`.
- `once_<event>(instance, callback)` connects a single-shot listener and returns a `Connection`.
- `wait_<event>(instance, yield)` suspends the current coroutine until the event fires and returns the payload.

User-defined events share the same `Connection` handle and typed `Signal(payload)` abstraction.

Mutable game state lives in an owned immutable `Store(state)` (`roblox/store`) backed by `roblox:cell_*`. A store transition computes the next immutable state value and commits it synchronously before dispatching any resulting side effects or subscriber notifications, so a listener never observes stale state or interleaves with an uncommitted update.

Yielding is gated by the opaque zero-cost `Yield` capability token defined in `roblox/task`. `Yield` can only be entered by spawning a coroutine through `task.spawn`, `task.defer`, or `task.delay`, or by receiving an explicit `yield: Yield` parameter at a Luau script entry point; only functions that hold a `Yield` token can call `task.wait`, `wait_<event>`, `wait_for_child_as`, or any Roblox API marked `Yields` or `CanYield`. Pure functions and store reducers do not receive a `Yield` token, so calling a yielding API inside them fails Gleam type checking. During Luau emission, local `Yield` arguments are erased from the generated call so the capability check adds zero runtime cost.
