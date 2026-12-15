import roblox/types.{
  type BackpackItem, type CFrame, type ClassToken, type Connection,
  type Instance, type Model, type Mouse, type PVInstance, type Tool, type Yield,
}

/// Class token for narrowing values to `Tool`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(BackpackItem(Tool))))) {
  types.class_token("Tool")
}

/// Creates a new `Tool` instance.
@external(javascript, "roblox:new", "Tool")
pub fn new() -> Instance(PVInstance(Model(BackpackItem(Tool))))

/// Reads the `CanBeDropped` property of `Tool`.
@external(javascript, "roblox:get", "CanBeDropped")
pub fn can_be_dropped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
) -> Bool

/// Sets the `CanBeDropped` property of `Tool`.
@external(javascript, "roblox:set", "CanBeDropped")
pub fn set_can_be_dropped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  value value: Bool,
) -> Nil

/// Reads the `Enabled` property of `Tool`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(PVInstance(Model(BackpackItem(Tool))))) -> Bool

/// Sets the `Enabled` property of `Tool`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  value value: Bool,
) -> Nil

/// Reads the `Grip` property of `Tool`.
@external(javascript, "roblox:get", "Grip")
pub fn grip(self: Instance(PVInstance(Model(BackpackItem(Tool))))) -> CFrame

/// Sets the `Grip` property of `Tool`.
@external(javascript, "roblox:set", "Grip")
pub fn set_grip(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  value value: CFrame,
) -> Nil

/// Reads the `ManualActivationOnly` property of `Tool`.
@external(javascript, "roblox:get", "ManualActivationOnly")
pub fn manual_activation_only(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
) -> Bool

/// Sets the `ManualActivationOnly` property of `Tool`.
@external(javascript, "roblox:set", "ManualActivationOnly")
pub fn set_manual_activation_only(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  value value: Bool,
) -> Nil

/// Reads the `RequiresHandle` property of `Tool`.
@external(javascript, "roblox:get", "RequiresHandle")
pub fn requires_handle(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
) -> Bool

/// Sets the `RequiresHandle` property of `Tool`.
@external(javascript, "roblox:set", "RequiresHandle")
pub fn set_requires_handle(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  value value: Bool,
) -> Nil

/// Reads the `ToolTip` property of `Tool`.
@external(javascript, "roblox:get", "ToolTip")
pub fn tool_tip(self: Instance(PVInstance(Model(BackpackItem(Tool))))) -> String

/// Sets the `ToolTip` property of `Tool`.
@external(javascript, "roblox:set", "ToolTip")
pub fn set_tool_tip(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  value value: String,
) -> Nil

/// Calls `Tool:Activate`.
@external(javascript, "roblox:method", "Activate")
pub fn activate(self: Instance(PVInstance(Model(BackpackItem(Tool))))) -> Nil

/// Calls `Tool:Deactivate`.
@external(javascript, "roblox:method", "Deactivate")
pub fn deactivate(self: Instance(PVInstance(Model(BackpackItem(Tool))))) -> Nil

/// Connects to the `Tool.Activated` event.
@external(javascript, "roblox:event_connect", "Activated")
pub fn on_activated(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Tool.Activated` event.
@external(javascript, "roblox:event_once", "Activated")
pub fn once_activated(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Tool.Activated` fires.
@external(javascript, "roblox:event_wait", "Activated")
pub fn wait_activated(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  yield: Yield,
) -> Nil

/// Connects to the `Tool.Deactivated` event.
@external(javascript, "roblox:event_connect", "Deactivated")
pub fn on_deactivated(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Tool.Deactivated` event.
@external(javascript, "roblox:event_once", "Deactivated")
pub fn once_deactivated(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Tool.Deactivated` fires.
@external(javascript, "roblox:event_wait", "Deactivated")
pub fn wait_deactivated(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  yield: Yield,
) -> Nil

/// Connects to the `Tool.Equipped` event.
@external(javascript, "roblox:event_connect", "Equipped")
pub fn on_equipped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn(Instance(Mouse)) -> Nil,
) -> Connection

/// Connects once to the `Tool.Equipped` event.
@external(javascript, "roblox:event_once", "Equipped")
pub fn once_equipped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn(Instance(Mouse)) -> Nil,
) -> Connection

/// Yields until `Tool.Equipped` fires.
@external(javascript, "roblox:event_wait", "Equipped")
pub fn wait_equipped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  yield: Yield,
) -> Instance(Mouse)

/// Connects to the `Tool.Unequipped` event.
@external(javascript, "roblox:event_connect", "Unequipped")
pub fn on_unequipped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Tool.Unequipped` event.
@external(javascript, "roblox:event_once", "Unequipped")
pub fn once_unequipped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Tool.Unequipped` fires.
@external(javascript, "roblox:event_wait", "Unequipped")
pub fn wait_unequipped(
  self: Instance(PVInstance(Model(BackpackItem(Tool)))),
  yield: Yield,
) -> Nil
