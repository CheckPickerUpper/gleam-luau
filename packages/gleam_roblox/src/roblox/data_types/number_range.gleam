import roblox/types.{type NumberRange}

/// Constructs a `NumberRange` from `min` to `max`.
@external(javascript, "roblox:call:NumberRange", "new")
pub fn new(min min: Float, max max: Float) -> NumberRange

/// Constructs a `NumberRange` with both endpoints equal to `value`.
@external(javascript, "roblox:call:NumberRange", "new")
pub fn single(value: Float) -> NumberRange

/// Returns the minimum bound of a `NumberRange`.
@external(javascript, "roblox:get", "Min")
pub fn min(self: NumberRange) -> Float

/// Returns the maximum bound of a `NumberRange`.
@external(javascript, "roblox:get", "Max")
pub fn max(self: NumberRange) -> Float
