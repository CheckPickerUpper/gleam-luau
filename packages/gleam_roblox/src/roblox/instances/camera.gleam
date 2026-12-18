import gleam/option.{type Option}
import roblox/enums/camera_type
import roblox/enums/field_of_view_mode
import roblox/enums/orthographic_mode
import roblox/enums/projection_type
import roblox/types.{
  type Array, type CFrame, type Camera, type ClassToken, type Connection,
  type Exact, type Instance, type PVInstance, type Ray, type Unknown,
  type Variant, type Vector2, type Vector3, type Yield,
}

/// Class token for narrowing values to `Camera`.
pub fn class() -> ClassToken(Instance(PVInstance(Camera(Unknown)))) {
  types.class_token("Camera")
}

/// Creates a new `Camera` instance.
@external(javascript, "roblox:new", "Camera")
pub fn new() -> Instance(PVInstance(Camera(Exact)))

/// Reads the `CFrame` property of `Camera`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Instance(PVInstance(Camera(sub)))) -> CFrame

/// Sets the `CFrame` property of `Camera`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(
  self: Instance(PVInstance(Camera(sub))),
  value value: CFrame,
) -> Nil

/// Reads the `CameraSubject` property of `Camera`.
@external(javascript, "roblox:get_option", "CameraSubject")
pub fn camera_subject(
  self: Instance(PVInstance(Camera(sub))),
) -> Option(Instance(Unknown))

/// Sets the `CameraSubject` property of `Camera`.
@external(javascript, "roblox:set_option", "CameraSubject")
pub fn set_camera_subject(
  self: Instance(PVInstance(Camera(sub))),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `CameraType` property of `Camera`.
@external(javascript, "roblox:get", "CameraType")
pub fn camera_type(
  self: Instance(PVInstance(Camera(sub))),
) -> camera_type.CameraType

/// Sets the `CameraType` property of `Camera`.
@external(javascript, "roblox:set", "CameraType")
pub fn set_camera_type(
  self: Instance(PVInstance(Camera(sub))),
  value value: camera_type.CameraType,
) -> Nil

/// Reads the `DiagonalFieldOfView` property of `Camera`.
@external(javascript, "roblox:get", "DiagonalFieldOfView")
pub fn diagonal_field_of_view(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Sets the `DiagonalFieldOfView` property of `Camera`.
@external(javascript, "roblox:set", "DiagonalFieldOfView")
pub fn set_diagonal_field_of_view(
  self: Instance(PVInstance(Camera(sub))),
  value value: Float,
) -> Nil

/// Reads the `FieldOfView` property of `Camera`.
@external(javascript, "roblox:get", "FieldOfView")
pub fn field_of_view(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Sets the `FieldOfView` property of `Camera`.
@external(javascript, "roblox:set", "FieldOfView")
pub fn set_field_of_view(
  self: Instance(PVInstance(Camera(sub))),
  value value: Float,
) -> Nil

/// Reads the `FieldOfViewMode` property of `Camera`.
@external(javascript, "roblox:get", "FieldOfViewMode")
pub fn field_of_view_mode(
  self: Instance(PVInstance(Camera(sub))),
) -> field_of_view_mode.FieldOfViewMode

/// Sets the `FieldOfViewMode` property of `Camera`.
@external(javascript, "roblox:set", "FieldOfViewMode")
pub fn set_field_of_view_mode(
  self: Instance(PVInstance(Camera(sub))),
  value value: field_of_view_mode.FieldOfViewMode,
) -> Nil

/// Reads the `Focus` property of `Camera`.
@external(javascript, "roblox:get", "Focus")
pub fn focus(self: Instance(PVInstance(Camera(sub)))) -> CFrame

/// Sets the `Focus` property of `Camera`.
@external(javascript, "roblox:set", "Focus")
pub fn set_focus(
  self: Instance(PVInstance(Camera(sub))),
  value value: CFrame,
) -> Nil

/// Reads the `HeadLocked` property of `Camera`.
@external(javascript, "roblox:get", "HeadLocked")
pub fn head_locked(self: Instance(PVInstance(Camera(sub)))) -> Bool

/// Sets the `HeadLocked` property of `Camera`.
@external(javascript, "roblox:set", "HeadLocked")
pub fn set_head_locked(
  self: Instance(PVInstance(Camera(sub))),
  value value: Bool,
) -> Nil

/// Reads the `HeadScale` property of `Camera`.
@external(javascript, "roblox:get", "HeadScale")
pub fn head_scale(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Sets the `HeadScale` property of `Camera`.
@external(javascript, "roblox:set", "HeadScale")
pub fn set_head_scale(
  self: Instance(PVInstance(Camera(sub))),
  value value: Float,
) -> Nil

/// Reads the `MaxAxisFieldOfView` property of `Camera`.
@external(javascript, "roblox:get", "MaxAxisFieldOfView")
pub fn max_axis_field_of_view(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Sets the `MaxAxisFieldOfView` property of `Camera`.
@external(javascript, "roblox:set", "MaxAxisFieldOfView")
pub fn set_max_axis_field_of_view(
  self: Instance(PVInstance(Camera(sub))),
  value value: Float,
) -> Nil

/// Reads the `NearPlaneZ` property of `Camera`.
@external(javascript, "roblox:get", "NearPlaneZ")
pub fn near_plane_z(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Reads the `OrthographicMode` property of `Camera`.
@external(javascript, "roblox:get", "OrthographicMode")
pub fn orthographic_mode(
  self: Instance(PVInstance(Camera(sub))),
) -> orthographic_mode.OrthographicMode

/// Sets the `OrthographicMode` property of `Camera`.
@external(javascript, "roblox:set", "OrthographicMode")
pub fn set_orthographic_mode(
  self: Instance(PVInstance(Camera(sub))),
  value value: orthographic_mode.OrthographicMode,
) -> Nil

/// Reads the `OrthographicSize` property of `Camera`.
@external(javascript, "roblox:get", "OrthographicSize")
pub fn orthographic_size(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Sets the `OrthographicSize` property of `Camera`.
@external(javascript, "roblox:set", "OrthographicSize")
pub fn set_orthographic_size(
  self: Instance(PVInstance(Camera(sub))),
  value value: Float,
) -> Nil

/// Reads the `ProjectionType` property of `Camera`.
@external(javascript, "roblox:get", "ProjectionType")
pub fn projection_type(
  self: Instance(PVInstance(Camera(sub))),
) -> projection_type.ProjectionType

/// Sets the `ProjectionType` property of `Camera`.
@external(javascript, "roblox:set", "ProjectionType")
pub fn set_projection_type(
  self: Instance(PVInstance(Camera(sub))),
  value value: projection_type.ProjectionType,
) -> Nil

/// Reads the `VRTiltAndRollEnabled` property of `Camera`.
@external(javascript, "roblox:get", "VRTiltAndRollEnabled")
pub fn vr_tilt_and_roll_enabled(self: Instance(PVInstance(Camera(sub)))) -> Bool

/// Sets the `VRTiltAndRollEnabled` property of `Camera`.
@external(javascript, "roblox:set", "VRTiltAndRollEnabled")
pub fn set_vr_tilt_and_roll_enabled(
  self: Instance(PVInstance(Camera(sub))),
  value value: Bool,
) -> Nil

/// Reads the `ViewStretch` property of `Camera`.
@external(javascript, "roblox:get", "ViewStretch")
pub fn view_stretch(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Sets the `ViewStretch` property of `Camera`.
@external(javascript, "roblox:set", "ViewStretch")
pub fn set_view_stretch(
  self: Instance(PVInstance(Camera(sub))),
  value value: Float,
) -> Nil

/// Reads the `ViewportSize` property of `Camera`.
@external(javascript, "roblox:get", "ViewportSize")
pub fn viewport_size(self: Instance(PVInstance(Camera(sub)))) -> Vector2

/// Calls `Camera:GetPartsObscuringTarget`.
@external(javascript, "roblox:method_array", "GetPartsObscuringTarget")
pub fn get_parts_obscuring_target(
  self: Instance(PVInstance(Camera(sub))),
  cast_points cast_points: Array(Variant),
  ignore_list ignore_list: Array(Instance(sub_1)),
) -> Array(Instance(Unknown))

/// Calls `Camera:GetRenderCFrame`.
@external(javascript, "roblox:method", "GetRenderCFrame")
pub fn get_render_cframe(self: Instance(PVInstance(Camera(sub)))) -> CFrame

/// Calls `Camera:GetRoll`.
@external(javascript, "roblox:method", "GetRoll")
pub fn get_roll(self: Instance(PVInstance(Camera(sub)))) -> Float

/// Calls `Camera:ScreenPointToRay`.
@external(javascript, "roblox:method", "ScreenPointToRay")
pub fn screen_point_to_ray(
  self: Instance(PVInstance(Camera(sub))),
  x x: Float,
  y y: Float,
  depth depth: Float,
) -> Ray

/// Calls `Camera:SetRoll`.
@external(javascript, "roblox:method", "SetRoll")
pub fn set_roll(
  self: Instance(PVInstance(Camera(sub))),
  roll_angle roll_angle: Float,
) -> Nil

/// Calls `Camera:ViewportPointToRay`.
@external(javascript, "roblox:method", "ViewportPointToRay")
pub fn viewport_point_to_ray(
  self: Instance(PVInstance(Camera(sub))),
  x x: Float,
  y y: Float,
  depth depth: Float,
) -> Ray

/// Calls `Camera:WorldToScreenPoint`.
@external(javascript, "roblox:method", "WorldToScreenPoint")
pub fn world_to_screen_point(
  self: Instance(PVInstance(Camera(sub))),
  world_point world_point: Vector3,
) -> Variant

/// Calls `Camera:WorldToViewportPoint`.
@external(javascript, "roblox:method", "WorldToViewportPoint")
pub fn world_to_viewport_point(
  self: Instance(PVInstance(Camera(sub))),
  world_point world_point: Vector3,
) -> Variant

/// Calls `Camera:ZoomToExtents`.
@external(javascript, "roblox:method", "ZoomToExtents")
pub fn zoom_to_extents(
  self: Instance(PVInstance(Camera(sub))),
  bounding_box_cframe bounding_box_cframe: CFrame,
  bounding_box_size bounding_box_size: Vector3,
) -> Nil

/// Connects to the `Camera.InterpolationFinished` event.
@external(javascript, "roblox:event_connect", "InterpolationFinished")
pub fn on_interpolation_finished(
  self: Instance(PVInstance(Camera(sub))),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `Camera.InterpolationFinished` event.
@external(javascript, "roblox:event_once", "InterpolationFinished")
pub fn once_interpolation_finished(
  self: Instance(PVInstance(Camera(sub))),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `Camera.InterpolationFinished` fires.
@external(javascript, "roblox:event_wait", "InterpolationFinished")
pub fn wait_interpolation_finished(
  self: Instance(PVInstance(Camera(sub))),
  yield: Yield,
) -> Nil
