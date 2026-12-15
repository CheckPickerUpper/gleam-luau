import roblox/enums/mesh_type
import roblox/types.{
  type ClassToken, type DataModelMesh, type FileMesh, type Instance,
  type SpecialMesh,
}

/// Class token for narrowing values to `SpecialMesh`.
pub fn class() -> ClassToken(Instance(DataModelMesh(FileMesh(SpecialMesh)))) {
  types.class_token("SpecialMesh")
}

/// Creates a new `SpecialMesh` instance.
@external(javascript, "roblox:new", "SpecialMesh")
pub fn new() -> Instance(DataModelMesh(FileMesh(SpecialMesh)))

/// Reads the `MeshType` property of `SpecialMesh`.
@external(javascript, "roblox:get", "MeshType")
pub fn mesh_type(
  self: Instance(DataModelMesh(FileMesh(SpecialMesh))),
) -> mesh_type.MeshType

/// Sets the `MeshType` property of `SpecialMesh`.
@external(javascript, "roblox:set", "MeshType")
pub fn set_mesh_type(
  self: Instance(DataModelMesh(FileMesh(SpecialMesh))),
  value value: mesh_type.MeshType,
) -> Nil
