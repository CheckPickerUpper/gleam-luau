<div align="center">

<img src="assets/readme-mascot.png" alt="Lucy the starfish inside a royal-blue Luau crescent moon" width="216" height="144">

# gleam-luau

**Write Roblox games in Gleam, and catch missed cases, unchecked nils and unhandled errors when you build instead of when players hit them.**

gleam-luau compiles [Gleam](https://gleam.run/), a small typed language, into Luau ModuleScripts that Rojo syncs into Roblox Studio.

<p>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/stargazers"><img src="https://img.shields.io/github/stars/CheckPickerUpper/gleam-luau?style=flat-square&amp;logo=github&amp;color=2D0A65" alt="GitHub stars"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/commits/main"><img src="https://img.shields.io/github/last-commit/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=3B62F0" alt="Last commit"></a>
  <a href="https://github.com/CheckPickerUpper/gleam-luau/issues"><img src="https://img.shields.io/github/issues/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FF7397" alt="Open issues"></a>
  <a href="https://gleam.run/"><img src="https://img.shields.io/badge/Gleam-1.19.2%2B-FFAFF3?style=flat-square&amp;logo=gleam&amp;logoColor=2D0A65" alt="Gleam 1.19.2+"></a>
  <a href="https://luau.org/"><img src="https://img.shields.io/badge/Target-Luau%20%2F%20Roblox-00239F?style=flat-square&amp;logo=luau&amp;logoColor=FFFFFF" alt="Luau / Roblox target"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/CheckPickerUpper/gleam-luau?style=flat-square&amp;color=FFCA28" alt="MIT license"></a>
</p>

[Install](#install) · [What the compiler catches](#what-the-compiler-catches) · [Compared with roblox-ts](#compared-with-roblox-ts) · [Using it with roblox-ts](#using-it-with-roblox-ts) · [Guides](#guides)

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

To call Roblox's API, add the `gleam_roblox` package from this repository to your `gleam.toml` as a path dependency. It isn't on Hex yet.

## What the compiler catches

Add a `Dragon` to your enemies, forget to give it a reward, and the build stops:

```gleam
pub type Enemy {
  Goblin
  Orc
  Dragon
}

pub fn reward(enemy: Enemy) -> Int {
  case enemy {
    Goblin -> 10
    Orc -> 25
  }
}
```

```text
error: Inexhaustive patterns
   ┌─ src/game.gleam:8:3
   │
 8 │ ╭   case enemy {
 9 │ │     Goblin -> 10
10 │ │     Orc -> 25
11 │ │   }
   │ ╰───^

The missing patterns are:

    Dragon
```

In Luau, that code would run, and a player who killed a dragon would get no reward. The compiler also refuses these:

- **Using a value that might be missing.** A part that might not exist comes back as an `Option`, and your code has to say what happens when it's absent before it can touch the part. "Attempt to index nil" can't come from a check you forgot.
- **Ignoring a failure.** A call that can fail returns a `Result` that you have to handle. Gleam has no exceptions, so there's no `pcall` to forget.
- **Passing the wrong kind of object.** A function that moves a `BasePart` accepts a `Part` or a `MeshPart` and refuses a `Folder`. To treat a plain `Instance` as a `Part`, you check its class first and get an `Option` back.
- **Pausing where you didn't expect it.** `task.wait` and `WaitForChild` only compile inside a task you started or at the top of a script, so a helper function can't stall the code that called it.

Two more things happen when the game runs:

- When a script loads a module that hasn't arrived from the server yet, it waits for it. If the module is still missing after 10 seconds, the error names its path.
- Roblox functions that return lists, such as `GetChildren`, hand back Roblox's own table without copying it, so calling them every frame costs no extra memory.

The generated Luau runs at the same speed as Luau written by hand: mapping over a 1,000-item list took 62.0 µs against 61.8 µs for the hand-written version, measured in Lune, a standalone Luau runtime.

## Compared with roblox-ts

[roblox-ts](https://roblox-ts.com/) compiles TypeScript to Luau, and games such as BedWars are built with it. It checks more than plain Luau does. These are the cases where the two differ:

| | gleam-luau | roblox-ts |
| --- | --- | --- |
| A `case` or `switch` that misses a variant | Refused by the compiler | Compiles, unless you add a `never` check by hand |
| A value that may be missing | `Option`, which must be checked | `undefined`, checked in strict mode, skipped with `!` |
| A call that can fail | Returns a `Result` | Throws, and nothing forces a `try` |
| Ways around the type checker | None in Gleam code | `as any`, `!`, `@ts-ignore` |
| Calling `task.wait` from a helper | Refused unless the caller is a task | Compiles |
| Packages | Gleam packages from Hex, if they don't call JavaScript | The `@rbxts` packages on npm |

Pick roblox-ts instead when you need an `@rbxts` package that has no Gleam equivalent, when your team only writes TypeScript, or when you want a tool that large released games already depend on (gleam-luau is before `1.0.0`). You don't have to choose for the whole game: the two can call each other, so you can move one module at a time.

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

## Why gleam-luau

Luau suits Roblox because it is small: there are few rules to learn, and you can make something work quickly. Gleam is small in the same way. It has one way to make a decision, one way to describe your data, no classes and no nil, and when you make a mistake its error message says in plain words what is missing and where, as the Dragon example above shows.

A lot of people making Roblox games are young and learning to program as they go. Gleam keeps the simplicity they get from Luau, and its compiler teaches them habits that experienced programmers follow on purpose: deal with every possibility, check that something exists before using it, and decide what happens when something goes wrong. They learn those habits by building their game, one error message at a time.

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
