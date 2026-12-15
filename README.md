<div align="center">

<img src="assets/readme-mascot.png" alt="Lucy the starfish nestled inside a royal-blue Luau crescent moon" width="216" height="144">

# gleam-luau

**Gleam-to-Luau compiler and Roblox bindings.**

Gleam 1.19.2+ · Luau / Roblox target · [MIT](#license)

[Why gleam-luau](#why-gleam-luau) · [Install](#install) · [Usage](#usage) · [roblox-ts interop](#roblox-ts-interop) · [Design](#design)

</div>

`gleam-luau` type-checks Gleam projects with the upstream Gleam compiler
(`gleam-core`) and compiles them directly into Roblox Luau `ModuleScript`
files. It pairs a direct Luau backend with Luau runtimes for `gleam_stdlib`,
generated Roblox API bindings in `gleam_roblox`, and `.d.ts` output for
`roblox-ts`.

## Why gleam-luau

Roblox projects usually choose between Luau and `roblox-ts`. Luau runs natively
in Studio with zero build step, and `roblox-ts` brings TypeScript tooling and
`@rbxts` packages. Both leave escape hatches in the type system: Luau's gradual
type checker lets `any`, dynamic table indexing, and unchecked `nil` reach
runtime, and TypeScript lets `as any`, non-null assertions (`!`), thrown
exceptions, and non-exhaustive switches compile. One `as any` cast suppresses a
type error at compile time; when that bad value reaches live playtesting,
tracing where it entered can take days.

Gleam omits `any`, `null`, exceptions, and class inheritance. Every `case`
expression must handle all variants; absent values use `Option` and fallible
calls return `Result`. Because Gleam has one syntax for modules, custom types,
and error handling, human contributors and coding agents write the same shapes
across a codebase.

### Direct Luau compilation

An earlier experiment, [luau-rs](https://github.com/CheckPickerUpper/luau-rs),
targeted Roblox by compiling Rust to WebAssembly and then WebAssembly to Luau.
Even with local register allocation in the WebAssembly-to-Luau translator, two
costs stay built into WebAssembly. WebAssembly packs every Rust struct into a
linear byte buffer, so every field read becomes a buffer read. Roblox
`Instance` values cannot live inside linear memory, so every Roblox API call
goes through a handle lookup table.

Compiling Gleam directly to Luau removes both layers. Gleam custom types,
tuples, linked lists, and closures emit native Luau tables and functions, and
`BitArray` maps onto Luau's native `buffer` library. Calls to `gleam_roblox`
lower straight to Luau syntax (`part.Name`, `part:FindFirstChild(...)`,
`a + b`), with zero wrapper `ModuleScript` files and zero handle tables. On a
1,000-element linked-list `map` benchmark in Lune 0.10.5, generated Luau ran in
a median of 62.0 µs per call compared to 61.8 µs for handwritten Luau.

### Compile-time Roblox checks

Calling `task.wait`, `WaitForChild`, or a yielding Roblox method inside a
non-yielding callback or mid-update causes re-entrancy bugs and
`attempt to yield across metamethod/C-call boundary` crashes. Every yielding
API in `gleam_roblox` requires a `Yield` capability token that only
`task.spawn`, `task.defer`, `task.delay`, or a parameter passed from the Luau
script that starts the coroutine can provide. Pure functions and immutable
`Store` transitions do not receive a `Yield` token, so calling a yielding API
inside them fails type checking, and the compiler erases local `Yield`
arguments from the emitted Luau.

Roblox's class hierarchy is represented with nested phantom types, such as
`Instance(PVInstance(BasePart(Part(Exact))))`. Any `BasePart` function accepts
`Instance(PVInstance(BasePart(a)))`, so `Part` and `MeshPart` pass directly
without casts. Narrowing a generic `Instance(Unknown)` through
`instance.narrow` or `instance.find_first_child_as` takes an unforgeable
`ClassToken` from the target module, checks `IsA` at runtime, and returns
`Option`.

Mutable game state uses an owned immutable `Store(state)`. Each transition
computes and commits the next state synchronously before firing subscribers or
side effects, so listeners always read the committed state.

### Incremental adoption

Teams with an existing Luau or `roblox-ts` game can add Gleam one module at a
time. `gleam-luau build` writes a sibling `.d.ts` file beside every root
`.luau` `ModuleScript`, so `roblox-ts` code imports typed Gleam exports
directly. Gleam modules call back into existing Luau or `roblox-ts` scripts
through `@external(javascript, "roblox:./...", "...")` declarations.

## Install

Requirements: Rust 1.100.0 (via `rust-toolchain.toml`), Gleam 1.19.2 or newer,
and Rojo 7.x for syncing into Roblox Studio.

Install the `gleam-luau` binary from a clone of this repository:

```sh
cargo install --path .
```

## Usage

In a Gleam project (`target = "javascript"` in `gleam.toml`), download Hex
dependencies first, then build, watch, or test with `gleam-luau`:

```sh
gleam deps download
gleam-luau build --project .
```

- `gleam-luau build --project <dir> [--out <dir>] [--rojo <file>] [--require-style module-script|string-path] [--clean]`
  reads `default.project.json` or `studio.project.json` to find the Rojo output
  folder (or `build/luau/` if none exists), writes `.luau` modules and sibling
  `.d.ts` files for root modules, and emits one shared `gleam_runtime.luau`
  module when runtime helpers are used.
- `gleam-luau watch --project <dir> [--debounce-ms 100]` rebuilds into the Rojo
  output directory whenever `.gleam`, `gleam.toml`, `manifest.toml`, Rojo
  project files, or runtime `.luau` files change.
- `gleam-luau test --project <dir> [--filter <substring>]` compiles `src/` and
  `test/` and runs every public zero-arity `*_test` function in an embedded
  Luau VM.
- `gleam-luau generate-roblox --dump Full-API-Dump.json --out packages/gleam_roblox/src --clean`
  regenerates `gleam_roblox` modules grouped into `roblox/`,
  `roblox/data_types/`, `roblox/services/`, `roblox/instances/`, and
  `roblox/enums/`.

## roblox-ts interop

Every root Gleam module compiled by `gleam-luau build` gets a sibling `.d.ts`
declaration file derived from Gleam's checked exports, including tagged custom
types, `Option`, `Result`, linked lists, tuples, `BitArray`, and `@rbxts/types`
Roblox types.

```gleam
// src/example/scoring.gleam
pub type Rank {
  Bronze(points: Int)
  Gold(points: Int)
}

pub fn classify(points: Int) -> Rank {
  case points >= 100 {
    True -> Gold(points:)
    False -> Bronze(points:)
  }
}
```

```ts
// ts/src/main.ts
import { classify } from "./gleam/example/scoring";

const rank = classify(120);
if (rank.gleam_tag === 1) {
  print(`Gold: ${rank[1]}`);
}
```

To call an existing Luau or `roblox-ts` `ModuleScript` from Gleam, bind it with
a `roblox:` external path:

```gleam
@external(javascript, "roblox:./Inventory", "itemName")
pub fn item_name(slot: String) -> String
```

## Design

| Tool | Role |
| --- | --- |
| [Gleam](https://gleam.run/) | Source language, type checking and editor tools |
| [Luau](https://luau.org/) | Runtime executed by Roblox |
| [Hex](https://hex.pm/) | Gleam package resolution and lockfiles |
| [Rojo](https://rojo.space/docs/v7/project-format/) | Synchronization with Roblox Studio |

Further documentation:

- [Architecture](docs/architecture.md)
- [Roblox foundations](docs/roblox-foundations.md)
- [Development guide](docs/development.md)
- [Examples](examples/)

## Versioning

`gleam-luau` uses Semantic Versioning. While on `0.x`, minor releases (`0.y.0`)
may change CLI flags, generated Luau layout, `.d.ts` shapes, or `gleam_roblox`
module signatures; patch releases (`0.y.z`) fix bugs without breaking those
surfaces. Starting at `1.0.0`, breaking changes bump the major version.

## License

[MIT](LICENSE).

The header illustration adapts [Lucy, Gleam's starfish mascot](https://gleam.run/branding/).
