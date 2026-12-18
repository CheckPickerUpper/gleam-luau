<div align="center">

<img src="assets/readme-mascot.png" alt="Lucy the starfish inside a royal-blue Luau crescent moon" width="216" height="144">

# gleam-luau

**Compile Gleam directly to Roblox Luau ModuleScripts.**

<p>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/stargazers"><img src="https://img.shields.io/github/stars/CheckPickerUpper/gleam-luau?style=flat-square&amp;logo=github&amp;color=2D0A65" alt="GitHub stars"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/commits/main"><img src="https://img.shields.io/github/last-commit/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=3B62F0" alt="Last commit"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/issues"><img src="https://img.shields.io/github/issues/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FF7397" alt="Open issues"></a>
  <a href="https://gleam.run/"><img src="https://img.shields.io/badge/Gleam-1.19.2%2B-FFAFF3?style=flat-square&amp;logo=gleam&amp;logoColor=2D0A65" alt="Gleam 1.19.2+"></a>
  <a href="https://luau.org/"><img src="https://img.shields.io/badge/Target-Luau%20%2F%20Roblox-00239F?style=flat-square&amp;logo=luau&amp;logoColor=FFFFFF" alt="Luau / Roblox target"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FFCA28" alt="MIT license"></a>
</p>

[Why gleam-luau](#why-gleam-luau) · [Example](#example) · [Quick start](#quick-start) · [roblox-ts interop](#roblox-ts-interop) · [Docs](#docs)

</div>

## Why gleam-luau

Luau's gradual type checker allows `any` and unchecked `nil`, and `roblox-ts` allows `as any`, `!`, exceptions, and non-exhaustive switches. Gleam omits those escape hatches: every `case` covers all variants, absent values use `Option`, and failures use `Result`.

An earlier project, [luau-rs](https://github.com/CheckPickerUpper/luau-rs), compiled Rust through WebAssembly into Luau, which forced struct reads into a linear byte buffer and Roblox `Instance` calls through a handle table. `gleam-luau` compiles Gleam straight to Luau tables, functions, native `buffer` for `BitArray`, and inline Roblox expressions (62.0 µs vs 61.8 µs handwritten on a 1,000-element list `map` in Lune 0.10.5).

- Yielding APIs (`task.wait`, `WaitForChild`) require a zero-cost `Yield` token from `task.spawn`, `task.defer`, `task.delay`, or a top-level script parameter, so pure functions and `Store` reducers fail type checking if they try to yield.
- Roblox classes nest phantom types (`Instance(PVInstance(BasePart(Part(Exact))))`), so `BasePart` functions accept `Part` and `MeshPart`, while `instance.narrow` checks `IsA` at runtime and returns `Option`.
- `Store(state)` commits each immutable update synchronously before returning or running post-commit effects and rejects re-entrant or yielding reducers at runtime.

## Example

You write Gleam:

```gleam
// src/surface.gleam
pub fn configure_surface(
  surface: Instance(PVInstance(BasePart(sub))),
  name: String,
  container: Instance(Folder(folder_sub)),
) -> String {
  instance.set_name(surface, value: name)
  base_part.set_anchored(surface, value: True)
  base_part.set_size(surface, value: vector3.new(x: 4.0, y: 1.0, z: 4.0))
  base_part.set_material(surface, value: material.neon())
  base_part.set_color(surface, value: color3.from_rgb(red: 255, green: 120, blue: 40))
  instance.set_parent(surface, value: Some(container))
  instance.name(surface)
}
```

`gleam-luau` generates this Luau (zero wrapper `ModuleScript` files):

```lua
-- Generated Luau output
gleam_member_configure_surface = function(gleam_local_surface, gleam_local_name, gleam_local_container)
    gleam_local_surface.Name = gleam_local_name
    gleam_local_surface.Anchored = true
    gleam_local_surface.Size = (Vector3.new(4e0, 1e0, 4e0))
    gleam_local_surface.Material = Enum.Material.Neon
    gleam_local_surface.Color = (Color3.fromRGB(255, 120, 40))
    gleam_local_surface.Parent = gleam_local_container
    return gleam_local_surface.Name
end
```

## Quick start

Requires Rust 1.100.0 (via `rust-toolchain.toml`), Gleam 1.19.2+, and Rojo 7.x for Roblox Studio sync.

```sh
cargo install --locked --git https://github.com/CheckPickerUpper/gleam-luau
```

In a Gleam project with `target = "javascript"` in `gleam.toml` (so `gleam-core` checks `@external(javascript, ...)` bindings):

```sh
gleam deps download
gleam-luau build --project .   # writes .luau and .d.ts into the Rojo output folder (or build/luau/)
gleam-luau watch --project .   # rebuilds on .gleam, manifest, Rojo, or runtime .luau changes
gleam-luau test --project .    # runs public *_test functions in an embedded Luau VM
```

Until `gleam_roblox` is published to Hex, add `packages/gleam_roblox` from a clone of this repository as a path dependency in `gleam.toml` to import the generated Roblox API modules.

To regenerate `packages/gleam_roblox` from a newer Roblox API dump:

```sh
gleam-luau generate-roblox --dump Full-API-Dump.json --out packages/gleam_roblox/src --clean
```

## roblox-ts interop

Calling Gleam from `roblox-ts`: `gleam-luau build` writes a sibling `.d.ts` file beside each root `.luau` `ModuleScript`, so existing TypeScript code imports typed Gleam modules directly.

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
if (rank.Variant === "Gold") {
  print(`Gold: ${rank.points}`);
}
```

Calling existing Luau or `roblox-ts` code from Gleam: bind the `ModuleScript` with a `roblox:` external.

```gleam
@external(javascript, "roblox:./Inventory", "itemName")
pub fn item_name(slot: String) -> String
```

## Docs

- [Architecture](docs/architecture.md)
- [Roblox foundations](docs/roblox-foundations.md)
- [Development guide](docs/development.md)
- [Examples](examples/)
- [Contributing](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)

## Versioning

Semantic Versioning (`0.y.0` may change CLI flags, emitted Luau layout, `.d.ts` shapes, or `gleam_roblox` signatures; `0.y.z` fixes bugs; breaking changes bump the major version starting at `1.0.0`).

## License

[MIT](LICENSE). The header illustration adapts [Lucy, Gleam's starfish mascot](https://gleam.run/branding/).
