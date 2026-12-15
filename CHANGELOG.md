# Changelog

All notable changes to `gleam-luau` are documented here. This project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added

- Direct Gleam-to-Luau compiler built on `gleam-core` with tail-call loop lowering, pattern matching, guards, custom types, tuples, `BitArray` on native Luau `buffer`, shared tree-shaken `gleam_runtime.luau`, and automatic outlining for Luau's local and register limits.
- `gleam-luau` CLI with `build`, `watch`, `test` (embedded Luau VM), and `generate-roblox` subcommands plus Rojo v7 `$path` discovery.
- Luau runtimes for `gleam_stdlib`.
- Generated `gleam_roblox` package grouped into `roblox/`, `roblox/data_types/`, `roblox/services/`, `roblox/instances/`, and `roblox/enums/` with nested phantom-type inheritance, `ClassToken` runtime `IsA` narrowing, direct compiler intrinsics, synchronous immutable `Store`, and zero-cost `Yield` capability checks.
- Sibling `.d.ts` declaration emission for `roblox-ts` interop and `roblox:` `@external` imports for calling existing Luau or `roblox-ts` `ModuleScript` files.
- Working examples under `examples/` (`checkpoint`, `roblox_foundations_proof`, and `rbxts_interop`).
