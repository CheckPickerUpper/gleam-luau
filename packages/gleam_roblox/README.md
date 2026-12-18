# gleam_roblox

Typed Roblox API bindings for [gleam-luau](https://github.com/CheckPickerUpper/gleam-luau).

## Install

```sh
gleam add gleam_roblox
```

In `gleam.toml`, set `target = "javascript"` and compile your project to Roblox Luau `ModuleScript` files with `gleam-luau`:

```sh
gleam-luau build --project .
```

## Module layout

- `roblox/types`: phantom class markers, `Instance(sub)`, `ClassToken(target)`, `Connection`, `Signal(payload)`, `Yield`, `Array(element)`, and core value types.
- `roblox/task`, `roblox/connection`, `roblox/signal`, `roblox/store`, `roblox/pcall`, `roblox/variant`: coroutines with zero-cost `Yield` capability tokens, events, synchronous immutable state stores, protected calls, and `Variant`/`Dynamic` conversions.
- `roblox/array`: frozen Luau arrays. Bindings such as `instance.get_children` return Roblox's own array as an `Array` without copying it into a list.
- `roblox/data_types/*`: `Vector3`, `CFrame`, `Color3`, `Vector2`, `UDim`, `UDim2`, `BrickColor`, `TweenInfo`, `RaycastParams`, `OverlapParams`, `RaycastResult`, `DateTime`, `Random`, `NumberRange`, `NumberSequence`, `ColorSequence`, `PhysicalProperties`, `Rect`, `Ray`, and `Region3`.
- `roblox/services/*`: Roblox services (`workspace`, `players`, `run_service`, `replicated_storage`, and others).
- `roblox/instances/*`: Roblox instance classes with nested phantom-type inheritance and `IsA` narrowing.
- `roblox/enums/*`: Roblox `Enum` bindings.

See the [gleam-luau repository](https://github.com/CheckPickerUpper/gleam-luau) and [Roblox foundations](https://github.com/CheckPickerUpper/gleam-luau/blob/main/docs/roblox-foundations.md) for compiler lowering rules and examples.

## License

[MIT](https://github.com/CheckPickerUpper/gleam-luau/blob/main/packages/gleam_roblox/LICENSE).
