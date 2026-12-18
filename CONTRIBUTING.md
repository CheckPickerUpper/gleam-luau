# Contributing to gleam-luau

Bug reports, minimal Gleam reproductions, and questions in GitHub Discussions are always welcome.

## Before opening a pull request

- Small bug fixes and documentation fixes can be opened as a pull request directly.
- Features, CLI flags, Roblox intrinsics, and compiler-lowering changes require an approved issue first so the design is settled before code is written. Unsolicited feature PRs may be closed without review.
- AI-assisted pull requests must be disclosed in the PR description. You must have read, tested, and understood every line you submit; unreviewed AI-generated PRs will be closed.

## Prerequisites

- Rust `1.100.0` (pinned in `rust-toolchain.toml`)
- Gleam `1.19.2` or newer
- Rojo `7.x` (only needed when testing Roblox Studio sync)

## Code standards

`Cargo.toml` enforces strict compiler and Clippy lints across the workspace:

- All Rust warnings, `clippy::all`, and `clippy::pedantic` are denied.
- `unsafe_code` is forbidden.
- `unwrap`, `expect`, `panic`, `todo`, `unimplemented`, `as` casts, direct slice indexing, wildcard enum match arms (`_`), and `#[allow(...)]` attributes are denied (except `unwrap`, `expect`, `panic`, and indexing in tests per `clippy.toml`).
- Handle enum variants exhaustively and return named error types instead of panicking or discarding errors.
- Do not add new Cargo dependencies without discussing them in the linked issue first.
- Generated Gleam packages (`packages/gleam_roblox`) must build with `gleam build --warnings-as-errors`.

## Local checks

Run all three checks locally before opening a pull request (this repository does not use GitHub Actions CI):

```sh
cargo fmt --check
cargo clippy --all-targets
cargo test
```

If you change `gleam_roblox` generator code under `src/roblox_bindings/` or the CLI wrapper in `src/cli/generate_roblox.rs`, also regenerate the package and verify a strict Gleam build:

```sh
cargo run -- generate-roblox --dump Full-API-Dump.json --out packages/gleam_roblox/src --clean
(cd packages/gleam_roblox && gleam build --warnings-as-errors)
```

## Pull request checklist

- Keep each pull request small and focused on one change.
- Link the approved issue for any non-trivial change.
- Add a focused test for any compiler bug fix or new lowering behavior.
- Update `README.md` or `docs/` when CLI flags, generated Luau output, or `.d.ts` declarations change.
