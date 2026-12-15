import roblox/types.{type UDim, type UDim2}

/// Constructs a `UDim2` from X and Y scale and pixel offset components.
@external(javascript, "roblox:call:UDim2", "new")
pub fn new(
  x_scale x_scale: Float,
  x_offset x_offset: Int,
  y_scale y_scale: Float,
  y_offset y_offset: Int,
) -> UDim2

/// Constructs a `UDim2` with zero pixel offsets.
@external(javascript, "roblox:call:UDim2", "fromScale")
pub fn from_scale(x x: Float, y y: Float) -> UDim2

/// Constructs a `UDim2` with zero scale components.
@external(javascript, "roblox:call:UDim2", "fromOffset")
pub fn from_offset(x x: Int, y y: Int) -> UDim2

/// Adds two `UDim2` values component-wise.
@external(javascript, "roblox:op", "add")
pub fn add(left left: UDim2, right right: UDim2) -> UDim2

/// Subtracts `right` from `left` component-wise.
@external(javascript, "roblox:op", "sub")
pub fn sub(left left: UDim2, right right: UDim2) -> UDim2

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, "roblox:method", "Lerp")
pub fn lerp(from a: UDim2, to b: UDim2, alpha alpha: Float) -> UDim2

/// Returns the horizontal `X` component of a `UDim2`.
@external(javascript, "roblox:get", "X")
pub fn x(value: UDim2) -> UDim

/// Returns the vertical `Y` component of a `UDim2`.
@external(javascript, "roblox:get", "Y")
pub fn y(value: UDim2) -> UDim
