import roblox/types.{
  type ClassToken, type DockWidgetPluginGui, type GuiBase2d, type Instance,
  type LayerCollector, type PluginGui,
}

/// Class token for narrowing values to `DockWidgetPluginGui`.
pub fn class() -> ClassToken(
  Instance(GuiBase2d(LayerCollector(PluginGui(DockWidgetPluginGui)))),
) {
  types.class_token("DockWidgetPluginGui")
}

/// Reads the `HostWidgetWasRestored` property of `DockWidgetPluginGui`.
@external(javascript, "roblox:get", "HostWidgetWasRestored")
pub fn host_widget_was_restored(
  self: Instance(GuiBase2d(LayerCollector(PluginGui(DockWidgetPluginGui)))),
) -> Bool
