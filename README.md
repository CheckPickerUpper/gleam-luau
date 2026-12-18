<div align="center">

<img src="assets/readme-mascot.png" alt="Lucy the starfish inside a royal-blue Luau crescent moon" width="216" height="144">

# gleam-luau

**A compiler from [Gleam](https://gleam.run/) to Luau, with the Roblox API typed class by class.**

gleam-luau turns a Gleam project into Luau ModuleScripts that Rojo syncs into Roblox Studio.

<p>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/stargazers"><img src="https://img.shields.io/github/stars/CheckPickerUpper/gleam-luau?style=flat-square&amp;logo=github&amp;color=2D0A65" alt="GitHub stars"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/commits/main"><img src="https://img.shields.io/github/last-commit/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=3B62F0" alt="Last commit"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/issues"><img src="https://img.shields.io/github/issues/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FF7397" alt="Open issues"></a>
  <a href="https://gleam.run/"><img src="https://img.shields.io/badge/Gleam-1.19.2%2B-FFAFF3?style=flat-square&amp;logo=gleam&amp;logoColor=2D0A65" alt="Gleam 1.19.2+"></a>
  <a href="https://luau.org/"><img src="https://img.shields.io/badge/Target-Luau%20%2F%20Roblox-00239F?style=flat-square&amp;logo=luau&amp;logoColor=FFFFFF" alt="Luau / Roblox target"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FFCA28" alt="MIT license"></a>
</p>

[Install](#install) · [The Roblox API](#the-roblox-api) · [Waiting and yielding](#waiting-and-yielding) · [Generated Luau](#generated-luau) · [Using it with roblox-ts](#using-it-with-roblox-ts) · [Guides](#guides)

</div>

## Install

You need Rust, Gleam 1.19.2 or newer, and Rojo 7 to sync into Studio.

```sh
cargo install --locked --git https://github.com/CheckPickerUpper/gleam-luau
```

Then, in a Gleam project whose `gleam.toml` sets `target = "javascript"`:

```sh
gleam deps download
gleam-luau build --project .   # writes the Luau files into your Rojo folder
gleam-luau watch --project .   # rebuilds every time you save
gleam-luau test --project .    # runs your *_test functions
```

To call Roblox's API, add the `gleam_roblox` package from this repository to your `gleam.toml` as a path dependency. It isn't on Hex yet. Other Gleam packages from Hex work if they don't call JavaScript.

## The Roblox API

`gleam_roblox` is generated from Roblox's API dump. Each class is a type that carries its parent classes, so a function written for `BasePart` takes a `Part` or a `MeshPart`, and a `Folder` is a type error:

```gleam
let door = part.new()
base_part.set_transparency(door, value: 0.5)

let props = folder.new()
base_part.set_transparency(props, value: 0.5)
// error: a Folder is not a BasePart
```

When you only have a plain `Instance`, such as a child you looked up by name, `instance.narrow(child, part.class())` checks its class with `IsA` and gives back `Some(part)` or `None`.

## Waiting and yielding

Functions that pause, such as `task.wait`, take a `Yield` value as their first argument. You get one inside a task you start with `task.spawn`, or as a parameter of a script's entry point:

```gleam
task.spawn(fn(yield) {
  task.wait(yield, seconds: 2.0)
  base_part.set_transparency(door, value: 1.0)
})
```

A helper function that has no `yield` parameter can't call `task.wait`, so it can't stall the code that called it. The `Yield` argument is removed from the generated Luau, so the check costs nothing at runtime.

## Generated Luau

When a script loads a module that hasn't arrived from the server yet, it waits for it. If the module is still missing after 10 seconds, the error names its path.

Roblox functions that return lists, such as `GetChildren`, hand back Roblox's own table without copying it.

The generated Luau runs at the same speed as Luau written by hand: mapping over a 1,000-item list took 62.0 µs against 61.8 µs for the hand-written version, measured in Lune, a standalone Luau runtime.

## Using it with roblox-ts

Every Gleam module comes with a TypeScript type file, so roblox-ts code imports it like any other module:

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

TypeScript checks the rank by its name, so this code still works if you reorder `Bronze` and `Gold` in Gleam.

Gleam can call an existing Luau or roblox-ts module too:

```gleam
@external(javascript, "roblox:./Inventory", "itemName")
pub fn item_name(slot: String) -> String
```

## Guides

| I want to... | Guide |
| --- | --- |
| Build a Gleam project and sync it into Studio with Rojo | [Building a Roblox project](docs/development.md#building-a-roblox-project) |
| Use Roblox classes, events and waiting | [Roblox foundations](docs/roblox-foundations.md) |
| Call an existing Luau module from Gleam | [Calling an existing ModuleScript](docs/development.md#calling-an-existing-modulescript) |
| Call Gleam from roblox-ts | [Calling Gleam from roblox-ts](docs/development.md#calling-gleam-from-roblox-ts) |
| Read working projects | [Examples](examples/) |
| See how the compiler works inside | [Architecture](docs/architecture.md) |
| Contribute, or regenerate the Roblox API package | [Contributing](CONTRIBUTING.md) |
| See what changed between versions | [Changelog](CHANGELOG.md) |

## Versions

gleam-luau is at `0.1.0`. Until `1.0.0`, a release that bumps the middle number can change commands or generated code you rely on, and a release that bumps the last number only fixes bugs.

## License

[MIT](LICENSE). The header illustration adapts [Lucy, Gleam's starfish mascot](https://gleam.run/branding/).
