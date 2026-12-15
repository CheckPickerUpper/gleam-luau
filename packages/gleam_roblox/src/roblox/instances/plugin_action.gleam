import roblox/types.{type ClassToken, type Instance, type PluginAction}

/// Class token for narrowing values to `PluginAction`.
pub fn class() -> ClassToken(Instance(PluginAction)) {
  types.class_token("PluginAction")
}

/// Creates a new `PluginAction` instance.
@external(javascript, "roblox:new", "PluginAction")
pub fn new() -> Instance(PluginAction)

/// Reads the `ActionId` property of `PluginAction`.
@external(javascript, "roblox:get", "ActionId")
pub fn action_id(self: Instance(PluginAction)) -> String

/// Reads the `AllowBinding` property of `PluginAction`.
@external(javascript, "roblox:get", "AllowBinding")
pub fn allow_binding(self: Instance(PluginAction)) -> Bool

/// Reads the `StatusTip` property of `PluginAction`.
@external(javascript, "roblox:get", "StatusTip")
pub fn status_tip(self: Instance(PluginAction)) -> String

/// Reads the `Text` property of `PluginAction`.
@external(javascript, "roblox:get", "Text")
pub fn text(self: Instance(PluginAction)) -> String
