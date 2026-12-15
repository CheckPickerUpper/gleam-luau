import gleam/option.{type Option}
import roblox/types.{
  type BaseWrap, type CFrame, type ClassToken, type Content, type EditableMesh,
  type Instance, type WrapDeformer, type Yield,
}

/// Class token for narrowing values to `WrapDeformer`.
pub fn class() -> ClassToken(Instance(BaseWrap(WrapDeformer))) {
  types.class_token("WrapDeformer")
}

/// Creates a new `WrapDeformer` instance.
@external(javascript, "roblox:new", "WrapDeformer")
pub fn new() -> Instance(BaseWrap(WrapDeformer))

/// Calls `WrapDeformer:SetCageMeshContent`.
@external(javascript, "roblox:method", "SetCageMeshContent")
pub fn set_cage_mesh_content(
  self: Instance(BaseWrap(WrapDeformer)),
  content content: Content,
  cage_origin cage_origin: Option(CFrame),
) -> Nil

/// Calls `WrapDeformer:CreateEditableMeshAsync`.
@external(javascript, "roblox:yield_method_option", "CreateEditableMeshAsync")
pub fn create_editable_mesh_async(
  self: Instance(BaseWrap(WrapDeformer)),
  yield yield: Yield,
) -> Option(EditableMesh)

/// Calls `WrapDeformer:GetDeformedCFrameAsync`.
@external(javascript, "roblox:yield_method", "GetDeformedCFrameAsync")
pub fn get_deformed_cframe_async(
  self: Instance(BaseWrap(WrapDeformer)),
  original_cframe original_cframe: CFrame,
  yield yield: Yield,
) -> CFrame
