import roblox/types.{type Ray, type Vector3}

/// Constructs a `Ray` from `origin` and `direction`.
@external(javascript, "roblox:call:Ray", "new")
pub fn new(origin origin: Vector3, direction direction: Vector3) -> Ray

/// Returns the origin `Vector3` of a `Ray`.
@external(javascript, "roblox:get", "Origin")
pub fn origin(self: Ray) -> Vector3

/// Returns the direction `Vector3` of a `Ray`.
@external(javascript, "roblox:get", "Direction")
pub fn direction(self: Ray) -> Vector3

/// Returns a `Ray` with the same origin and a unit-length direction.
@external(javascript, "roblox:get", "Unit")
pub fn unit(self: Ray) -> Ray

/// Returns the closest point on the ray line to `point`.
@external(javascript, "roblox:method", "ClosestPoint")
pub fn closest_point(self: Ray, point point: Vector3) -> Vector3

/// Returns the distance from `point` to the closest point on the ray line.
@external(javascript, "roblox:method", "Distance")
pub fn distance(self: Ray, point point: Vector3) -> Float
