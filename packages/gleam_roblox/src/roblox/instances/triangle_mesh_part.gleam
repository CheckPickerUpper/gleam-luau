import roblox/enums/collision_fidelity
import roblox/enums/fluid_fidelity
import roblox/types.{
  type BasePart, type ClassToken, type Instance, type PVInstance,
  type TriangleMeshPart, type Unknown, type Vector3,
}

/// Class token for narrowing values to `TriangleMeshPart`.
pub fn class() -> ClassToken(
  Instance(PVInstance(BasePart(TriangleMeshPart(Unknown)))),
) {
  types.class_token("TriangleMeshPart")
}

/// Reads the `CollisionFidelity` property of `TriangleMeshPart`.
@external(javascript, "roblox:get", "CollisionFidelity")
pub fn collision_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(sub)))),
) -> collision_fidelity.CollisionFidelity

/// Sets the `CollisionFidelity` property of `TriangleMeshPart`.
@external(javascript, "roblox:set", "CollisionFidelity")
pub fn set_collision_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(sub)))),
  value value: collision_fidelity.CollisionFidelity,
) -> Nil

/// Reads the `CollisionPrecision` property of `TriangleMeshPart`.
@external(javascript, "roblox:get", "CollisionPrecision")
pub fn collision_precision(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(sub)))),
) -> Float

/// Reads the `FluidFidelity` property of `TriangleMeshPart`.
@external(javascript, "roblox:get", "FluidFidelity")
pub fn fluid_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(sub)))),
) -> fluid_fidelity.FluidFidelity

/// Sets the `FluidFidelity` property of `TriangleMeshPart`.
@external(javascript, "roblox:set", "FluidFidelity")
pub fn set_fluid_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(sub)))),
  value value: fluid_fidelity.FluidFidelity,
) -> Nil

/// Reads the `MeshSize` property of `TriangleMeshPart`.
@external(javascript, "roblox:get", "MeshSize")
pub fn mesh_size(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(sub)))),
) -> Vector3
