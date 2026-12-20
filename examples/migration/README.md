# Compare a Luau game with its Gleam conversion

From the repository root, build the CLI and convert the example. The converter requires a new output directory outside `original`.

```sh
cargo build --locked
cd examples/migration
mkdir -p build
bin=../../target/debug/gleam-luau
"$bin" convert original --out build/converted
"$bin" compare original build/converted/luau --scenario play.luau
"$bin" build --project build/converted --out build/rebuilt \
  --require-style string-path --runtime-dir build/converted/native
"$bin" compare original build/rebuilt --scenario play.luau
```

Read `build/converted/report.json` before interpreting a match.

- **Converted** means the module compiled directly from typed Gleam.
- **Adapted** keeps the public Luau names in an entry module that calls generated Gleam. `runtime_exports` lists any migration runtime operations it uses.
- **Bridged** preserves the original module. A caller must import the generated bindings to exercise translated exports. **Preserved** leaves the whole module in Luau.
- **Blocked** leaves a report without a runnable candidate. An optional argument whose missing case the converter cannot translate is one example.

The two comparisons run the same 16-turn scenario against the initial conversion and the rebuilt project. The driver observes scores, callback arguments, return values and the error for an unknown player. A match covers the paths the driver exercises.

## What converts

The converter can infer simple scalar types from arithmetic and translate scalar branches and loops. A static export table can also expose functions that use annotated scalar options, closed string unions or records with scalar fields. Other forms may use the dynamic converter or stay in Luau. The dynamic path supports generic loops with up to two bindings and keeps the result count for calls that can return several values, including trailing `nil`. A `repeat ... until` loop can stay native.

The typed path can map, filter or fold a scalar array when the loop has no effects outside its result. It accepts `ipairs` over annotated scalar array parameters or dense local scalar arrays. A numeric array loop needs a dense local scalar array and must count from one to its length in steps of one.

When a scalar array crosses the typed adapter, its elements become a Gleam list in iteration order. A list result becomes a fresh Luau array. Those conversions cost time and memory proportional to the number of elements.

The player table returned by `join` is the same one that `hit` updates in place. A caller can hold that reference and see later changes. For a typed export that reads fields from a caller's table, the adapter allocates one callback per declared input field on each call. Each callback reads the caller's table where the original function did, so repeated and conditional reads retain Luau `__index` behavior. A fresh record result becomes a new Luau table.

## Measure a workload

After rebuilding, run this from `examples/migration` on Linux.

```sh
"$bin" compare original build/rebuilt --scenario workload.luau
```

The workload updates 32 players per batch and recreates their tables every 16 batches. Each side runs in a fresh VM with the same seed. After 16 warmup batches, the command reports thread CPU time and per-batch elapsed percentiles over 512 timed batches. A separate 64-batch pass reports Luau heap growth with garbage collection paused, then heap size after a full collection. The command compares checksums from both passes. Heap growth measures bytes held during the pass. The VM deadline guard contributes to the reported time.

For a custom workload, give `compare` a trusted Luau driver that calls `observe(...)` with plain values. Use `advance(seconds)` to move simulated time. Return a function that runs one batch and returns a finite numeric checksum. Keep observations outside that function. The example measures scoring, mutable player updates and score notifications. To measure typed array conversion or field callbacks, call an export that takes or returns an array or reads a caller's table through the typed adapter.

## Measure in Studio

The Studio project loads the candidate from `build/converted/luau`. After conversion, build the place from `examples/migration`.

```sh
rojo build studio.project.json --output build/migration.rbxlx
```

Open the place and start a local server with two clients. Check the Studio output for `Migration proof` after both clients match 16 turns and `Migration load` after each client measures 128 batches per side. The work column times the script. Heartbeat intervals also include scheduling, rendering and other Studio activity.
