# Architecture

## Compiler

The Rust crate at the repository root is the desktop compiler. It uses
Gleam's existing compiler code as an unchanged dependency to obtain
type-checked modules. Luau generation consumes those modules directly.

`src/gleam/` holds integration with Gleam's compiler. `src/luau/` holds Luau
generation, `src/dts/` emits sibling `.d.ts` declarations,
`src/roblox_bindings/` generates `gleam_roblox` bindings from Roblox API dumps,
and `src/cli/` holds the `gleam-luau` binary. The design keeps Gleam syntax and
its type checker upstream; it adds no WebAssembly stage or modified Gleam
compiler.

## Libraries

Hex distributes Gleam packages and resolves their dependencies. Project
dependencies remain in `gleam.toml`, with Gleam's generated `manifest.toml`
recording resolved versions.

`packages/gleam_roblox/` contains the Gleam declarations for the Roblox API.
Declarations describe function arguments and return values so Gleam's
existing editor tools can check callers. The compiler connects those
declarations to their Luau implementations.

The package uses Gleam's existing JavaScript checking mode because the
upstream compiler accepts only Erlang and JavaScript targets. The custom
compiler writes the Luau output; this setting does not add a JavaScript execution
stage.

## Luau execution

`runtime/gleam_stdlib/` holds the standalone Luau runtime modules emitted on
demand for `gleam_stdlib` calls (`gleam_stdlib_runtime.luau`,
`gleam_stdlib_dict.luau`, `gleam_stdlib_string.luau`, and
`gleam_stdlib_bit_array.luau`), alongside `gleam_structural_equal.luau`, the
single shared structural-equality implementation used by both the compiler's
`gleam_equal` helper and the `gleam_stdlib` runtime and dictionary modules.
Compiler-inlined `BitArray` helpers are in
`src/luau/bit_array/bit_array_runtime.luau` and are emitted into the shared
`gleam_runtime.luau` module (or inlined in standalone `compile_module` output)
when a build uses bit arrays. Gleam values use Luau values and Luau's garbage
collector. Roblox calls use Roblox values directly.

Rojo syncs the output into Roblox Studio. Compiler output follows the
project's server, client and shared module placement.

## References

- [Gleam's package compiler](https://github.com/gleam-lang/gleam/blob/main/compiler-core/src/build/package_compiler.rs)
- [Gleam's external functions](https://gleam.run/documentation/externals/)
- [Gleam's project configuration](https://gleam.run/documentation/gleam-toml-reference/)
- [Rojo's project format](https://rojo.space/docs/v7/project-format/)
