import roblox/types.{
  type ClassToken, type Instance, type PluginDragEvent, type Vector2,
}

/// Class token for narrowing values to `PluginDragEvent`.
pub fn class() -> ClassToken(Instance(PluginDragEvent)) {
  types.class_token("PluginDragEvent")
}

/// Reads the `Data` property of `PluginDragEvent`.
@external(javascript, "roblox:get", "Data")
pub fn data(self: Instance(PluginDragEvent)) -> String

/// Reads the `MimeType` property of `PluginDragEvent`.
@external(javascript, "roblox:get", "MimeType")
pub fn mime_type(self: Instance(PluginDragEvent)) -> String

/// Reads the `Position` property of `PluginDragEvent`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(PluginDragEvent)) -> Vector2

/// Reads the `Sender` property of `PluginDragEvent`.
@external(javascript, "roblox:get", "Sender")
pub fn sender(self: Instance(PluginDragEvent)) -> String
