import roblox/types.{type Vector3}

/// Constructs a `Vector3` from `x`, `y`, and `z` components.
@external(javascript, "roblox:call:Vector3", "new")
pub fn new(x x: Float, y y: Float, z z: Float) -> Vector3

/// Returns the zero `Vector3`.
@external(javascript, "roblox:call:Vector3", "new")
pub fn zero() -> Vector3

/// Returns the `Vector3` with all components set to `1.0`.
pub fn one() -> Vector3 {
  new(x: 1.0, y: 1.0, z: 1.0)
}

/// Returns the positive X-axis unit `Vector3` `(1.0, 0.0, 0.0)`.
pub fn x_axis() -> Vector3 {
  new(x: 1.0, y: 0.0, z: 0.0)
}

/// Returns the positive Y-axis unit `Vector3` `(0.0, 1.0, 0.0)`.
pub fn y_axis() -> Vector3 {
  new(x: 0.0, y: 1.0, z: 0.0)
}

/// Returns the positive Z-axis unit `Vector3` `(0.0, 0.0, 1.0)`.
pub fn z_axis() -> Vector3 {
  new(x: 0.0, y: 0.0, z: 1.0)
}

/// Returns the `X` component of a `Vector3`.
@external(javascript, "roblox:get", "X")
pub fn x(vector: Vector3) -> Float

/// Returns the `Y` component of a `Vector3`.
@external(javascript, "roblox:get", "Y")
pub fn y(vector: Vector3) -> Float

/// Returns the `Z` component of a `Vector3`.
@external(javascript, "roblox:get", "Z")
pub fn z(vector: Vector3) -> Float

/// Returns the Euclidean length of a `Vector3`.
@external(javascript, "roblox:get", "Magnitude")
pub fn magnitude(vector: Vector3) -> Float

/// Returns the unit-length direction vector of a `Vector3`.
@external(javascript, "roblox:get", "Unit")
pub fn unit(vector: Vector3) -> Vector3

/// Adds two `Vector3` values component-wise.
@external(javascript, "roblox:op", "add")
pub fn add(left left: Vector3, right right: Vector3) -> Vector3

/// Subtracts `right` from `left` component-wise.
@external(javascript, "roblox:op", "sub")
pub fn sub(left left: Vector3, right right: Vector3) -> Vector3

/// Multiplies two `Vector3` values component-wise.
@external(javascript, "roblox:op", "mul")
pub fn mul(left left: Vector3, right right: Vector3) -> Vector3

/// Scales a `Vector3` by `scalar`.
@external(javascript, "roblox:op", "mul")
pub fn scale(vector: Vector3, by scalar: Float) -> Vector3

/// Divides `left` by `right` component-wise.
@external(javascript, "roblox:op", "div")
pub fn div(left left: Vector3, right right: Vector3) -> Vector3

/// Divides each component of a `Vector3` by `scalar`.
@external(javascript, "roblox:op", "div")
pub fn div_scalar(vector: Vector3, by scalar: Float) -> Vector3

/// Negates each component of a `Vector3`.
@external(javascript, "roblox:op", "neg")
pub fn negate(vector: Vector3) -> Vector3

/// Computes the dot product of two `Vector3` values.
@external(javascript, "roblox:method", "Dot")
pub fn dot(left left: Vector3, right right: Vector3) -> Float

/// Computes the cross product of two `Vector3` values.
@external(javascript, "roblox:method", "Cross")
pub fn cross(left left: Vector3, right right: Vector3) -> Vector3

/// Linearly interpolates from `a` toward `b` by `alpha`.
@external(javascript, "roblox:method", "Lerp")
pub fn lerp(from a: Vector3, to b: Vector3, alpha alpha: Float) -> Vector3

/// Returns a `Vector3` with the absolute value of each component.
@external(javascript, "roblox:method", "Abs")
pub fn abs(vector: Vector3) -> Vector3

/// Rounds each component of a `Vector3` upward to the nearest integer.
@external(javascript, "roblox:method", "Ceil")
pub fn ceil(vector: Vector3) -> Vector3

/// Rounds each component of a `Vector3` downward to the nearest integer.
@external(javascript, "roblox:method", "Floor")
pub fn floor(vector: Vector3) -> Vector3

/// Returns a `Vector3` with each component replaced by its sign (`-1.0`, `0.0`, or `1.0`).
@external(javascript, "roblox:method", "Sign")
pub fn sign(vector: Vector3) -> Vector3

/// Returns the component-wise minimum of two `Vector3` values.
@external(javascript, "roblox:method", "Min")
pub fn min(left left: Vector3, right right: Vector3) -> Vector3

/// Returns the component-wise maximum of two `Vector3` values.
@external(javascript, "roblox:method", "Max")
pub fn max(left left: Vector3, right right: Vector3) -> Vector3

/// Returns whether two `Vector3` values are equal within `epsilon`.
@external(javascript, "roblox:method", "FuzzyEq")
pub fn fuzzy_eq(
  left left: Vector3,
  right right: Vector3,
  epsilon epsilon: Float,
) -> Bool

/// Returns the angle in radians between two `Vector3` directions.
@external(javascript, "roblox:method", "Angle")
pub fn angle(from left: Vector3, to right: Vector3) -> Float
