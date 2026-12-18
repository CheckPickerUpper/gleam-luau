import roblox/enums/render_fidelity
import roblox/types.{
  type Array, type BasePart, type ClassToken, type Content, type ContentId,
  type Instance, type MeshPart, type PVInstance, type TriangleMeshPart,
  type Variant, type Yield,
}

/// Class token for narrowing values to `MeshPart`.
pub fn class() -> ClassToken(
  Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) {
  types.class_token("MeshPart")
}

/// Creates a new `MeshPart` instance.
@external(javascript, "roblox:new", "MeshPart")
pub fn new() -> Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart))))

/// Reads the `DoubleSided` property of `MeshPart`.
@external(javascript, "roblox:get", "DoubleSided")
pub fn double_sided(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) -> Bool

/// Sets the `DoubleSided` property of `MeshPart`.
@external(javascript, "roblox:set", "DoubleSided")
pub fn set_double_sided(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
  value value: Bool,
) -> Nil

/// Reads the `MeshContent` property of `MeshPart`.
@external(javascript, "roblox:get", "MeshContent")
pub fn mesh_content(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) -> Content

/// Reads the `MeshId` property of `MeshPart`.
@external(javascript, "roblox:get", "MeshId")
pub fn mesh_id(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) -> ContentId

/// Reads the `RenderFidelity` property of `MeshPart`.
@external(javascript, "roblox:get", "RenderFidelity")
pub fn render_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) -> render_fidelity.RenderFidelity

/// Sets the `RenderFidelity` property of `MeshPart`.
@external(javascript, "roblox:set", "RenderFidelity")
pub fn set_render_fidelity(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
  value value: render_fidelity.RenderFidelity,
) -> Nil

/// Reads the `TextureContent` property of `MeshPart`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) -> Content

/// Sets the `TextureContent` property of `MeshPart`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
  value value: Content,
) -> Nil

/// Reads the `TextureID` property of `MeshPart`.
@external(javascript, "roblox:get", "TextureID")
pub fn texture_id(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
) -> ContentId

/// Sets the `TextureID` property of `MeshPart`.
@external(javascript, "roblox:set", "TextureID")
pub fn set_texture_id(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
  value value: ContentId,
) -> Nil

/// Calls `MeshPart:ApplyMesh`.
@external(javascript, "roblox:method", "ApplyMesh")
pub fn apply_mesh(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
  mesh_part mesh_part: Instance(sub_1),
) -> Nil

/// Calls `MeshPart:GetSurfaceSlotsAsync`.
@external(javascript, "roblox:yield_method_array", "GetSurfaceSlotsAsync")
pub fn get_surface_slots_async(
  self: Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))),
  yield yield: Yield,
) -> Array(Variant)
