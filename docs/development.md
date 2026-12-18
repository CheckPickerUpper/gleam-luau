# Development

## Single-module compiler

`gleam_luau::compile_module` checks one Gleam source module and returns Luau
source for a ModuleScript. Function bodies support local bindings, expressions
evaluated in order, and anonymous functions that capture local values.
Expressions can reference bindings, call functions or concatenate strings.
Pipelines evaluate each stage once, in order. Function captures accept the
value supplied for `_`. A `use` statement passes the rest of its block to the
call as a callback, with names or discards for callback parameters.
The supported literals are strings, booleans, safe integers, floats and
`Nil`. Integer expressions support `+`, `-`, `*`, `/`, `%`, `<`, `<=`,
`>`, `>=` and unary `-`. Integer division truncates toward zero, and the
remainder has the dividend's sign. Float expressions support `+.`, `-.`,
`*.`, `/.`, `<.`, `<=.`, `>.` and `>=.`. Division and remainder evaluate
both operands in order and return positive zero for either signed-zero
divisor. Boolean expressions support short-circuit `&&` and `||`, and
negation with `!`.
The Luau module returns a table of public functions and constants. Failures
include the Gleam diagnostic or the source span of the construct that
prevented emission.

## Compiling multiple Gleam modules

`gleam_luau::compile_modules` type-checks the supplied sources as one Gleam
package. Modules may import functions and constants from other supplied modules
using qualified names or unqualified imports. Put the output for
`game/player` at `game/player.luau` under a common root so relative `require`
paths resolve.

## Module constants

Each Gleam `const` initializer runs when its ModuleScript loads. Local reads
and imports reuse the stored value, including compound presets made from
tuples, lists, or custom types. The checkpoint example uses constants for
its sample name, position, and size.

## Traversing a list

The backend emits Gleam list literals and list spreads as linked lists. It
uses Gleam's checked `case` branches for list shapes such as `[]`,
`[first, second]`, and `[first, ..rest]`. A direct call to the current
function in tail position becomes a Luau `while` loop, including when the
call is the last stage of a tail-position pipeline. Each iteration gets its
own parameter bindings so callbacks keep the values they capture.

## Matching custom types

A custom type value is a Luau table. Its `Variant` key holds the variant's
name as a string, such as `"Cooldown"`, and each labelled field is stored under
its label. An unlabelled field has no name in Gleam, so it is stored at its
one-based position among the variant's fields, as `Some(x)` stores `x` at
`[1]`. `Cooldown(seconds: 2.5, label: "recovering")` becomes
`{ Variant = "Cooldown", seconds = 2.5, label = "recovering" }`. Every Gleam
label starts with a lowercase letter, so no label can be `Variant`, and a
numbered key can never equal a label. The emitted `case` compares `Variant`
with the variant's name before binding those fields, so reordering a type's
variants does not change what a value means.
When Gleam proves a `let` record pattern always matches, the emitted code
evaluates the right-hand side once and binds the fields directly.
Gleam's `Bool` and `Nil` use Luau primitives. An optional value with a `Nil`
payload stays distinct from an absent value.

## Case guards

A guard runs after its pattern matches. When the guard evaluates to `False`,
the generated Luau continues with the remaining clauses. Pattern bindings
stay scoped to the selected branch. Guards can read record fields and tuple
slots.

A `case` assigned directly by `let` writes the chosen branch's result into
a reusable local in the Luau function. The new Gleam binding enters scope
after the case finishes.

## Tuples

Tuples passed as values use one Luau table with fixed positions. `let`,
`case`, and tuple indexing read those positions, including `Nil` slots.
A `let` that unpacks a tuple literal without binding the whole tuple places
the outer tuple's elements directly into locals.

## Bit arrays

`BitArray` literals, module constants, and pattern matches compile to Luau
tables backed by Luau's native `buffer` library. Both byte-aligned and
unaligned bit segments work, including big- and little-endian integer and float
segments, UTF-8 string segments, and size expressions. `gleam/bit_array` and
`gleam/bytes_tree` operate on the same `buffer` representation.

## Value equality

`==` and `!=` compare tuple positions, list elements in order, and custom type
variants and their fields. Guards use the same comparison. The generated
module builds compound guard literals at load time and reuses them on each
check. List tails are compared in a loop within one Luau stack frame.

## Compiling a project with Hex dependencies

Run `gleam deps download` in the Gleam project, then pass that directory to
`gleam_luau::compile_project`. It reads `gleam.toml`, `manifest.toml` and the
sources installed by Gleam. Gleam checks the production dependency graph. The
Luau backend emits all project modules and the dependency functions and
constants they reference, including private definitions needed by those
values. Functions with an Erlang external and a Gleam body use that body when
there is no JavaScript external. Write all generated files under a common
root, using the returned module names as paths and adding `.luau`.

The integration test calls `gleam/function.identity` from `gleam_stdlib` 1.1.0
in a Luau VM. It uses the package's published source files and license under
`tests/fixtures/gleam/hex_identity/gleam_stdlib/` so the test runs offline.
The same call passes with the full package downloaded from Hex.

With `gleam_stdlib` 1.1.0, stock Gleam 1.19.2 on Node and generated Luau on
Lune 0.10.5 ran the same `list.map` and `list.filter` pipeline. Both prefixed
the names `Oak`, `Ash`, `Oak`, `Elm`, and `Ash` with `Part `, then visited
them in order and returned `Part Oak`, `Part Oak`, and `Part Elm`.

Mapping a prebuilt 1,000-element linked list in Lune took a median of
62.0 µs per call for generated Luau and 61.8 µs for handwritten Luau. Both
used the same callback and built a reversed result before restoring its
order. Seven samples of 100 calls per implementation ranged from 61.1 to
73.2 µs and 58.7 to 63.7 µs per call, respectively.

## Calling an existing ModuleScript

Use a typed external declaration to call a named function in a ModuleScript
written in Luau or built by roblox-ts.

```gleam
@external(javascript, "roblox:./Inventory", "itemName")
fn item_name(slot: String) -> String

pub fn describe_item(slot: String) -> String {
  item_name(slot) <> "!"
}
```

Place the generated ModuleScript alongside `Inventory` in the Rojo project.
`Inventory` returns a table with an `itemName` function that accepts and
returns a string. Gleam checks calls against the declared signature. The
existing ModuleScript's implementation must match that signature.

The `javascript` target lets the upstream Gleam checker read the declaration.
The `roblox:` prefix marks the remaining path as a Roblox module reference.

The default compiler functions emit string paths for both Gleam imports and
Roblox bindings, such as `require("./Inventory")`. Native bindings can use
relative paths or aliases understood by the loader.

For a loader that takes ModuleScript instances, pass
`LuauRequireStyle::ModuleScript` to `compile_module_with_require_style`,
`compile_modules_with_require_style` or `compile_project_with_require_style`.
Gleam imports use the same common output root. For native bindings, `./`
starts at `script.Parent`, `../` moves up one more level, `@self/` starts at
`script` and `@game/` starts at `game`. The generated code waits up to 10
seconds for each child with `WaitForChild`, because on a client the module can run before the
modules it requires have replicated. If a child is still missing after 10 seconds,
the `require` fails with an error message that includes the whole path and
that child, so
`./Inventory` emits:

```luau
require(script.Parent:WaitForChild("Inventory", 10) or error("gleam-luau: script.Parent/Inventory is missing Inventory after 10 seconds"))
```

## What the build checks in runtime Luau files

The build reads every `require` in the `.luau` files it copies from runtime
folders and resolves each one to the module its path refers to. If the build cannot
resolve a `require`, it fails and prints the line and the reason. That includes a path
held in a variable, built from strings, or looked up with a key only known
when the module runs, and code that calls the module loader through
`getfenv`, `setfenv`, `loadstring` or `debug`. Write the path inline, as
`require("./Signal")` or `require(script.Parent:FindFirstChild("Signal"))`.

A `require` whose path is outside the output folder builds with a warning,
because the build cannot check whether the module exists. That covers a path
with `..` steps above the output folder, a `game:GetService(...)` path, and an
`@alias` path.

The paths are only correct if the instances in them stay where Rojo put
them. The build fails on code that renames, moves or removes instances on a
chain written directly from `script`, `game`, `workspace` or `stats()`: setting
`Parent` or `Name`, calling `Destroy`, `Remove`, `ClearAllChildren` or
`BreakJoints`, passing an instance to the Debris service, and the `Humanoid`
and `Player` methods that move or remove instances. Copies made with
`:Clone()` and instances made with `Instance.new` may be changed freely.

The build reads each chain as written and does not follow values copied into
variables, loop variables, function arguments or tables. A file that writes
`local w = workspace` and then calls `w:Destroy()` still builds. roblox-ts
does not check moves or removals at all.

## Shared runtime and register limits

Multi-module and project builds collect the runtime helpers used across the
compiled modules (`gleam_equal`, `gleam_echo`, division helpers, `BitArray`
helpers, and Roblox marshalling helpers) and emit them once into a shared root
`gleam_runtime.luau` file. Standalone `compile_module` output inlines only the
helpers that module uses.

To keep generated Luau within Luau's per-function limits of 200 local variables
and 255 registers, the emitter tracks active locals per function frame and
outlines any `case` expression or branch that would exceed safe headroom into a
module-level helper in `gleam_outlined` while keeping normal functions inline
and self-tail-recursive loops in their `while true do` frame.

## Dependencies

The Rust compiler is pinned in `rust-toolchain.toml`. Cargo pins `gleam-core`,
`gleam-format`, and `src-span` to the same official Gleam release tag. Gleam's
package compiler orders imports and type-checks in JavaScript mode. The Luau
backend emits code from the checked syntax trees.

Use Gleam's package commands for Hex dependencies and Rojo for Studio
synchronization. Keep those responsibilities with the existing tools.

## Checks

Run Rust verification from the repository root:

```sh
cargo clippy --workspace --all-targets --all-features
cargo fmt --check
cargo test --locked --test compiler
```

Run Gleam commands from `packages/gleam_roblox/`:

```sh
gleam build --target javascript --warnings-as-errors
gleam format --check src
```

The JavaScript target checks the package with upstream Gleam. The Rust tests
execute compiler output in a Luau VM. The Studio examples exercise calls
into the Roblox engine.

## Building a Roblox project

Run `gleam deps download` in the Gleam project directory, then compile it to
Luau with the `gleam-luau` binary:

```sh
gleam-luau build --project .
```

From the repository root, invoke the binary through Cargo:

```sh
cargo run --bin gleam-luau -- build --project examples/checkpoint
```

`gleam-luau build` reads `default.project.json` or `studio.project.json` to
find the Rojo output directory and falls back to `build/luau/` when no Rojo
file maps a directory. Beside each compiled root-package `.luau` module, it
writes a sibling `.d.ts` declaration file derived from the checked Gleam
exports so `roblox-ts` projects can import Gleam modules with static types.
Pass `--out <dir>` or `--rojo <file>` to choose the output path explicitly,
`--clean` to delete stale `.luau` and `.d.ts` files before writing, and
`--require-style string-path` when targeting Lune instead of Roblox
`ModuleScript` requires. Roblox intrinsics lower directly to Luau syntax inside
the emitted modules.

Run `gleam-luau watch --project .` alongside `rojo serve` to rebuild when
`.gleam` sources, `gleam.toml`, `manifest.toml`, or Rojo config files change.
`watch` accepts the same build flags plus `--debounce-ms <ms>` (default `100`).

Run `gleam-luau test --project .` to compile `src/` and `test/` and run every
public `*_test` function in the embedded Luau VM. Pass `--filter <substring>`
to run only tests whose `<module>.<function>` name contains that substring.

## Roblox foundations

[docs/roblox-foundations.md](roblox-foundations.md) documents the three
foundations behind `gleam_roblox` and `gleam-luau`: phantom-type class
inheritance with `ClassToken` narrowing, direct compiler lowering of Roblox
intrinsics, and `Store` plus `Yield` boundaries for events and coroutines.

To regenerate `gleam_roblox` bindings from a Roblox `Full-API-Dump.json`, run:

```sh
cargo run --bin gleam-luau -- generate-roblox \
  --dump path/to/Full-API-Dump.json \
  --out packages/gleam_roblox/src \
  --clean
```

`examples/roblox_foundations_proof/` exercises phantom inheritance across
`Part`, `SpawnLocation`, and `MeshPart`, runtime `IsA` narrowing, `Store`
updates from `ChildAdded` with `Connection` disconnect, and `Yield` gating
across `task.spawn`, `task.delay`, `task.wait`, and `wait_for_child_as`. Run
`gleam deps download` in `examples/roblox_foundations_proof/` and build its
Luau modules with `gleam-luau build --project .` (or
`cargo run --bin gleam-luau -- build --project examples/roblox_foundations_proof`
from the repository root). Then package the model with Rojo, insert it into
`ServerStorage` in Roblox Studio, and run `roblox_foundations_proof.test.luau`:

```sh
rojo build studio.project.json --output build/roblox_foundations_proof.rbxm
```

## Roblox Part and name-change event

The `gleam_roblox` package can create and rename a `Part`, listen for its
`Name` to change, and disconnect a listener. Gleam handles the event in a
closure that receives the current name. The `Part` and `Connection` types
refer to the Roblox objects directly.

To run the Studio proof, run `gleam deps download` in
`examples/part_name_event/` and build its Luau modules with
`gleam-luau build --project .` (or
`cargo run --bin gleam-luau -- build --project examples/part_name_event` from
the repository root). Package the model with Rojo, insert it into
`ServerStorage` in Roblox Studio, and run `part_name_event.test.luau`:

```sh
rojo build studio.project.json --output build/part_name_event.rbxm
```

The test checks the instance class, the new name, the message sent by the
Gleam listener, and whether Roblox disconnected it.

## Creating Parts from a list

The `examples/parts_from_list/` project creates and names a Part for each
entry in a Gleam list. It sets each Part's Size to `(2.5, 1.5, 3.25)` studs
and places its center at Y `0.75` and Z `-0.5`. The first Part starts at
X `0.25`, and each subsequent center is `3.25` studs farther along X,
leaving a `0.75`-stud gap. The example passes the Parts to the caller in list
order. The Studio test checks all 12 instances and names.

Run `gleam deps download` in `examples/parts_from_list/` and build its Luau
modules with `gleam-luau build --project .` (or
`cargo run --bin gleam-luau -- build --project examples/parts_from_list` from
the repository root). Package the model with Rojo, insert it into
`ServerStorage` in Roblox Studio, and run `parts_from_list.test.luau`:

```sh
rojo build studio.project.json --output build/parts_from_list.rbxm
```

## Finding a child Part

`roblox/instances/instance.find_first_child_as` looks up the first direct child with the
given name and checks `IsA` against a `ClassToken` such as `part.class()`. It
returns `Some(part)` when the child matches `Part` or a `Part` subclass, and
`None` for a missing child or a different class. The compiler lowers the call
directly to `FindFirstChild` and `IsA` and constructs the standard library's
`Option` value inline.

`examples/optional_part/` renames the Part in the `Some` branch. Run
`gleam deps download` in `examples/optional_part/` and build its Luau modules
with `gleam-luau build --project .` (or
`cargo run --bin gleam-luau -- build --project examples/optional_part` from
the repository root). Package the model with Rojo, insert it into
`ServerStorage` in Roblox Studio, and run `optional_part.test.luau`:

```sh
rojo build studio.project.json --output build/optional_part.rbxm
```

The test checks the renamed Part, a missing name, and a sibling Folder.

Source examples belong in `examples/`. Small language fixtures and their
expected Luau output belong in `tests/fixtures/`.

## Playing the checkpoint sample

Run `gleam deps download` in `examples/checkpoint/` and build its Luau modules
with `gleam-luau build --project .` (or
`cargo run --bin gleam-luau -- build --project examples/checkpoint` from the
repository root). `gleam-luau build` reads `studio.project.json`, emits
`ModuleScript` requires, and writes the modules to `build/luau/`.

From the example directory, build the place with Rojo.

```sh
rojo build studio.project.json --output build/checkpoint.rbxlx
```

Open the place in Studio and start Play. The server script starts the sample
course. Jump across the pads, then reset the character to respawn at the last
checkpoint you touched.

From a server script, use `checkpoint.start` to place your own home and progress
pads. Pass the returned run to `checkpoint.stop` to stop tracking new players
and touches while keeping the placed pads and each player's selected spawn.

For a standalone Part with a touch callback, call `checkpoint.install_sample`.
Its callback takes the touching `BasePart` and checkpoint name. Pass the returned
checkpoint to `checkpoint.stop_listening` to disconnect the callback.

## Calling Gleam from roblox-ts

`examples/rbxts_interop/` shows a strict `roblox-ts` project importing compiled
Gleam modules through their generated `.d.ts` declarations. The Gleam module
exports a constant, a custom type (`PlayerStatus`), `Option`, `Result`, `List`,
tuples, `BitArray` encoding and decoding, and `gleam_roblox` math and `Part`
mutations. The TypeScript consumer in `ts/src/consumer.ts` narrows variants on
their `Variant` name with exhaustive `switch` statements, reads labelled fields
by label (`status.score`) and the unlabelled payload of `Option` and `Result`
at `[1]`, iterates over `GleamList`, and passes live Roblox `Part` and `Vector3` values
into Gleam.

From `examples/rbxts_interop/`, run the pure Gleam test suite in the embedded
Luau VM:

```sh
gleam deps download
cargo run --manifest-path ../../Cargo.toml --bin gleam-luau -- test --project .
```

Install the TypeScript dependencies under `ts/`, build the Gleam modules and
`.d.ts` declarations into `ts/src/gleam`, compile TypeScript with `rbxtsc`,
package the Studio fixture with Rojo, insert it into `ServerStorage` in Roblox
Studio, and run `rbxts_interop.test.luau`:

```sh
(cd ts && npm install)
cargo run --manifest-path ../../Cargo.toml --bin gleam-luau -- build \
  --project . --out ts/src/gleam --clean
(cd ts && npx rbxtsc)
rojo build studio.project.json --output build/rbxts_interop.rbxm
```

The Studio script asserts all 13 fields returned by `consumer.runInteropProof`
and verifies that `Part.Position`, `Part.CFrame.LookVector`, and `Part.Color`
were updated in place.
