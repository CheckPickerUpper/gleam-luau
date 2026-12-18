import roblox/types.{type Random, type Vector3}

/// Constructs a `Random` generator with an internal entropy seed.
@external(javascript, "roblox:call:Random", "new")
pub fn new() -> Random

/// Constructs a deterministic `Random` generator from `seed`.
@external(javascript, "roblox:call:Random", "new")
pub fn from_seed(seed: Int) -> Random

/// Returns a uniformly distributed `Float` in `[0.0, 1.0)`.
@external(javascript, "roblox:method", "NextNumber")
pub fn next_number(self: Random) -> Float

/// Returns a uniformly distributed `Float` in `[min, max)`.
@external(javascript, "roblox:method", "NextNumber")
pub fn next_number_range(self: Random, min min: Float, max max: Float) -> Float

/// Returns a uniformly distributed `Int` in `[min, max]` inclusive.
@external(javascript, "roblox:method", "NextInteger")
pub fn next_integer(self: Random, min min: Int, max max: Int) -> Int

/// Returns a uniformly distributed unit-length `Vector3`.
@external(javascript, "roblox:method", "NextUnitVector")
pub fn next_unit_vector(self: Random) -> Vector3

/// Returns a copy of a `Random` generator at its current state.
@external(javascript, "roblox:method", "Clone")
pub fn clone(self: Random) -> Random
