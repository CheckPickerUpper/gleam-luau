import gleam/option.{type Option}
import roblox/enums/display_size
import roblox/enums/preferred_text_size
import roblox/enums/screen_insets
import roblox/types.{
  type ClassToken, type Connection, type GuiBase2d, type GuiObject,
  type GuiService, type Instance, type Rect, type Unknown, type User,
  type Variant, type Yield,
}

/// Class token for narrowing values to `GuiService`.
pub fn class() -> ClassToken(Instance(GuiService)) {
  types.class_token("GuiService")
}

/// Returns the `GuiService` singleton service.
@external(javascript, "roblox:service", "GuiService")
pub fn service() -> Instance(GuiService)

/// Reads the `AutoSelectGuiEnabled` property of `GuiService`.
@external(javascript, "roblox:get", "AutoSelectGuiEnabled")
pub fn auto_select_gui_enabled(self: Instance(GuiService)) -> Bool

/// Sets the `AutoSelectGuiEnabled` property of `GuiService`.
@external(javascript, "roblox:set", "AutoSelectGuiEnabled")
pub fn set_auto_select_gui_enabled(
  self: Instance(GuiService),
  value value: Bool,
) -> Nil

/// Reads the `GuiNavigationEnabled` property of `GuiService`.
@external(javascript, "roblox:get", "GuiNavigationEnabled")
pub fn gui_navigation_enabled(self: Instance(GuiService)) -> Bool

/// Sets the `GuiNavigationEnabled` property of `GuiService`.
@external(javascript, "roblox:set", "GuiNavigationEnabled")
pub fn set_gui_navigation_enabled(
  self: Instance(GuiService),
  value value: Bool,
) -> Nil

/// Reads the `MenuIsOpen` property of `GuiService`.
@external(javascript, "roblox:get", "MenuIsOpen")
pub fn menu_is_open(self: Instance(GuiService)) -> Bool

/// Reads the `PreferredTextSize` property of `GuiService`.
@external(javascript, "roblox:get", "PreferredTextSize")
pub fn preferred_text_size(
  self: Instance(GuiService),
) -> preferred_text_size.PreferredTextSize

/// Reads the `SelectedObject` property of `GuiService`.
@external(javascript, "roblox:get_option", "SelectedObject")
pub fn selected_object(
  self: Instance(GuiService),
) -> Option(Instance(GuiBase2d(GuiObject(Unknown))))

/// Sets the `SelectedObject` property of `GuiService`.
@external(javascript, "roblox:set_option", "SelectedObject")
pub fn set_selected_object(
  self: Instance(GuiService),
  value value: Option(Instance(GuiBase2d(GuiObject(sub_1)))),
) -> Nil

/// Reads the `TopbarInset` property of `GuiService`.
@external(javascript, "roblox:get", "TopbarInset")
pub fn topbar_inset(self: Instance(GuiService)) -> Rect

/// Reads the `TouchControlsEnabled` property of `GuiService`.
@external(javascript, "roblox:get", "TouchControlsEnabled")
pub fn touch_controls_enabled(self: Instance(GuiService)) -> Bool

/// Sets the `TouchControlsEnabled` property of `GuiService`.
@external(javascript, "roblox:set", "TouchControlsEnabled")
pub fn set_touch_controls_enabled(
  self: Instance(GuiService),
  value value: Bool,
) -> Nil

/// Reads the `ViewportDisplaySize` property of `GuiService`.
@external(javascript, "roblox:get", "ViewportDisplaySize")
pub fn viewport_display_size(
  self: Instance(GuiService),
) -> display_size.DisplaySize

/// Calls `GuiService:CloseInspectMenu`.
@external(javascript, "roblox:method", "CloseInspectMenu")
pub fn close_inspect_menu(self: Instance(GuiService)) -> Nil

/// Calls `GuiService:DismissNotification`.
@external(javascript, "roblox:method", "DismissNotification")
pub fn dismiss_notification(
  self: Instance(GuiService),
  notification_id notification_id: String,
) -> Bool

/// Calls `GuiService:GetEmotesMenuOpen`.
@external(javascript, "roblox:method", "GetEmotesMenuOpen")
pub fn get_emotes_menu_open(self: Instance(GuiService)) -> Bool

/// Calls `GuiService:GetGameplayPausedNotificationEnabled`.
@external(javascript, "roblox:method", "GetGameplayPausedNotificationEnabled")
pub fn get_gameplay_paused_notification_enabled(
  self: Instance(GuiService),
) -> Bool

/// Calls `GuiService:GetGuiInset`.
@external(javascript, "roblox:method", "GetGuiInset")
pub fn get_gui_inset(self: Instance(GuiService)) -> Variant

/// Calls `GuiService:GetInsetArea`.
@external(javascript, "roblox:method", "GetInsetArea")
pub fn get_inset_area(
  self: Instance(GuiService),
  screen_insets screen_insets: screen_insets.ScreenInsets,
) -> Rect

/// Calls `GuiService:GetInspectMenuEnabled`.
@external(javascript, "roblox:method", "GetInspectMenuEnabled")
pub fn get_inspect_menu_enabled(self: Instance(GuiService)) -> Bool

/// Calls `GuiService:InspectPlayerFromHumanoidDescription`.
@external(javascript, "roblox:method", "InspectPlayerFromHumanoidDescription")
pub fn inspect_player_from_humanoid_description(
  self: Instance(GuiService),
  humanoid_description humanoid_description: Instance(sub_1),
  name name: String,
) -> Nil

/// Calls `GuiService:InspectPlayerFromUserId`.
@external(javascript, "roblox:method", "InspectPlayerFromUserId")
pub fn inspect_player_from_user_id(
  self: Instance(GuiService),
  user_id user_id: User,
) -> Nil

/// Calls `GuiService:IsTenFootInterface`.
@external(javascript, "roblox:method", "IsTenFootInterface")
pub fn is_ten_foot_interface(self: Instance(GuiService)) -> Bool

/// Calls `GuiService:Select`.
@external(javascript, "roblox:method", "Select")
pub fn select(
  self: Instance(GuiService),
  selection_parent selection_parent: Instance(sub_1),
) -> Nil

/// Calls `GuiService:SendNotification`.
@external(javascript, "roblox:method", "SendNotification")
pub fn send_notification(
  self: Instance(GuiService),
  notification_info notification_info: Variant,
) -> String

/// Calls `GuiService:SetEmotesMenuOpen`.
@external(javascript, "roblox:method", "SetEmotesMenuOpen")
pub fn set_emotes_menu_open(
  self: Instance(GuiService),
  is_open is_open: Bool,
) -> Nil

/// Calls `GuiService:SetGameplayPausedNotificationEnabled`.
@external(javascript, "roblox:method", "SetGameplayPausedNotificationEnabled")
pub fn set_gameplay_paused_notification_enabled(
  self: Instance(GuiService),
  enabled enabled: Bool,
) -> Nil

/// Calls `GuiService:SetInspectMenuEnabled`.
@external(javascript, "roblox:method", "SetInspectMenuEnabled")
pub fn set_inspect_menu_enabled(
  self: Instance(GuiService),
  enabled enabled: Bool,
) -> Nil

/// Connects to the `GuiService.MenuClosed` event.
@external(javascript, "roblox:event_connect", "MenuClosed")
pub fn on_menu_closed(
  self: Instance(GuiService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `GuiService.MenuClosed` event.
@external(javascript, "roblox:event_once", "MenuClosed")
pub fn once_menu_closed(
  self: Instance(GuiService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `GuiService.MenuClosed` fires.
@external(javascript, "roblox:event_wait", "MenuClosed")
pub fn wait_menu_closed(self: Instance(GuiService), yield: Yield) -> Nil

/// Connects to the `GuiService.MenuOpened` event.
@external(javascript, "roblox:event_connect", "MenuOpened")
pub fn on_menu_opened(
  self: Instance(GuiService),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `GuiService.MenuOpened` event.
@external(javascript, "roblox:event_once", "MenuOpened")
pub fn once_menu_opened(
  self: Instance(GuiService),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `GuiService.MenuOpened` fires.
@external(javascript, "roblox:event_wait", "MenuOpened")
pub fn wait_menu_opened(self: Instance(GuiService), yield: Yield) -> Nil
