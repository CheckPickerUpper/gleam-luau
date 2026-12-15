import gleam/option.{type Option}
import roblox/types.{
  type BaseWrap, type ClassToken, type EditableImage, type Instance,
  type Variant, type WrapTarget, type WrapTextureTransfer, type Yield,
}

/// Class token for narrowing values to `WrapTarget`.
pub fn class() -> ClassToken(Instance(BaseWrap(WrapTarget))) {
  types.class_token("WrapTarget")
}

/// Creates a new `WrapTarget` instance.
@external(javascript, "roblox:new", "WrapTarget")
pub fn new() -> Instance(BaseWrap(WrapTarget))

/// Calls `WrapTarget:CreateTextureInCageSpaceAsync`.
@external(javascript, "roblox:yield_method_option", "CreateTextureInCageSpaceAsync")
pub fn create_texture_in_cage_space_async(
  self: Instance(BaseWrap(WrapTarget)),
  texture texture: EditableImage,
  options options: Option(Variant),
  yield yield: Yield,
) -> Option(EditableImage)

/// Calls `WrapTarget:CreateTextureInTargetSpaceAsync`.
@external(javascript, "roblox:yield_method_option", "CreateTextureInTargetSpaceAsync")
pub fn create_texture_in_target_space_async(
  self: Instance(BaseWrap(WrapTarget)),
  texture texture: EditableImage,
  wrap_texture_transfer wrap_texture_transfer: Instance(WrapTextureTransfer),
  yield yield: Yield,
) -> Option(EditableImage)
