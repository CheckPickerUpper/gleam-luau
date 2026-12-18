import roblox/enums/material
import roblox/types.{
  type BasePart, type Instance, type PVInstance, type RaycastResult,
  type Unknown, type Vector3,
}

/// Returns the distance from the ray origin to the intersection point.
@external(javascript, "roblox:get", "Distance")
pub fn distance(self: RaycastResult) -> Float

/// Returns the `BasePart` or `Terrain` hit by the raycast.
@external(javascript, "roblox:get", "Instance")
pub fn instance(self: RaycastResult) -> Instance(PVInstance(BasePart(Unknown)))

/// Returns the surface `Material` at the intersection point.
@external(javascript, "roblox:get", "Material")
pub fn material(self: RaycastResult) -> material.Material

/// Returns the world-space intersection position of the raycast.
@external(javascript, "roblox:get", "Position")
pub fn position(self: RaycastResult) -> Vector3

/// Returns the surface normal vector at the intersection point.
@external(javascript, "roblox:get", "Normal")
pub fn normal(self: RaycastResult) -> Vector3
