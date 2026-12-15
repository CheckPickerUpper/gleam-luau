import roblox/types.{
  type ClassToken, type Content, type ContentId, type DataModelMesh, type Exact,
  type FileMesh, type Instance, type Unknown,
}

/// Class token for narrowing values to `FileMesh`.
pub fn class() -> ClassToken(Instance(DataModelMesh(FileMesh(Unknown)))) {
  types.class_token("FileMesh")
}

/// Creates a new `FileMesh` instance.
@external(javascript, "roblox:new", "FileMesh")
pub fn new() -> Instance(DataModelMesh(FileMesh(Exact)))

/// Reads the `MeshContent` property of `FileMesh`.
@external(javascript, "roblox:get", "MeshContent")
pub fn mesh_content(self: Instance(DataModelMesh(FileMesh(sub)))) -> Content

/// Sets the `MeshContent` property of `FileMesh`.
@external(javascript, "roblox:set", "MeshContent")
pub fn set_mesh_content(
  self: Instance(DataModelMesh(FileMesh(sub))),
  value value: Content,
) -> Nil

/// Reads the `MeshId` property of `FileMesh`.
@external(javascript, "roblox:get", "MeshId")
pub fn mesh_id(self: Instance(DataModelMesh(FileMesh(sub)))) -> ContentId

/// Sets the `MeshId` property of `FileMesh`.
@external(javascript, "roblox:set", "MeshId")
pub fn set_mesh_id(
  self: Instance(DataModelMesh(FileMesh(sub))),
  value value: ContentId,
) -> Nil

/// Reads the `TextureContent` property of `FileMesh`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(DataModelMesh(FileMesh(sub)))) -> Content

/// Sets the `TextureContent` property of `FileMesh`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(DataModelMesh(FileMesh(sub))),
  value value: Content,
) -> Nil

/// Reads the `TextureId` property of `FileMesh`.
@external(javascript, "roblox:get", "TextureId")
pub fn texture_id(self: Instance(DataModelMesh(FileMesh(sub)))) -> ContentId

/// Sets the `TextureId` property of `FileMesh`.
@external(javascript, "roblox:set", "TextureId")
pub fn set_texture_id(
  self: Instance(DataModelMesh(FileMesh(sub))),
  value value: ContentId,
) -> Nil
