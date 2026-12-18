import roblox/enums/axis
import roblox/types.{
  type Array, type ClassToken, type Dragger, type Instance, type Ray,
  type Vector3,
}

/// Class token for narrowing values to `Dragger`.
pub fn class() -> ClassToken(Instance(Dragger)) {
  types.class_token("Dragger")
}

/// Creates a new `Dragger` instance.
@external(javascript, "roblox:new", "Dragger")
pub fn new() -> Instance(Dragger)

/// Calls `Dragger:AxisRotate`.
@external(javascript, "roblox:method", "AxisRotate")
pub fn axis_rotate(self: Instance(Dragger), axis axis: axis.Axis) -> Nil

/// Calls `Dragger:MouseDown`.
@external(javascript, "roblox:method", "MouseDown")
pub fn mouse_down(
  self: Instance(Dragger),
  mouse_part mouse_part: Instance(sub_1),
  point_on_mouse_part point_on_mouse_part: Vector3,
  parts parts: Array(Instance(sub_2)),
) -> Nil

/// Calls `Dragger:MouseMove`.
@external(javascript, "roblox:method", "MouseMove")
pub fn mouse_move(self: Instance(Dragger), mouse_ray mouse_ray: Ray) -> Nil

/// Calls `Dragger:MouseUp`.
@external(javascript, "roblox:method", "MouseUp")
pub fn mouse_up(self: Instance(Dragger)) -> Nil
