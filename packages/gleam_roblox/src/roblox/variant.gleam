import gleam/dynamic.{type Dynamic}
import roblox/types.{type Variant}

/// Wraps any Gleam value as an untyped Roblox `Variant`.
@external(javascript, "roblox:identity", "identity")
pub fn from_value(value: a) -> Variant

/// Views a `gleam/dynamic.Dynamic` value as a Roblox `Variant`.
@external(javascript, "roblox:identity", "identity")
pub fn from_dynamic(value: Dynamic) -> Variant

/// Views a Roblox `Variant` as a `gleam/dynamic.Dynamic` value for decoding.
@external(javascript, "roblox:identity", "identity")
pub fn to_dynamic(value: Variant) -> Dynamic
