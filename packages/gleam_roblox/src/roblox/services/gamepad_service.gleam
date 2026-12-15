import roblox/types.{
  type ClassToken, type GamepadService, type GuiBase2d, type GuiObject,
  type Instance,
}

/// Class token for narrowing values to `GamepadService`.
pub fn class() -> ClassToken(Instance(GamepadService)) {
  types.class_token("GamepadService")
}

/// Returns the `GamepadService` singleton service.
@external(javascript, "roblox:service", "GamepadService")
pub fn service() -> Instance(GamepadService)

/// Reads the `GamepadCursorEnabled` property of `GamepadService`.
@external(javascript, "roblox:get", "GamepadCursorEnabled")
pub fn gamepad_cursor_enabled(self: Instance(GamepadService)) -> Bool

/// Calls `GamepadService:DisableGamepadCursor`.
@external(javascript, "roblox:method", "DisableGamepadCursor")
pub fn disable_gamepad_cursor(self: Instance(GamepadService)) -> Nil

/// Calls `GamepadService:EnableGamepadCursor`.
@external(javascript, "roblox:method", "EnableGamepadCursor")
pub fn enable_gamepad_cursor(
  self: Instance(GamepadService),
  gui_object gui_object: Instance(GuiBase2d(GuiObject(sub_1))),
) -> Nil
