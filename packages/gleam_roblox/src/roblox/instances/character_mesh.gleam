import roblox/enums/body_part
import roblox/types.{
  type CharacterMesh, type ClassToken, type Content, type Instance,
}

/// Class token for narrowing values to `CharacterMesh`.
pub fn class() -> ClassToken(Instance(CharacterMesh)) {
  types.class_token("CharacterMesh")
}

/// Creates a new `CharacterMesh` instance.
@external(javascript, "roblox:new", "CharacterMesh")
pub fn new() -> Instance(CharacterMesh)

/// Reads the `BaseTextureContent` property of `CharacterMesh`.
@external(javascript, "roblox:get", "BaseTextureContent")
pub fn base_texture_content(self: Instance(CharacterMesh)) -> Content

/// Sets the `BaseTextureContent` property of `CharacterMesh`.
@external(javascript, "roblox:set", "BaseTextureContent")
pub fn set_base_texture_content(
  self: Instance(CharacterMesh),
  value value: Content,
) -> Nil

/// Reads the `BaseTextureId` property of `CharacterMesh`.
@external(javascript, "roblox:get", "BaseTextureId")
pub fn base_texture_id(self: Instance(CharacterMesh)) -> Int

/// Sets the `BaseTextureId` property of `CharacterMesh`.
@external(javascript, "roblox:set", "BaseTextureId")
pub fn set_base_texture_id(
  self: Instance(CharacterMesh),
  value value: Int,
) -> Nil

/// Reads the `BodyPart` property of `CharacterMesh`.
@external(javascript, "roblox:get", "BodyPart")
pub fn body_part(self: Instance(CharacterMesh)) -> body_part.BodyPart

/// Sets the `BodyPart` property of `CharacterMesh`.
@external(javascript, "roblox:set", "BodyPart")
pub fn set_body_part(
  self: Instance(CharacterMesh),
  value value: body_part.BodyPart,
) -> Nil

/// Reads the `MeshContent` property of `CharacterMesh`.
@external(javascript, "roblox:get", "MeshContent")
pub fn mesh_content(self: Instance(CharacterMesh)) -> Content

/// Sets the `MeshContent` property of `CharacterMesh`.
@external(javascript, "roblox:set", "MeshContent")
pub fn set_mesh_content(
  self: Instance(CharacterMesh),
  value value: Content,
) -> Nil

/// Reads the `MeshId` property of `CharacterMesh`.
@external(javascript, "roblox:get", "MeshId")
pub fn mesh_id(self: Instance(CharacterMesh)) -> Int

/// Sets the `MeshId` property of `CharacterMesh`.
@external(javascript, "roblox:set", "MeshId")
pub fn set_mesh_id(self: Instance(CharacterMesh), value value: Int) -> Nil

/// Reads the `OverlayTextureContent` property of `CharacterMesh`.
@external(javascript, "roblox:get", "OverlayTextureContent")
pub fn overlay_texture_content(self: Instance(CharacterMesh)) -> Content

/// Sets the `OverlayTextureContent` property of `CharacterMesh`.
@external(javascript, "roblox:set", "OverlayTextureContent")
pub fn set_overlay_texture_content(
  self: Instance(CharacterMesh),
  value value: Content,
) -> Nil

/// Reads the `OverlayTextureId` property of `CharacterMesh`.
@external(javascript, "roblox:get", "OverlayTextureId")
pub fn overlay_texture_id(self: Instance(CharacterMesh)) -> Int

/// Sets the `OverlayTextureId` property of `CharacterMesh`.
@external(javascript, "roblox:set", "OverlayTextureId")
pub fn set_overlay_texture_id(
  self: Instance(CharacterMesh),
  value value: Int,
) -> Nil
