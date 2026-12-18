<div align="center">

<img src="assets/readme-mascot.png" alt="Lucy the starfish inside a royal-blue Luau crescent moon" width="216" height="144">

# gleam-luau

**Write Roblox games in Gleam. Bugs fail the build, not the game.**

gleam-luau compiles Gleam to plain Luau ModuleScripts for Roblox. A switch that misses a case, a forgotten `nil` or an error nobody handles stops the build, and the code that comes out runs as fast as hand-written Luau.

<p>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/stargazers"><img src="https://img.shields.io/github/stars/CheckPickerUpper/gleam-luau?style=flat-square&amp;logo=github&amp;color=2D0A65" alt="GitHub stars"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/commits/main"><img src="https://img.shields.io/github/last-commit/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=3B62F0" alt="Last commit"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/issues"><img src="https://img.shields.io/github/issues/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FF7397" alt="Open issues"></a>
  <a href="https://gleam.run/"><img src="https://img.shields.io/badge/Gleam-1.19.2%2B-FFAFF3?style=flat-square&amp;logo=gleam&amp;logoColor=2D0A65" alt="Gleam 1.19.2+"></a>
  <a href="https://luau.org/"><img src="https://img.shields.io/badge/Target-Luau%20%2F%20Roblox-00239F?style=flat-square&amp;logo=luau&amp;logoColor=FFFFFF" alt="Luau / Roblox target"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FFCA28" alt="MIT license"></a>
</p>

[Why gleam-luau](#why-gleam-luau) · [Compared with roblox-ts](#compared-with-roblox-ts) · [Example](#example) · [Quick start](#quick-start) · [roblox-ts interop](#roblox-ts-interop) · [Guides](#guides)

</div>

## Why gleam-luau

In Luau and roblox-ts, a switch that misses a case, a value you forgot could be `nil`, or an error nobody catches shows up as a bug while players are in the game. Luau's type checker lets `any` and unchecked `nil` through, and roblox-ts allows `as any`, `!`, exceptions and switches that skip cases. Gleam has none of these: every `case` must cover every variant, a value that may be missing is an `Option`, and a call that can fail returns a `Result`, so the compiler refuses the bug before you open Studio.

The generated Luau is ordinary tables and functions, with Roblox calls written inline, so it runs as fast as Luau written by hand: 62.0 µs against 61.8 µs for a 1,000-element list `map` in Lune 0.10.5.

On top of Gleam's checks, the Roblox bindings add:

- Yielding APIs (`task.wait`, `WaitForChild`) require a `Yield` token, which the compiler erases from the generated Luau, from `task.spawn`, `task.defer`, `task.delay`, or a top-level script parameter, so pure functions and `Store` reducers fail type checking if they try to yield.
- Roblox classes nest phantom types (`Instance(PVInstance(BasePart(Part(Exact))))`), so `BasePart` functions accept `Part` and `MeshPart`, while `instance.narrow` checks `IsA` at runtime and returns `Option`.
- `Store(state)` commits each immutable update synchronously before returning or running post-commit effects and rejects re-entrant or yielding reducers at runtime.
- Roblox functions that return an array, such as `instance.get_children`, return the table Roblox created, frozen, as an `Array`, so a call made every frame allocates no Gleam list.
- Generated `require` calls wait for each `ModuleScript` to replicate, and after 10 seconds raise an error naming the missing path.

## Compared with roblox-ts

| | gleam-luau | roblox-ts |
| --- | --- | --- |
| A `case` or `switch` that misses a variant | Refused by the compiler | Compiles, unless you add a `never` check by hand |
| A value that may be missing | `Option`, which must be checked | `undefined`, checked in strict mode, skipped with `!` |
| A call that can fail | Returns a `Result` | Throws, and nothing forces a `try` |
| Ways around the type checker | None in Gleam code | `as any`, `!`, `@ts-ignore` |
| Calling a yielding API from a pure function | Refused: it needs a `Yield` token | Compiles |
| Packages | Pure Gleam packages from Hex | The `@rbxts` packages on npm |
| Calling the other side | Writes `.d.ts` files so roblox-ts imports Gleam modules | Calls Gleam modules through those files |

### When to pick roblox-ts instead

- You need a library from the `@rbxts` packages and no Gleam equivalent exists. A Gleam package that relies on JavaScript functions needs a Luau file for each of them before it runs on Roblox.
- You want a tool already behind large released games. roblox-ts runs games such as BedWars, and gleam-luau is before `1.0.0`.
- Your team writes TypeScript and doesn't want to learn Gleam. You can also keep roblox-ts and move single modules to Gleam, since each side can call the other.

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

The `.d.ts` types each variant by its name in the `Variant` key and each labelled field by its label, so TypeScript narrows on `rank.Variant` and reads `rank.points`. This code stays correct if `Bronze` and `Gold` swap places in the Gleam type.

Calling existing Luau or `roblox-ts` code from Gleam: bind the `ModuleScript` with a `roblox:` external.

```gleam
@external(javascript, "roblox:./Inventory", "itemName")
pub fn item_name(slot: String) -> String
```

## Guides

| I want to... | Guide |
| --- | --- |
| Build a Gleam project and sync it into Studio with Rojo | [Building a Roblox project](docs/development.md#building-a-roblox-project) |
| Use Roblox classes, narrow an `Instance`, listen to events and yield | [Roblox foundations](docs/roblox-foundations.md) |
| Call an existing Luau `ModuleScript` from Gleam | [Calling an existing ModuleScript](docs/development.md#calling-an-existing-modulescript) |
| Call Gleam from roblox-ts | [Calling Gleam from roblox-ts](docs/development.md#calling-gleam-from-roblox-ts) |
| See what the build checks in hand-written runtime Luau | [Runtime Luau checks](docs/development.md#what-the-build-checks-in-runtime-luau-files) |
| Read working projects | [Examples](examples/) |
| Understand how the compiler is built | [Architecture](docs/architecture.md) |
| Build, test and contribute to this repository | [Contributing](CONTRIBUTING.md) |
| See what changed between versions | [Changelog](CHANGELOG.md) |

## Versioning

The project follows Semantic Versioning. Before `1.0.0`, a `0.y.0` release may change CLI flags, the emitted Luau layout, `.d.ts` shapes or `gleam_roblox` signatures, and a `0.y.z` release only fixes bugs. From `1.0.0`, a breaking change bumps the major version.

## License

[MIT](LICENSE). The header illustration adapts [Lucy, Gleam's starfish mascot](https://gleam.run/branding/).
