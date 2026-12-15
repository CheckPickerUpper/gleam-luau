import roblox/enums/render_fidelity
import roblox/types.{
  type BasePart, type ClassToken, type Exact, type Instance, type PVInstance,
  type PartOperation, type TriangleMeshPart, type Unknown,
}

/// Class token for narrowing values to `PartOperation`.
pub fn class() -> ClassToken(
  Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(Unknown))))),
) {
  types.class_token("PartOperation")
}

/// Creates a new `PartOperation` instance.
@external(javascript, "roblox:new", "PartOperation")
pub fn new() -> Instance(
  PVInstance(BasePart(TriangleMeshPart(PartOperation(Exact)))),
)

/// Reads the `RenderFidelity` property of `PartOperation`.
@external(javascript, "roblox:get", "RenderFidelity")
pub fn render_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
) -> render_fidelity.RenderFidelity

/// Sets the `RenderFidelity` property of `PartOperation`.
@external(javascript, "roblox:set", "RenderFidelity")
pub fn set_render_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
  value value: render_fidelity.RenderFidelity,
) -> Nil

/// Reads the `SmoothingAngle` property of `PartOperation`.
@external(javascript, "roblox:get", "SmoothingAngle")
pub fn smoothing_angle(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
) -> Float

/// Sets the `SmoothingAngle` property of `PartOperation`.
@external(javascript, "roblox:set", "SmoothingAngle")
pub fn set_smoothing_angle(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
  value value: Float,
) -> Nil

/// Reads the `TriangleCount` property of `PartOperation`.
@external(javascript, "roblox:get", "TriangleCount")
pub fn triangle_count(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
) -> Int

/// Reads the `UsePartColor` property of `PartOperation`.
@external(javascript, "roblox:get", "UsePartColor")
pub fn use_part_color(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
) -> Bool

/// Sets the `UsePartColor` property of `PartOperation`.
@external(javascript, "roblox:set", "UsePartColor")
pub fn set_use_part_color(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
  value value: Bool,
) -> Nil

/// Calls `PartOperation:SubstituteGeometry`.
@external(javascript, "roblox:method", "SubstituteGeometry")
pub fn substitute_geometry(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(PartOperation(sub))))),
  source source: Instance(sub_1),
) -> Nil
