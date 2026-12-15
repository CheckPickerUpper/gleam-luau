<div align="center">

  <h1>gleam-luau</h1>

  <p>Gleam-to-Luau compiler and Roblox bindings.</p>

  <p>
    <a href="https://gleam.run/">
      <img src="https://img.shields.io/badge/Gleam-FFAFF3?style=for-the-badge&amp;logo=gleam&amp;logoColor=2D0A65" alt="Gleam">
    </a>
    <a href="https://luau.org/">
      <img src="https://img.shields.io/badge/Luau-2D0A65?style=for-the-badge&amp;logo=luau&amp;logoColor=FFFFFF" alt="Luau">
    </a>
    <a href="https://hex.pm/">
      <img src="https://img.shields.io/badge/Packages-Hex-FFCA28?style=for-the-badge&amp;labelColor=2D0A65" alt="Gleam packages on Hex">
    </a>
    <a href="LICENSE">
      <img src="https://img.shields.io/badge/License-MIT-FF7397?style=for-the-badge&amp;labelColor=2D0A65" alt="MIT license">
    </a>
  </p>

  <p>
    <a href="#install">Install</a>
    &nbsp;&middot;&nbsp;
    <a href="#usage">Usage</a>
    &nbsp;&middot;&nbsp;
    <a href="#roblox-ts-interop">roblox-ts interop</a>
    &nbsp;&middot;&nbsp;
    <a href="#design">Design</a>
    &nbsp;&middot;&nbsp;
    <a href="#license">License</a>
  </p>

</div>

`gleam-luau` compiles Gleam projects directly to Roblox Luau `ModuleScript`
files. It type-checks your code with the upstream Gleam compiler (`gleam-core`),
emits Luau modules with a shared tree-shaken `gleam_runtime.luau` file, ships
Luau runtimes for `gleam_stdlib` (including `BitArray` on native Luau `buffer`),
generates sibling `.d.ts` declarations for `roblox-ts`, and includes the
`gleam_roblox` API bindings package.

## Install

Requirements: Rust (`1.100.0` via `rust-toolchain.toml`), Gleam (`>= 1.19.2`),
and Rojo (`7.x`) for syncing into Roblox Studio.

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

- **Build:** `gleam-luau build --project <dir> [--out <dir>] [--rojo <file>] [--require-style module-script|string-path] [--clean]`
  Reads `default.project.json` or `studio.project.json` to find the Rojo output
  folder (falling back to `build/luau/`), writes `.luau` modules and sibling
  `.d.ts` files for root modules, and emits one shared `gleam_runtime.luau`
  module when runtime helpers are used.
- **Watch:** `gleam-luau watch --project <dir> [--debounce-ms 100]`
  Rebuilds into the Rojo output directory whenever `.gleam`, `gleam.toml`,
  `manifest.toml`, Rojo project files, or runtime `.luau` files change.
- **Test:** `gleam-luau test --project <dir> [--filter <substring>]`
  Compiles `src/` and `test/` and runs every public zero-arity `*_test`
  function in an embedded Luau VM.
- **Generate Roblox bindings:** `gleam-luau generate-roblox --dump Full-API-Dump.json --out packages/gleam_roblox/src --clean`
  Regenerates `gleam_roblox` modules grouped into `roblox/` (core runtime),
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
- [Roblox foundations](docs/roblox-foundations.md) (phantom-type inheritance, direct compiler intrinsics, `Store`, and `Yield`)
- [Development guide](docs/development.md)
- [Examples](examples/) (including `examples/checkpoint`, `examples/roblox_foundations_proof`, and `examples/rbxts_interop`)

## Versioning

`gleam-luau` uses Semantic Versioning. While on `0.x`, minor releases (`0.y.0`)
may change CLI flags, generated Luau layout, `.d.ts` shapes, or `gleam_roblox`
module signatures; patch releases (`0.y.z`) fix bugs without breaking those
surfaces. Starting at `1.0.0`, breaking changes bump the major version.

## License

[MIT](LICENSE).
