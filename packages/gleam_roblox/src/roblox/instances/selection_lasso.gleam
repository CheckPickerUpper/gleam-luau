import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type GuiBase3d, type Humanoid, type Instance,
  type SelectionLasso,
}

/// Class token for narrowing values to `SelectionLasso`.
pub fn class() -> ClassToken(Instance(GuiBase3d(SelectionLasso))) {
  types.class_token("SelectionLasso")
}

/// Reads the `Humanoid` property of `SelectionLasso`.
@external(javascript, "roblox:get_option", "Humanoid")
pub fn humanoid(
  self: Instance(GuiBase3d(SelectionLasso)),
) -> Option(Instance(Humanoid))

/// Sets the `Humanoid` property of `SelectionLasso`.
@external(javascript, "roblox:set_option", "Humanoid")
pub fn set_humanoid(
  self: Instance(GuiBase3d(SelectionLasso)),
  value value: Option(Instance(Humanoid)),
) -> Nil
