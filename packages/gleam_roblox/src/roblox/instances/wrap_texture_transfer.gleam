import roblox/types.{
  type ClassToken, type Content, type Instance, type Vector2,
  type WrapTextureTransfer, type Yield,
}

/// Class token for narrowing values to `WrapTextureTransfer`.
pub fn class() -> ClassToken(Instance(WrapTextureTransfer)) {
  types.class_token("WrapTextureTransfer")
}

/// Creates a new `WrapTextureTransfer` instance.
@external(javascript, "roblox:new", "WrapTextureTransfer")
pub fn new() -> Instance(WrapTextureTransfer)

/// Reads the `ReferenceCageMeshContent` property of `WrapTextureTransfer`.
@external(javascript, "roblox:get", "ReferenceCageMeshContent")
pub fn reference_cage_mesh_content(
  self: Instance(WrapTextureTransfer),
) -> Content

/// Sets the `ReferenceCageMeshContent` property of `WrapTextureTransfer`.
@external(javascript, "roblox:set", "ReferenceCageMeshContent")
pub fn set_reference_cage_mesh_content(
  self: Instance(WrapTextureTransfer),
  value value: Content,
) -> Nil

/// Reads the `UVMaxBound` property of `WrapTextureTransfer`.
@external(javascript, "roblox:get", "UVMaxBound")
pub fn uv_max_bound(self: Instance(WrapTextureTransfer)) -> Vector2

/// Sets the `UVMaxBound` property of `WrapTextureTransfer`.
@external(javascript, "roblox:set", "UVMaxBound")
pub fn set_uv_max_bound(
  self: Instance(WrapTextureTransfer),
  value value: Vector2,
) -> Nil

/// Reads the `UVMinBound` property of `WrapTextureTransfer`.
@external(javascript, "roblox:get", "UVMinBound")
pub fn uv_min_bound(self: Instance(WrapTextureTransfer)) -> Vector2

/// Sets the `UVMinBound` property of `WrapTextureTransfer`.
@external(javascript, "roblox:set", "UVMinBound")
pub fn set_uv_min_bound(
  self: Instance(WrapTextureTransfer),
  value value: Vector2,
) -> Nil

/// Calls `WrapTextureTransfer:PrepareProjectionMeshDataAsync`.
@external(javascript, "roblox:yield_method", "PrepareProjectionMeshDataAsync")
pub fn prepare_projection_mesh_data_async(
  self: Instance(WrapTextureTransfer),
  yield yield: Yield,
) -> Nil
