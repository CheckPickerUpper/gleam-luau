import roblox/enums/core_gui_type
import roblox/enums/screen_orientation
import roblox/enums/ui_interaction_mode
import roblox/types.{
  type BasePlayerGui, type ClassToken, type Instance, type StarterGui,
  type Variant, type Yield,
}

/// Class token for narrowing values to `StarterGui`.
pub fn class() -> ClassToken(Instance(BasePlayerGui(StarterGui))) {
  types.class_token("StarterGui")
}

/// Returns the `StarterGui` singleton service.
@external(javascript, "roblox:service", "StarterGui")
pub fn service() -> Instance(BasePlayerGui(StarterGui))

/// Reads the `InteractionMode` property of `StarterGui`.
@external(javascript, "roblox:get", "InteractionMode")
pub fn interaction_mode(
  self: Instance(BasePlayerGui(StarterGui)),
) -> ui_interaction_mode.UIInteractionMode

/// Sets the `InteractionMode` property of `StarterGui`.
@external(javascript, "roblox:set", "InteractionMode")
pub fn set_interaction_mode(
  self: Instance(BasePlayerGui(StarterGui)),
  value value: ui_interaction_mode.UIInteractionMode,
) -> Nil

/// Reads the `ScreenOrientation` property of `StarterGui`.
@external(javascript, "roblox:get", "ScreenOrientation")
pub fn screen_orientation(
  self: Instance(BasePlayerGui(StarterGui)),
) -> screen_orientation.ScreenOrientation

/// Sets the `ScreenOrientation` property of `StarterGui`.
@external(javascript, "roblox:set", "ScreenOrientation")
pub fn set_screen_orientation(
  self: Instance(BasePlayerGui(StarterGui)),
  value value: screen_orientation.ScreenOrientation,
) -> Nil

/// Reads the `ShowDevelopmentGui` property of `StarterGui`.
@external(javascript, "roblox:get", "ShowDevelopmentGui")
pub fn show_development_gui(self: Instance(BasePlayerGui(StarterGui))) -> Bool

/// Sets the `ShowDevelopmentGui` property of `StarterGui`.
@external(javascript, "roblox:set", "ShowDevelopmentGui")
pub fn set_show_development_gui(
  self: Instance(BasePlayerGui(StarterGui)),
  value value: Bool,
) -> Nil

/// Calls `StarterGui:GetCoreGuiEnabled`.
@external(javascript, "roblox:method", "GetCoreGuiEnabled")
pub fn get_core_gui_enabled(
  self: Instance(BasePlayerGui(StarterGui)),
  core_gui_type core_gui_type: core_gui_type.CoreGuiType,
) -> Bool

/// Calls `StarterGui:SetCore`.
@external(javascript, "roblox:method", "SetCore")
pub fn set_core(
  self: Instance(BasePlayerGui(StarterGui)),
  parameter_name parameter_name: String,
  value value: Variant,
) -> Nil

/// Calls `StarterGui:SetCoreGuiEnabled`.
@external(javascript, "roblox:method", "SetCoreGuiEnabled")
pub fn set_core_gui_enabled(
  self: Instance(BasePlayerGui(StarterGui)),
  core_gui_type core_gui_type: core_gui_type.CoreGuiType,
  enabled enabled: Bool,
) -> Nil

/// Calls `StarterGui:GetCore`.
@external(javascript, "roblox:yield_method", "GetCore")
pub fn get_core(
  self: Instance(BasePlayerGui(StarterGui)),
  parameter_name parameter_name: String,
  yield yield: Yield,
) -> Variant
