# Changelog

All notable changes to `gleam-luau` are documented here. This project follows [Semantic Versioning](https://semver.org/).

## [0.1.0] - 2026-12-15

### Added

- Direct Gleam-to-Luau compiler built on `gleam-core` with tail-call loop lowering, pattern matching, guards, custom types, tuples, `BitArray` on native Luau `buffer`, direct local function and module import dispatch, literal `Some`/`None` elision, IIFE elimination, shared tree-shaken `gleam_runtime.luau`, and automatic outlining for Luau's local and register limits.
- `gleam-luau` CLI with `build`, `watch`, `test` (embedded Luau VM), and `generate-roblox` subcommands plus Rojo v7 `$path` discovery.
- Luau runtimes for `gleam_stdlib` (`1.1.0` through `1.3.2`, including `gleam/dynamic/decode` and `gleam/bit_array`).
- Generated `gleam_roblox` package grouped into `roblox/`, `roblox/data_types/`, `roblox/services/`, `roblox/instances/`, and `roblox/enums/` with nested phantom-type inheritance, `ClassToken` runtime `IsA` narrowing, direct compiler intrinsics, synchronous immutable `Store`, zero-cost `Yield` capability checks, `roblox/pcall` protected calls, `roblox/variant` `Dynamic` conversions, and `roblox/data_types/*` modules (`Vector3`, `CFrame`, `Color3`, `Vector2`, `UDim`, `UDim2`, `BrickColor`, `TweenInfo`, `RaycastParams`, `OverlapParams`, `RaycastResult`, `DateTime`, `Random`, `NumberRange`, `NumberSequence`, `ColorSequence`, `PhysicalProperties`, `Rect`, `Ray`, `Region3`).
- Sibling `.d.ts` declaration emission for `roblox-ts` interop and `roblox:` `@external` imports for calling existing Luau or `roblox-ts` `ModuleScript` files.
- Working examples under `examples/` (`checkpoint`, `optional_part`, `part_name_event`, `parts_from_list`, `rbxts_interop`, and `roblox_foundations_proof`).
