import roblox/types.{
  type ClassToken, type GuiBase2d, type Instance, type LayerCollector,
  type LuauFunction, type PluginGui, type Unknown,
}

/// Class token for narrowing values to `PluginGui`.
pub fn class() -> ClassToken(
  Instance(GuiBase2d(LayerCollector(PluginGui(Unknown)))),
) {
  types.class_token("PluginGui")
}

/// Reads the `Title` property of `PluginGui`.
@external(javascript, "roblox:get", "Title")
pub fn title(
  self: Instance(GuiBase2d(LayerCollector(PluginGui(sub)))),
) -> String

/// Sets the `Title` property of `PluginGui`.
@external(javascript, "roblox:set", "Title")
pub fn set_title(
  self: Instance(GuiBase2d(LayerCollector(PluginGui(sub)))),
  value value: String,
) -> Nil

/// Calls `PluginGui:BindToClose`.
@external(javascript, "roblox:method", "BindToClose")
pub fn bind_to_close(
  self: Instance(GuiBase2d(LayerCollector(PluginGui(sub)))),
  function function: LuauFunction,
) -> Nil
