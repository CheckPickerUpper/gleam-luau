import gleam/option.{type Option}
import roblox/enums/normal_id
import roblox/types.{
  type ClassToken, type GuiBase2d, type Instance, type LayerCollector,
  type SurfaceGuiBase, type Unknown,
}

/// Class token for narrowing values to `SurfaceGuiBase`.
pub fn class() -> ClassToken(
  Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(Unknown)))),
) {
  types.class_token("SurfaceGuiBase")
}

/// Reads the `Active` property of `SurfaceGuiBase`.
@external(javascript, "roblox:get", "Active")
pub fn active(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(sub)))),
) -> Bool

/// Sets the `Active` property of `SurfaceGuiBase`.
@external(javascript, "roblox:set", "Active")
pub fn set_active(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(sub)))),
  value value: Bool,
) -> Nil

/// Reads the `Adornee` property of `SurfaceGuiBase`.
@external(javascript, "roblox:get_option", "Adornee")
pub fn adornee(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(sub)))),
) -> Option(Instance(Unknown))

/// Sets the `Adornee` property of `SurfaceGuiBase`.
@external(javascript, "roblox:set_option", "Adornee")
pub fn set_adornee(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(sub)))),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Face` property of `SurfaceGuiBase`.
@external(javascript, "roblox:get", "Face")
pub fn face(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(sub)))),
) -> normal_id.NormalId

/// Sets the `Face` property of `SurfaceGuiBase`.
@external(javascript, "roblox:set", "Face")
pub fn set_face(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(sub)))),
  value value: normal_id.NormalId,
) -> Nil
