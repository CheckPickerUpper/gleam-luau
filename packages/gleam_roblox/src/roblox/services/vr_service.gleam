import roblox/enums/user_cframe
import roblox/enums/vr_controller_model_mode
import roblox/enums/vr_laser_pointer_mode
import roblox/enums/vr_scaling
import roblox/enums/vr_touchpad
import roblox/enums/vr_touchpad_mode
import roblox/types.{
  type CFrame, type ClassToken, type Connection, type Instance, type VRService,
  type Yield,
}

/// Class token for narrowing values to `VRService`.
pub fn class() -> ClassToken(Instance(VRService)) {
  types.class_token("VRService")
}

/// Returns the `VRService` singleton service.
@external(javascript, "roblox:service", "VRService")
pub fn service() -> Instance(VRService)

/// Reads the `AutomaticScaling` property of `VRService`.
@external(javascript, "roblox:get", "AutomaticScaling")
pub fn automatic_scaling(self: Instance(VRService)) -> vr_scaling.VRScaling

/// Sets the `AutomaticScaling` property of `VRService`.
@external(javascript, "roblox:set", "AutomaticScaling")
pub fn set_automatic_scaling(
  self: Instance(VRService),
  value value: vr_scaling.VRScaling,
) -> Nil

/// Reads the `AvatarGestures` property of `VRService`.
@external(javascript, "roblox:get", "AvatarGestures")
pub fn avatar_gestures(self: Instance(VRService)) -> Bool

/// Sets the `AvatarGestures` property of `VRService`.
@external(javascript, "roblox:set", "AvatarGestures")
pub fn set_avatar_gestures(self: Instance(VRService), value value: Bool) -> Nil

/// Reads the `ControllerModels` property of `VRService`.
@external(javascript, "roblox:get", "ControllerModels")
pub fn controller_models(
  self: Instance(VRService),
) -> vr_controller_model_mode.VRControllerModelMode

/// Sets the `ControllerModels` property of `VRService`.
@external(javascript, "roblox:set", "ControllerModels")
pub fn set_controller_models(
  self: Instance(VRService),
  value value: vr_controller_model_mode.VRControllerModelMode,
) -> Nil

/// Reads the `FadeOutViewOnCollision` property of `VRService`.
@external(javascript, "roblox:get", "FadeOutViewOnCollision")
pub fn fade_out_view_on_collision(self: Instance(VRService)) -> Bool

/// Sets the `FadeOutViewOnCollision` property of `VRService`.
@external(javascript, "roblox:set", "FadeOutViewOnCollision")
pub fn set_fade_out_view_on_collision(
  self: Instance(VRService),
  value value: Bool,
) -> Nil

/// Reads the `GuiInputUserCFrame` property of `VRService`.
@external(javascript, "roblox:get", "GuiInputUserCFrame")
pub fn gui_input_user_cframe(
  self: Instance(VRService),
) -> user_cframe.UserCFrame

/// Sets the `GuiInputUserCFrame` property of `VRService`.
@external(javascript, "roblox:set", "GuiInputUserCFrame")
pub fn set_gui_input_user_cframe(
  self: Instance(VRService),
  value value: user_cframe.UserCFrame,
) -> Nil

/// Reads the `LaserPointer` property of `VRService`.
@external(javascript, "roblox:get", "LaserPointer")
pub fn laser_pointer(
  self: Instance(VRService),
) -> vr_laser_pointer_mode.VRLaserPointerMode

/// Sets the `LaserPointer` property of `VRService`.
@external(javascript, "roblox:set", "LaserPointer")
pub fn set_laser_pointer(
  self: Instance(VRService),
  value value: vr_laser_pointer_mode.VRLaserPointerMode,
) -> Nil

/// Reads the `ThirdPersonFollowCamEnabled` property of `VRService`.
@external(javascript, "roblox:get", "ThirdPersonFollowCamEnabled")
pub fn third_person_follow_cam_enabled(self: Instance(VRService)) -> Bool

/// Reads the `VREnabled` property of `VRService`.
@external(javascript, "roblox:get", "VREnabled")
pub fn vr_enabled(self: Instance(VRService)) -> Bool

/// Calls `VRService:GetTouchpadMode`.
@external(javascript, "roblox:method", "GetTouchpadMode")
pub fn get_touchpad_mode(
  self: Instance(VRService),
  pad pad: vr_touchpad.VRTouchpad,
) -> vr_touchpad_mode.VRTouchpadMode

/// Calls `VRService:GetUserCFrame`.
@external(javascript, "roblox:method", "GetUserCFrame")
pub fn get_user_cframe(
  self: Instance(VRService),
  type_ type_: user_cframe.UserCFrame,
) -> CFrame

/// Calls `VRService:GetUserCFrameEnabled`.
@external(javascript, "roblox:method", "GetUserCFrameEnabled")
pub fn get_user_cframe_enabled(
  self: Instance(VRService),
  type_ type_: user_cframe.UserCFrame,
) -> Bool

/// Calls `VRService:RecenterUserHeadCFrame`.
@external(javascript, "roblox:method", "RecenterUserHeadCFrame")
pub fn recenter_user_head_cframe(self: Instance(VRService)) -> Nil

/// Calls `VRService:RequestNavigation`.
@external(javascript, "roblox:method", "RequestNavigation")
pub fn request_navigation(
  self: Instance(VRService),
  cframe cframe: CFrame,
  input_user_cframe input_user_cframe: user_cframe.UserCFrame,
) -> Nil

/// Calls `VRService:SetTouchpadMode`.
@external(javascript, "roblox:method", "SetTouchpadMode")
pub fn set_touchpad_mode(
  self: Instance(VRService),
  pad pad: vr_touchpad.VRTouchpad,
  mode mode: vr_touchpad_mode.VRTouchpadMode,
) -> Nil

/// Connects to the `VRService.NavigationRequested` event.
@external(javascript, "roblox:event_connect", "NavigationRequested")
pub fn on_navigation_requested(
  self: Instance(VRService),
  notify: fn(CFrame, user_cframe.UserCFrame) -> Nil,
) -> Connection

/// Connects once to the `VRService.NavigationRequested` event.
@external(javascript, "roblox:event_once", "NavigationRequested")
pub fn once_navigation_requested(
  self: Instance(VRService),
  notify: fn(CFrame, user_cframe.UserCFrame) -> Nil,
) -> Connection

/// Yields until `VRService.NavigationRequested` fires.
@external(javascript, "roblox:event_wait_tuple", "NavigationRequested")
pub fn wait_navigation_requested(
  self: Instance(VRService),
  yield: Yield,
) -> #(CFrame, user_cframe.UserCFrame)

/// Connects to the `VRService.TouchpadModeChanged` event.
@external(javascript, "roblox:event_connect", "TouchpadModeChanged")
pub fn on_touchpad_mode_changed(
  self: Instance(VRService),
  notify: fn(vr_touchpad.VRTouchpad, vr_touchpad_mode.VRTouchpadMode) -> Nil,
) -> Connection

/// Connects once to the `VRService.TouchpadModeChanged` event.
@external(javascript, "roblox:event_once", "TouchpadModeChanged")
pub fn once_touchpad_mode_changed(
  self: Instance(VRService),
  notify: fn(vr_touchpad.VRTouchpad, vr_touchpad_mode.VRTouchpadMode) -> Nil,
) -> Connection

/// Yields until `VRService.TouchpadModeChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "TouchpadModeChanged")
pub fn wait_touchpad_mode_changed(
  self: Instance(VRService),
  yield: Yield,
) -> #(vr_touchpad.VRTouchpad, vr_touchpad_mode.VRTouchpadMode)

/// Connects to the `VRService.UserCFrameChanged` event.
@external(javascript, "roblox:event_connect", "UserCFrameChanged")
pub fn on_user_cframe_changed(
  self: Instance(VRService),
  notify: fn(user_cframe.UserCFrame, CFrame) -> Nil,
) -> Connection

/// Connects once to the `VRService.UserCFrameChanged` event.
@external(javascript, "roblox:event_once", "UserCFrameChanged")
pub fn once_user_cframe_changed(
  self: Instance(VRService),
  notify: fn(user_cframe.UserCFrame, CFrame) -> Nil,
) -> Connection

/// Yields until `VRService.UserCFrameChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "UserCFrameChanged")
pub fn wait_user_cframe_changed(
  self: Instance(VRService),
  yield: Yield,
) -> #(user_cframe.UserCFrame, CFrame)

/// Connects to the `VRService.UserCFrameEnabled` event.
@external(javascript, "roblox:event_connect", "UserCFrameEnabled")
pub fn on_user_cframe_enabled(
  self: Instance(VRService),
  notify: fn(user_cframe.UserCFrame, Bool) -> Nil,
) -> Connection

/// Connects once to the `VRService.UserCFrameEnabled` event.
@external(javascript, "roblox:event_once", "UserCFrameEnabled")
pub fn once_user_cframe_enabled(
  self: Instance(VRService),
  notify: fn(user_cframe.UserCFrame, Bool) -> Nil,
) -> Connection

/// Yields until `VRService.UserCFrameEnabled` fires.
@external(javascript, "roblox:event_wait_tuple", "UserCFrameEnabled")
pub fn wait_user_cframe_enabled(
  self: Instance(VRService),
  yield: Yield,
) -> #(user_cframe.UserCFrame, Bool)
