import roblox/enums/wrap_layer_auto_skin
import roblox/types.{
  type BaseWrap, type CFrame, type ClassToken, type Content, type ContentId,
  type Instance, type WrapLayer,
}

/// Class token for narrowing values to `WrapLayer`.
pub fn class() -> ClassToken(Instance(BaseWrap(WrapLayer))) {
  types.class_token("WrapLayer")
}

/// Creates a new `WrapLayer` instance.
@external(javascript, "roblox:new", "WrapLayer")
pub fn new() -> Instance(BaseWrap(WrapLayer))

/// Reads the `AutoSkin` property of `WrapLayer`.
@external(javascript, "roblox:get", "AutoSkin")
pub fn auto_skin(
  self: Instance(BaseWrap(WrapLayer)),
) -> wrap_layer_auto_skin.WrapLayerAutoSkin

/// Sets the `AutoSkin` property of `WrapLayer`.
@external(javascript, "roblox:set", "AutoSkin")
pub fn set_auto_skin(
  self: Instance(BaseWrap(WrapLayer)),
  value value: wrap_layer_auto_skin.WrapLayerAutoSkin,
) -> Nil

/// Reads the `BindOffset` property of `WrapLayer`.
@external(javascript, "roblox:get", "BindOffset")
pub fn bind_offset(self: Instance(BaseWrap(WrapLayer))) -> CFrame

/// Sets the `BindOffset` property of `WrapLayer`.
@external(javascript, "roblox:set", "BindOffset")
pub fn set_bind_offset(
  self: Instance(BaseWrap(WrapLayer)),
  value value: CFrame,
) -> Nil

/// Reads the `Enabled` property of `WrapLayer`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(BaseWrap(WrapLayer))) -> Bool

/// Sets the `Enabled` property of `WrapLayer`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(BaseWrap(WrapLayer)),
  value value: Bool,
) -> Nil

/// Reads the `NonUniformScaleContent` property of `WrapLayer`.
@external(javascript, "roblox:get", "NonUniformScaleContent")
pub fn non_uniform_scale_content(self: Instance(BaseWrap(WrapLayer))) -> Content

/// Sets the `NonUniformScaleContent` property of `WrapLayer`.
@external(javascript, "roblox:set", "NonUniformScaleContent")
pub fn set_non_uniform_scale_content(
  self: Instance(BaseWrap(WrapLayer)),
  value value: Content,
) -> Nil

/// Reads the `Order` property of `WrapLayer`.
@external(javascript, "roblox:get", "Order")
pub fn order(self: Instance(BaseWrap(WrapLayer))) -> Int

/// Sets the `Order` property of `WrapLayer`.
@external(javascript, "roblox:set", "Order")
pub fn set_order(self: Instance(BaseWrap(WrapLayer)), value value: Int) -> Nil

/// Reads the `ReferenceMeshContent` property of `WrapLayer`.
@external(javascript, "roblox:get", "ReferenceMeshContent")
pub fn reference_mesh_content(self: Instance(BaseWrap(WrapLayer))) -> Content

/// Sets the `ReferenceMeshContent` property of `WrapLayer`.
@external(javascript, "roblox:set", "ReferenceMeshContent")
pub fn set_reference_mesh_content(
  self: Instance(BaseWrap(WrapLayer)),
  value value: Content,
) -> Nil

/// Reads the `ReferenceMeshId` property of `WrapLayer`.
@external(javascript, "roblox:get", "ReferenceMeshId")
pub fn reference_mesh_id(self: Instance(BaseWrap(WrapLayer))) -> ContentId

/// Sets the `ReferenceMeshId` property of `WrapLayer`.
@external(javascript, "roblox:set", "ReferenceMeshId")
pub fn set_reference_mesh_id(
  self: Instance(BaseWrap(WrapLayer)),
  value value: ContentId,
) -> Nil

/// Reads the `ReferenceOrigin` property of `WrapLayer`.
@external(javascript, "roblox:get", "ReferenceOrigin")
pub fn reference_origin(self: Instance(BaseWrap(WrapLayer))) -> CFrame

/// Sets the `ReferenceOrigin` property of `WrapLayer`.
@external(javascript, "roblox:set", "ReferenceOrigin")
pub fn set_reference_origin(
  self: Instance(BaseWrap(WrapLayer)),
  value value: CFrame,
) -> Nil

/// Reads the `ReferenceOriginWorld` property of `WrapLayer`.
@external(javascript, "roblox:get", "ReferenceOriginWorld")
pub fn reference_origin_world(self: Instance(BaseWrap(WrapLayer))) -> CFrame

/// Reads the `RotateUniformScaleContent` property of `WrapLayer`.
@external(javascript, "roblox:get", "RotateUniformScaleContent")
pub fn rotate_uniform_scale_content(
  self: Instance(BaseWrap(WrapLayer)),
) -> Content

/// Sets the `RotateUniformScaleContent` property of `WrapLayer`.
@external(javascript, "roblox:set", "RotateUniformScaleContent")
pub fn set_rotate_uniform_scale_content(
  self: Instance(BaseWrap(WrapLayer)),
  value value: Content,
) -> Nil

/// Reads the `TargetShaping` property of `WrapLayer`.
@external(javascript, "roblox:get", "TargetShaping")
pub fn target_shaping(self: Instance(BaseWrap(WrapLayer))) -> Float

/// Sets the `TargetShaping` property of `WrapLayer`.
@external(javascript, "roblox:set", "TargetShaping")
pub fn set_target_shaping(
  self: Instance(BaseWrap(WrapLayer)),
  value value: Float,
) -> Nil

/// Reads the `UniformScaleContent` property of `WrapLayer`.
@external(javascript, "roblox:get", "UniformScaleContent")
pub fn uniform_scale_content(self: Instance(BaseWrap(WrapLayer))) -> Content

/// Sets the `UniformScaleContent` property of `WrapLayer`.
@external(javascript, "roblox:set", "UniformScaleContent")
pub fn set_uniform_scale_content(
  self: Instance(BaseWrap(WrapLayer)),
  value value: Content,
) -> Nil
