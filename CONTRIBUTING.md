# Contributing to gleam-luau

Bug reports, test cases, documentation fixes, and pull requests are welcome.

## Prerequisites

- Rust `1.100.0` (pinned in `rust-toolchain.toml`)
- Gleam `1.19.2` or newer
- Rojo `7.x` (only needed when testing Roblox Studio sync)

## Local checks

Run these checks before opening a pull request:

```sh
cargo fmt --check
cargo clippy --all-targets
cargo test
```

If you change `gleam_roblox` generator code under `src/cli/generate_roblox/`, regenerate the package and verify it builds with warnings denied:

```sh
cargo run -- generate-roblox --dump Full-API-Dump.json --out packages/gleam_roblox/src --clean
(cd packages/gleam_roblox && gleam build --warnings-as-errors)
```

## Pull requests

- Keep each pull request focused on one change.
- Add a focused test covering any compiler bug fix or new lowering behavior.
- Update `docs/` or `README.md` when CLI flags, generated Luau output, or `.d.ts` declarations change.
- For larger design changes (new Roblox intrinsics, type-lowering changes, or breaking CLI changes), open an issue or discussion first.
