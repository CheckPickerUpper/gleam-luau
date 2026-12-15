# Architecture

## Compiler

The Rust crate at the repository root owns the desktop compiler. It uses
Gleam's existing compiler code as an unchanged dependency to obtain
type-checked modules. Luau generation consumes those modules directly.

`src/gleam/` holds integration with Gleam's compiler. `src/luau/` holds Luau
generation. The design keeps Gleam syntax and its type checker upstream; it
adds no WebAssembly stage or modified Gleam compiler.

## Libraries

Hex owns Gleam package distribution and dependency resolution. Project
dependencies remain in `gleam.toml`, with Gleam's generated `manifest.toml`
recording resolved versions.

`packages/gleam_roblox/` owns the Gleam declarations for the Roblox API.
Declarations describe function arguments and return values so Gleam's
existing editor tools can check callers. The compiler connects those
declarations to their Luau implementations.

The package uses Gleam's existing JavaScript checking mode because the
upstream compiler accepts only Erlang and JavaScript targets. The custom
compiler owns Luau output; this setting does not add a JavaScript execution
stage.

## Luau execution

`runtime/` owns the Luau implementations required by Gleam operations and
standard-library calls. Gleam values use Luau values and Luau's garbage
collector. Roblox calls use Roblox values directly.

Rojo owns synchronization with Roblox Studio. Compiler output follows the
project's server, client and shared module placement.

## References

- [Gleam's package compiler](https://github.com/gleam-lang/gleam/blob/main/compiler-core/src/build/package_compiler.rs)
- [Gleam's external functions](https://gleam.run/documentation/externals/)
- [Gleam's project configuration](https://gleam.run/documentation/gleam-toml-reference/)
- [Rojo's project format](https://rojo.space/docs/v7/project-format/)
