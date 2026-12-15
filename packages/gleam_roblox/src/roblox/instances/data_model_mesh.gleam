import roblox/types.{
  type ClassToken, type DataModelMesh, type Instance, type Unknown, type Vector3,
}

/// Class token for narrowing values to `DataModelMesh`.
pub fn class() -> ClassToken(Instance(DataModelMesh(Unknown))) {
  types.class_token("DataModelMesh")
}

/// Reads the `Offset` property of `DataModelMesh`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(self: Instance(DataModelMesh(sub))) -> Vector3

/// Sets the `Offset` property of `DataModelMesh`.
@external(javascript, "roblox:set", "Offset")
pub fn set_offset(
  self: Instance(DataModelMesh(sub)),
  value value: Vector3,
) -> Nil

/// Reads the `Scale` property of `DataModelMesh`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(self: Instance(DataModelMesh(sub))) -> Vector3

/// Sets the `Scale` property of `DataModelMesh`.
@external(javascript, "roblox:set", "Scale")
pub fn set_scale(
  self: Instance(DataModelMesh(sub)),
  value value: Vector3,
) -> Nil

/// Reads the `VertexColor` property of `DataModelMesh`.
@external(javascript, "roblox:get", "VertexColor")
pub fn vertex_color(self: Instance(DataModelMesh(sub))) -> Vector3

/// Sets the `VertexColor` property of `DataModelMesh`.
@external(javascript, "roblox:set", "VertexColor")
pub fn set_vertex_color(
  self: Instance(DataModelMesh(sub)),
  value value: Vector3,
) -> Nil
