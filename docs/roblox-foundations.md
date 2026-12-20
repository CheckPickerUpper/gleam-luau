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

- `Exact` marks an instance known to be that concrete non-leaf class itself, not a subclass (for example, `Part(Exact)`; leaf classes such as `SpawnLocation` terminate the chain directly).
- `Unknown` marks an instance whose more specific subclass is not statically known (for example, `Instance(Unknown)` returned from `parent`, `get_children`, or `find_first_child`).

Runtime narrowing uses an opaque `ClassToken(target)` witness constructed by each class module (`part.class()`, `base_part.class()`, `model.class()`, and so on). Callers cannot forge a `ClassToken` with an arbitrary string, so the runtime `IsA` check always agrees with the resulting Gleam type. The narrowing primitives are:

- `instance.narrow(value, token)` checks `value:IsA(class_name)` and returns `Option(target)`.
- `instance.find_first_child_as(parent, name, token)` calls `FindFirstChild(name)` and checks `IsA`, returning `Option(target)`.
- `instance.find_first_child_which_is_a(parent, token, recursive)` calls `FindFirstChildWhichIsA(class_name, recursive)` and returns `Option(target)`.
- `instance.find_first_ancestor_which_is_a(child, token)` calls `FindFirstAncestorWhichIsA(class_name)` and returns `Option(target)`.
- `instance.wait_for_child_as(parent, name, token, yield)` calls `WaitForChild(name)` and checks `IsA`, returning `Option(target)`.

Module imports follow a two-layer acyclic DAG:

1. Layer 1 (`roblox/types` and `roblox/enums/*`) defines phantom markers, `Instance(sub)`, `ClassToken(target)`, `Connection`, `Signal(payload)`, `Array(element)`, core value types, and enum types with zero dependencies on class modules.
2. Layer 2 holds core runtime modules (`roblox/task`, `roblox/connection`, `roblox/signal`, `roblox/store`, `roblox/pcall`, `roblox/variant`, `roblox/array`), value-type modules under `roblox/data_types/*` (`vector3`, `cframe`, `color3`, `vector2`, `udim`, `udim2`, `brick_color`, `tween_info`, `raycast_params`, `overlap_params`, `raycast_result`, `date_time`, `random`, `number_range`, `number_sequence`, `color_sequence`, `physical_properties`, `rect`, `ray`, `region3`), service modules under `roblox/services/*` (such as `roblox/services/workspace`, `roblox/services/players`), and non-service instance classes under `roblox/instances/*` (such as `roblox/instances/instance`, `roblox/instances/base_part`, `roblox/instances/part`). Layer 2 modules import only Layer 1 modules and never import sibling modules.

## Direct compiler lowering

`gleam-luau` lowers a closed set of `@external(javascript, "roblox:<directive>", "<target>")` declarations directly into Luau syntax. External specifiers starting with `"roblox:./"`, `"roblox:../"`, or `"roblox:@"` remain `ModuleScript` `require(...)` imports. Any other `"roblox:..."` specifier is refused as an invalid `ModuleScript` path.

When a Gleam module calls an intrinsic directly, the compiler inlines the Luau operation at the call site without emitting a `MemberReference` to the declaring module. Modules that contain only directly called intrinsics produce no wrapper `.luau` file in project output. In statement position (discarded expressions and terminal `Nil` mutations), assignments and calls emit as direct Luau statements without wrapper closures. When an intrinsic is referenced as a first-class value (such as `list.map(parts, instance.name)`), the declaring module emits a direct Luau function body with no `require(...)`. When a polymorphic intrinsic is referenced as a first-class value or through a constant alias at a concrete type whose marshalling differs from its declared signature, such as `signal.wait` at `Signal(Option(Int))`, the compiler emits an inline specialized closure at the use site.

### Closed intrinsic table

| Specifier | Target | Gleam arity | Lowered Luau (expression form) |
| --- | --- | --- | --- |
| `roblox:get` | property name | 1 `(self)` | `self.Name` (or `self["Name"]`) |
| `roblox:get_option` | property name | 1 `(self)` | `gleam_roblox_option(self.Name)` |
| `roblox:get_array` | property name | 1 `(self)` | `gleam_roblox_freeze_array((self.Name))` for an `Array` result, `gleam_roblox_array_to_list((self.Name))` for a `List` result |
| `roblox:set` | property name | 2 `(self, value)` | Statement: `self.Name = value`; expression: IIFE returning `nil` |
| `roblox:set_option` | property name | 2 `(self, opt)` | Statement: `self.Name = gleam_roblox_from_option(opt)`; expression: IIFE returning `nil` |
| `roblox:method` | method name | >= 1 `(self, args...)` | `(self:Method(args...))` |
| `roblox:method_option` | method name | >= 1 `(self, args...)` | `gleam_roblox_option((self:Method(args...)))` |
| `roblox:method_array` | method name | >= 1 `(self, args...)` | `gleam_roblox_freeze_array((self:Method(args...)))` for an `Array` result, `gleam_roblox_array_to_list((self:Method(args...)))` for a `List` result |
| `roblox:method_tuple` | method name | >= 1 `(self, args...)` | `gleam_roblox_pack_tuple(arity, self:Method(args...))` (`nil` arity when polymorphic, or inline IIFE when any slot converts) |
| `roblox:yield_method` | method name | >= 2 `(self, args..., yield)` | `(self:Method(args...))` (trailing `yield` erased) |
| `roblox:yield_method_option` | method name | >= 2 `(self, args..., yield)` | `gleam_roblox_option((self:Method(args...)))` (trailing `yield` erased) |
| `roblox:yield_method_array` | method name | >= 2 `(self, args..., yield)` | `gleam_roblox_freeze_array((self:Method(args...)))` for an `Array` result, `gleam_roblox_array_to_list((self:Method(args...)))` for a `List` result (trailing `yield` erased) |
| `roblox:yield_method_tuple` | method name | >= 2 `(self, args..., yield)` | `gleam_roblox_pack_tuple(arity, self:Method(args...))` (trailing `yield` erased; `nil` arity when polymorphic, or inline IIFE when any slot converts) |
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
| `roblox:event_wait_tuple` | event name | 2 `(self, yield)` | `gleam_roblox_pack_tuple(2, self.Stepped:Wait())` (trailing `yield` erased) |
| `roblox:property_changed_connect` | property name | 2 `(self, callback)` | `gleam_roblox_property_changed(self, "Name", callback)` |
| `roblox:signal_connect` | `Connect` | 2 `(signal, callback)` | `(signal:Connect(callback))` |
| `roblox:signal_once` | `Once` | 2 `(signal, callback)` | `(signal:Once(callback))` |
| `roblox:signal_wait` | `Wait` | 2 `(signal, yield)` | `(signal:Wait())` (trailing `yield` erased) |
| `roblox:narrow` | `IsA` | 2 `(self, class_token)` | `gleam_roblox_narrow(self, class_token.class_name)` |
| `roblox:find_child_as` | `FindFirstChild` | 3 `(parent, name, class_token)` | `gleam_roblox_find_child_as(parent, name, class_token.class_name)` |
| `roblox:wait_child_as` | `WaitForChild` | 4 `(parent, name, class_token, yield)` | `gleam_roblox_wait_child_as(parent, name, class_token.class_name)` (trailing `yield` erased) |
| `roblox:find_child_which_is_a` | `FindFirstChildWhichIsA` | 3 `(parent, class_token, recursive)` | `gleam_roblox_option((parent:FindFirstChildWhichIsA(class_token.class_name, recursive)))` |
| `roblox:find_ancestor_which_is_a` | `FindFirstAncestorWhichIsA` | 2 `(child, class_token)` | `gleam_roblox_option((child:FindFirstAncestorWhichIsA(class_token.class_name)))` |
| `roblox:callback_set` | callback name | 2 `(self, callback)` | Statement: `self.OnServerInvoke = callback`; expression: IIFE returning `nil` |
| `roblox:cell_new` | `new` | 1 `(initial)` | `{ value = initial, state = "idle" }` |
| `roblox:cell_get` | `get` | 1 `(cell)` | `cell.value` |
| `roblox:cell_update` | `update` | 2 `(cell, transition)` | `gleam_roblox_cell_update(cell, transition)` |
| `roblox:cell_update_with` | `update_with` | 3 `(cell, reducer, event)` | `gleam_roblox_cell_update(cell, reducer, event)` |
| `roblox:cell_transition` | `transition` | 2 `(cell, step)` | `gleam_roblox_cell_transition(cell, step)` |
| `roblox:cell_transition_with` | `transition_with` | 3 `(cell, reducer, event)` | `gleam_roblox_cell_transition(cell, reducer, event)` |
| `roblox:op` | `add`, `sub`, `mul`, or `div` | 2 `(left, right)` | `((left) + (right))`, `((left) - (right))`, `((left) * (right))`, or `((left) / (right))` |
| `roblox:op` | `index` | 2 `(table, key)` | `(table[key])` |
| `roblox:op` | `neg`, `truthy`, or `invert` | 1 `(operand)` | `(-(operand))`, `(not not (operand))`, or `(not (operand))` |
| `roblox:op` | `empty_table` | 0 `()` | A fresh Luau table `({})` |
| `roblox:op` | `native_returns` | 1 `(literal_callback)` | A Luau function with a native multi-value `return` |
| `roblox:insert_record:<Field>:...` | `insert` | 2 plus one per field `(table, key, field_values...)` | `table[key] = { field = value, … }` |
| `roblox:pcall` | `pcall` | 1 `(body)` | `gleam_roblox_pcall(body)` |
| `roblox:yield_pcall` | `pcall` | 2 `(yield, body)` | `gleam_roblox_pcall_yield(body)` (leading `yield` erased) |
| `roblox:identity` | `identity` | 1 `(value)` | `value` |
| `roblox:array_from_list` | `from_list` | 1 `(list)` | `gleam_roblox_array_from_list(list)` |
| `roblox:array_read` | `read` | 2 `(array, position)` | `gleam_roblox_array_read(array, position)` |
| `roblox:array_write` | `write` | 3 `(draft, position, value)` | `gleam_roblox_array_write(draft, position, value)` |
| `roblox:array_insert` | `insert` | 3 `(draft, position, value)` | `gleam_roblox_array_insert(draft, position, value)` |

`index` evaluates the table and key once each, in that order, and uses Luau's usual lookup rules, including `__index` handlers. `truthy` evaluates its operand once and returns `false` for `false` and `nil`. It returns `true` for all other values, including `0` and `""`. `invert` evaluates its operand once and returns the opposite Boolean.

`empty_table` creates a fresh, plain Luau table each time the function runs. Use it for a binding that returns an opaque table type and takes no arguments.

`@external(javascript, "roblox:insert_record:first:second", "insert")` inserts a plain Luau table with fields `first` and `second` at the given key. Put the unique Luau field names in the specifier, separated by colons. The external must return `Nil` and declare one parameter per field after the table and key. The table, key and field expressions evaluate once in that order. The operation returns one `nil` when used as an expression.

### Native callback returns

Use `@external(javascript, "roblox:op", "native_returns")` to build a callback for a Luau caller that expects several return values. Call the external directly with a literal `fn` whose final statement is a tuple literal with at least two elements. Statements before the tuple run in the callback as usual. The compiler uses the callback's fixed parameter list and emits a Luau return list directly. A tuple like `#(value, Nil, False)` returns three values, including the `nil` in the second slot.

The compiler evaluates each tuple element once in source order. A direct, zero-argument call to a `roblox:call:<Namespace>` external in the last slot can contribute all its native results. Every other slot contributes one result. Normal Gleam calls and tuple expressions retain their usual single-value representation. Passing a named callback, taking the intrinsic as a value, or ending the callback with a computed tuple produces a compile error.

### Value conversions and inline helpers

`roblox/types.Array(element)` is a Luau array itself, so it is passed between Gleam and Roblox without a copy. An array from Roblox, as a method or property result, an event payload or a callback argument, passes through `gleam_roblox_freeze_array(...)`, which freezes the table in place unless it is already frozen. An `Array` passed to Roblox is passed unchanged. TypeScript declarations type it as `ReadonlyArray<T>`. `roblox/array` builds and reads arrays with the `glearray` package's function names (`new`, `from_list`, `to_list`, `length`, `get`, `get_or_default`, `copy_set`, `copy_push`, `copy_insert`) plus `fold`. Gleam's `Nil` is Luau `nil`, which a Luau array cannot hold, so the `roblox:array_*` helpers store `Nil` as the frozen table `gleam_roblox_array_nil` and read it back as `nil`; an array from Roblox never contains `nil` and needs no marker. Every generated `gleam_roblox` binding takes and returns `Array` for a Roblox array. A `List` is copied each time it is passed between Gleam and Roblox, and remains for Gleam code and for hand-written externals that take one.

For `roblox:method*` and `roblox:call` / `roblox:yield_call` (and not `roblox:cell_*` or `roblox:op`), the compiler inspects each argument's Gleam type:

- `gleam/option.Option(a)` arguments are wrapped in `gleam_roblox_from_option(...)` so `None` becomes `nil` and `Some(x)` unwraps to `x`.
- `List(a)` arguments are wrapped in `gleam_roblox_list_to_array(...)` so Gleam linked lists become 1-indexed Luau arrays; `roblox:set` also wraps `List(a)` property values with `gleam_roblox_list_to_array(...)`.
- `gleam/option.Option(List(a))` arguments are wrapped in `gleam_roblox_from_option_list_to_array(...)` so `None` becomes `nil` and `Some(xs)` becomes a 1-indexed Luau array.

Return values from `roblox:event_wait`, `roblox:signal_wait`, `roblox:event_wait_tuple`, `roblox:method_tuple`, and `roblox:yield_method_tuple` (as well as `Option(List(a))` values on `roblox:get_option`, `roblox:set_option`, `roblox:method_option`, and `roblox:yield_method_option`) are marshalled according to their Gleam type:

- Single returns typed as `gleam/option.Option(a)`, `List(a)`, `gleam/option.Option(List(a))`, `Array(a)`, or `gleam/option.Option(Array(a))` wrap through `gleam_roblox_option`, `gleam_roblox_array_to_list`, `gleam_roblox_option_array_to_list`, `gleam_roblox_freeze_array`, or `gleam_roblox_option_freeze_array`.
- Tuple returns whose elements are all direct values emit `gleam_roblox_pack_tuple(arity, ...)`, or `gleam_roblox_pack_tuple(nil, ...)` when the return type is an uninstantiated type variable. When any tuple slot is `gleam/option.Option(a)`, `List(a)`, or `gleam/option.Option(List(a))` (such as `instance.wait_ancestry_changed` returning `#(Instance(Unknown), Option(Instance(Unknown)))`), an inline IIFE converts each slot before packing the tuple.
- Nullable Roblox methods such as `instance.clone` (which returns `nil` when `Archivable` is `false`) bind through `roblox:method_option` and return `Option(Instance(sub))`.

For event and signal callbacks (`roblox:event_connect`, `roblox:event_once`, `roblox:signal_connect`, `roblox:signal_once`, `roblox:property_changed_connect`), the compiler inspects the callback's Gleam parameter types. When any callback parameter has type `gleam/option.Option(a)`, `List(a)`, or `gleam/option.Option(List(a))`, the compiler wraps the callback so incoming Luau values convert through `gleam_roblox_option`, `gleam_roblox_array_to_list`, or `gleam_roblox_option_array_to_list`. When no callback parameter requires conversion, the callback passes directly to `:Connect` or `:Once` with no wrapper closure.

For `roblox:callback_set`, the compiler inspects both the callback's Gleam parameter types and its return type. Incoming `Option`, `List`, and `Option(List)` parameters convert from Luau to Gleam, and return values typed as `Option`, `List`, `Option(List)`, or a Gleam tuple convert back to Luau (`gleam_roblox_from_option`, `gleam_roblox_list_to_array`, `gleam_roblox_from_option_list_to_array`, or multi-value `return gleam_result[1], ...` with per-slot conversion). When all parameters and the return type are direct values, the callback is assigned directly with no wrapper closure.

Each runtime helper (`gleam_roblox_option`, `gleam_roblox_from_option`, `gleam_roblox_array_to_list`, `gleam_roblox_list_to_array`, `gleam_roblox_option_array_to_list`, `gleam_roblox_from_option_list_to_array`, `gleam_roblox_freeze_array`, `gleam_roblox_option_freeze_array`, `gleam_roblox_array_nil`, `gleam_roblox_array_from_list`, `gleam_roblox_array_read`, `gleam_roblox_array_write`, `gleam_roblox_array_insert`, `gleam_roblox_pack_tuple`, `gleam_roblox_narrow`, `gleam_roblox_find_child_as`, `gleam_roblox_wait_child_as`, `gleam_roblox_property_changed`, `gleam_roblox_pcall`, `gleam_roblox_pcall_yield`, `gleam_roblox_cell_update`, `gleam_roblox_cell_transition`) is emitted only when used (shared in `gleam_runtime.luau` for project and multi-module builds, or inlined in standalone `compile_module` output).

## Events and yielding

Roblox events are exposed through three typed bindings per event:

- `on_<event>(instance, callback)` connects a persistent listener and returns a `Connection`.
- `once_<event>(instance, callback)` connects a single-shot listener and returns a `Connection`.
- `wait_<event>(instance, yield)` suspends the current coroutine until the event fires and returns the payload.

User-defined events share the same `Connection` handle and typed `Signal(payload)` abstraction.

Mutable game state is kept in a single-owner `Store(state)` holding immutable state (`roblox/store`) backed by `roblox:cell_new`, `roblox:cell_get`, `roblox:cell_update`, `roblox:cell_update_with`, `roblox:cell_transition`, and `roblox:cell_transition_with`. Each update runs its reducer inside a non-re-entrant coroutine guard and commits the next state synchronously before returning or running any post-commit effect. If a reducer calls back into the same store or yields through a captured `Yield` token, the runtime cancels or closes the suspended coroutine, unlocks the cell, leaves the stored state unchanged, and raises an error so the suspended call cannot later resume and overwrite newer state.

Yielding is gated by the opaque zero-cost `Yield` capability token defined in `roblox/types`. `Yield` can only be entered by spawning a coroutine through `task.spawn`, `task.defer`, or `task.delay`, or by receiving an explicit `yield: Yield` parameter at a Luau script entry point; only functions that hold a `Yield` token can call `task.wait`, `wait_<event>`, `wait_for_child_as`, `pcall.run_yielding`, or any Roblox API marked `Yields` or `CanYield`. Pure functions and store reducers do not receive a `Yield` parameter, so calling a yielding API without an outer token fails Gleam type checking; if a reducer closure captures an outer `Yield` token from a spawned coroutine, `Store` enforces synchronous, non-re-entrant execution at runtime and cancels the suspended reducer before state can be overwritten. During Luau emission, local `Yield` arguments are erased from the generated call so the capability check adds zero runtime cost.
