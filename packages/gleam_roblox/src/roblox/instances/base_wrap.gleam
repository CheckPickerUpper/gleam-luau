import roblox/types.{
  type BaseWrap, type CFrame, type ClassToken, type Content, type ContentId,
  type Instance, type Unknown,
}

/// Class token for narrowing values to `BaseWrap`.
pub fn class() -> ClassToken(Instance(BaseWrap(Unknown))) {
  types.class_token("BaseWrap")
}

/// Reads the `CageMeshContent` property of `BaseWrap`.
@external(javascript, "roblox:get", "CageMeshContent")
pub fn cage_mesh_content(self: Instance(BaseWrap(sub))) -> Content

/// Sets the `CageMeshContent` property of `BaseWrap`.
@external(javascript, "roblox:set", "CageMeshContent")
pub fn set_cage_mesh_content(
  self: Instance(BaseWrap(sub)),
  value value: Content,
) -> Nil

/// Reads the `CageMeshId` property of `BaseWrap`.
@external(javascript, "roblox:get", "CageMeshId")
pub fn cage_mesh_id(self: Instance(BaseWrap(sub))) -> ContentId

/// Sets the `CageMeshId` property of `BaseWrap`.
@external(javascript, "roblox:set", "CageMeshId")
pub fn set_cage_mesh_id(
  self: Instance(BaseWrap(sub)),
  value value: ContentId,
) -> Nil

/// Reads the `CageOrigin` property of `BaseWrap`.
@external(javascript, "roblox:get", "CageOrigin")
pub fn cage_origin(self: Instance(BaseWrap(sub))) -> CFrame

/// Sets the `CageOrigin` property of `BaseWrap`.
@external(javascript, "roblox:set", "CageOrigin")
pub fn set_cage_origin(
  self: Instance(BaseWrap(sub)),
  value value: CFrame,
) -> Nil

/// Reads the `CageOriginWorld` property of `BaseWrap`.
@external(javascript, "roblox:get", "CageOriginWorld")
pub fn cage_origin_world(self: Instance(BaseWrap(sub))) -> CFrame

/// Reads the `ImportOrigin` property of `BaseWrap`.
@external(javascript, "roblox:get", "ImportOrigin")
pub fn import_origin(self: Instance(BaseWrap(sub))) -> CFrame

/// Sets the `ImportOrigin` property of `BaseWrap`.
@external(javascript, "roblox:set", "ImportOrigin")
pub fn set_import_origin(
  self: Instance(BaseWrap(sub)),
  value value: CFrame,
) -> Nil

/// Reads the `ImportOriginWorld` property of `BaseWrap`.
@external(javascript, "roblox:get", "ImportOriginWorld")
pub fn import_origin_world(self: Instance(BaseWrap(sub))) -> CFrame
