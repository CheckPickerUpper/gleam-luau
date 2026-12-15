import gleam/option.{type Option}
import roblox/enums/screen_orientation
import roblox/types.{
  type BasePlayerGui, type ClassToken, type GuiBase2d, type GuiObject,
  type Instance, type PlayerGui, type Unknown,
}

/// Class token for narrowing values to `PlayerGui`.
pub fn class() -> ClassToken(Instance(BasePlayerGui(PlayerGui))) {
  types.class_token("PlayerGui")
}

/// Reads the `CurrentScreenOrientation` property of `PlayerGui`.
@external(javascript, "roblox:get", "CurrentScreenOrientation")
pub fn current_screen_orientation(
  self: Instance(BasePlayerGui(PlayerGui)),
) -> screen_orientation.ScreenOrientation

/// Reads the `ScreenOrientation` property of `PlayerGui`.
@external(javascript, "roblox:get", "ScreenOrientation")
pub fn screen_orientation(
  self: Instance(BasePlayerGui(PlayerGui)),
) -> screen_orientation.ScreenOrientation

/// Sets the `ScreenOrientation` property of `PlayerGui`.
@external(javascript, "roblox:set", "ScreenOrientation")
pub fn set_screen_orientation(
  self: Instance(BasePlayerGui(PlayerGui)),
  value value: screen_orientation.ScreenOrientation,
) -> Nil

/// Reads the `SelectionImageObject` property of `PlayerGui`.
@external(javascript, "roblox:get_option", "SelectionImageObject")
pub fn selection_image_object(
  self: Instance(BasePlayerGui(PlayerGui)),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `SelectionImageObject` property of `PlayerGui`.
@external(javascript, "roblox:set_option", "SelectionImageObject")
pub fn set_selection_image_object(
  self: Instance(BasePlayerGui(PlayerGui)),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil
