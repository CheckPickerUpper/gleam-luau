import gleam/option.{type Option}
import roblox/enums/easing_direction
import roblox/enums/easing_style
import roblox/types.{
  type ClassToken, type Instance, type Tween, type TweenBase, type TweenInfo,
  type TweenService, type Variant,
}

/// Class token for narrowing values to `TweenService`.
pub fn class() -> ClassToken(Instance(TweenService)) {
  types.class_token("TweenService")
}

/// Returns the `TweenService` singleton service.
@external(javascript, "roblox:service", "TweenService")
pub fn service() -> Instance(TweenService)

/// Calls `TweenService:Create`.
@external(javascript, "roblox:method_option", "Create")
pub fn create(
  self: Instance(TweenService),
  instance instance: Instance(sub_1),
  tween_info tween_info: TweenInfo,
  property_table property_table: Variant,
) -> Option(Instance(TweenBase(Tween)))

/// Calls `TweenService:GetValue`.
@external(javascript, "roblox:method", "GetValue")
pub fn get_value(
  self: Instance(TweenService),
  alpha alpha: Float,
  easing_style easing_style: easing_style.EasingStyle,
  easing_direction easing_direction: easing_direction.EasingDirection,
) -> Float

/// Calls `TweenService:SmoothDamp`.
@external(javascript, "roblox:method_tuple", "SmoothDamp")
pub fn smooth_damp(
  self: Instance(TweenService),
  current current: Variant,
  target target: Variant,
  velocity velocity: Variant,
  smooth_time smooth_time: Float,
  max_speed max_speed: Option(Float),
  dt dt: Option(Float),
) -> #(Variant, Variant)
