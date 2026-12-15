import roblox/types.{type Vector2}

/// Constructs a `Vector2` from `x` and `y` components.
@external(javascript, "roblox:call:Vector2", "new")
pub fn new(x x: Float, y y: Float) -> Vector2

/// Returns the zero `Vector2`.
@external(javascript, "roblox:call:Vector2", "new")
pub fn zero() -> Vector2

/// Returns the `Vector2` with both components set to `1.0`.
pub fn one() -> Vector2 {
  new(x: 1.0, y: 1.0)
}

/// Returns the `X` component of a `Vector2`.
@external(javascript, "roblox:get", "X")
pub fn x(vector: Vector2) -> Float

/// Returns the `Y` component of a `Vector2`.
@external(javascript, "roblox:get", "Y")
pub fn y(vector: Vector2) -> Float

/// Returns the Euclidean length of a `Vector2`.
@external(javascript, "roblox:get", "Magnitude")
pub fn magnitude(vector: Vector2) -> Float

/// Returns the unit-length direction vector of a `Vector2`.
@external(javascript, "roblox:get", "Unit")
pub fn unit(vector: Vector2) -> Vector2

/// Adds two `Vector2` values component-wise.
@external(javascript, "roblox:op", "add")
pub fn add(left left: Vector2, right right: Vector2) -> Vector2

/// Subtracts `right` from `left` component-wise.
@external(javascript, "roblox:op", "sub")
pub fn sub(left left: Vector2, right right: Vector2) -> Vector2

/// Multiplies two `Vector2` values component-wise.
@external(javascript, "roblox:op", "mul")
pub fn mul(left left: Vector2, right right: Vector2) -> Vector2

/// Scales a `Vector2` by `scalar`.
@external(javascript, "roblox:op", "mul")
pub fn scale(vector: Vector2, by scalar: Float) -> Vector2

/// Divides `left` by `right` component-wise.
@external(javascript, "roblox:op", "div")
pub fn div(left left: Vector2, right right: Vector2) -> Vector2

/// Divides each component of a `Vector2` by `scalar`.
@external(javascript, "roblox:op", "div")
pub fn div_scalar(vector: Vector2, by scalar: Float) -> Vector2

/// Negates each component of a `Vector2`.
@external(javascript, "roblox:op", "neg")
pub fn negate(vector: Vector2) -> Vector2

/// Computes the dot product of two `Vector2` values.
@external(javascript, "roblox:method", "Dot")
pub fn dot(left left: Vector2, right right: Vector2) -> Float

/// Computes the scalar 2D cross product of two `Vector2` values.
@external(javascript, "roblox:method", "Cross")
pub fn cross(left left: Vector2, right right: Vector2) -> Float

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, "roblox:method", "Lerp")
pub fn lerp(from a: Vector2, to b: Vector2, alpha alpha: Float) -> Vector2

/// Returns a `Vector2` with the absolute value of each component.
@external(javascript, "roblox:method", "Abs")
pub fn abs(vector: Vector2) -> Vector2

/// Returns the component-wise minimum of two `Vector2` values.
@external(javascript, "roblox:method", "Min")
pub fn min(left left: Vector2, right right: Vector2) -> Vector2

/// Returns the component-wise maximum of two `Vector2` values.
@external(javascript, "roblox:method", "Max")
pub fn max(left left: Vector2, right right: Vector2) -> Vector2
