import roblox/types.{type Rect, type Vector2}

/// Constructs a `Rect` from corner coordinates.
@external(javascript, "roblox:call:Rect", "new")
pub fn new(
  min_x min_x: Float,
  min_y min_y: Float,
  max_x max_x: Float,
  max_y max_y: Float,
) -> Rect

/// Constructs a `Rect` from minimum and maximum `Vector2` corners.
@external(javascript, "roblox:call:Rect", "new")
pub fn from_vectors(min min: Vector2, max max: Vector2) -> Rect

/// Returns the top-left minimum `Vector2` corner of a `Rect`.
@external(javascript, "roblox:get", "Min")
pub fn min(self: Rect) -> Vector2

/// Returns the bottom-right maximum `Vector2` corner of a `Rect`.
@external(javascript, "roblox:get", "Max")
pub fn max(self: Rect) -> Vector2

/// Returns the width of a `Rect`.
@external(javascript, "roblox:get", "Width")
pub fn width(self: Rect) -> Float

/// Returns the height of a `Rect`.
@external(javascript, "roblox:get", "Height")
pub fn height(self: Rect) -> Float
