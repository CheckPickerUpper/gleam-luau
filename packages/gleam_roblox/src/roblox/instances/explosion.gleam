import roblox/enums/explosion_type
import roblox/types.{
  type BasePart, type ClassToken, type Connection, type Explosion, type Instance,
  type PVInstance, type Unknown, type Vector3, type Yield,
}

/// Class token for narrowing values to `Explosion`.
pub fn class() -> ClassToken(Instance(Explosion)) {
  types.class_token("Explosion")
}

/// Creates a new `Explosion` instance.
@external(javascript, "roblox:new", "Explosion")
pub fn new() -> Instance(Explosion)

/// Reads the `BlastPressure` property of `Explosion`.
@external(javascript, "roblox:get", "BlastPressure")
pub fn blast_pressure(self: Instance(Explosion)) -> Float

/// Sets the `BlastPressure` property of `Explosion`.
@external(javascript, "roblox:set", "BlastPressure")
pub fn set_blast_pressure(self: Instance(Explosion), value value: Float) -> Nil

/// Reads the `BlastRadius` property of `Explosion`.
@external(javascript, "roblox:get", "BlastRadius")
pub fn blast_radius(self: Instance(Explosion)) -> Float

/// Sets the `BlastRadius` property of `Explosion`.
@external(javascript, "roblox:set", "BlastRadius")
pub fn set_blast_radius(self: Instance(Explosion), value value: Float) -> Nil

/// Reads the `DestroyJointRadiusPercent` property of `Explosion`.
@external(javascript, "roblox:get", "DestroyJointRadiusPercent")
pub fn destroy_joint_radius_percent(self: Instance(Explosion)) -> Float

/// Sets the `DestroyJointRadiusPercent` property of `Explosion`.
@external(javascript, "roblox:set", "DestroyJointRadiusPercent")
pub fn set_destroy_joint_radius_percent(
  self: Instance(Explosion),
  value value: Float,
) -> Nil

/// Reads the `ExplosionType` property of `Explosion`.
@external(javascript, "roblox:get", "ExplosionType")
pub fn explosion_type(self: Instance(Explosion)) -> explosion_type.ExplosionType

/// Sets the `ExplosionType` property of `Explosion`.
@external(javascript, "roblox:set", "ExplosionType")
pub fn set_explosion_type(
  self: Instance(Explosion),
  value value: explosion_type.ExplosionType,
) -> Nil

/// Reads the `Position` property of `Explosion`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(Explosion)) -> Vector3

/// Sets the `Position` property of `Explosion`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(self: Instance(Explosion), value value: Vector3) -> Nil

/// Reads the `TimeScale` property of `Explosion`.
@external(javascript, "roblox:get", "TimeScale")
pub fn time_scale(self: Instance(Explosion)) -> Float

/// Sets the `TimeScale` property of `Explosion`.
@external(javascript, "roblox:set", "TimeScale")
pub fn set_time_scale(self: Instance(Explosion), value value: Float) -> Nil

/// Reads the `Visible` property of `Explosion`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(Explosion)) -> Bool

/// Sets the `Visible` property of `Explosion`.
@external(javascript, "roblox:set", "Visible")
pub fn set_visible(self: Instance(Explosion), value value: Bool) -> Nil

/// Connects to the `Explosion.Hit` event.
@external(javascript, "roblox:event_connect", "Hit")
pub fn on_hit(
  self: Instance(Explosion),
  notify: fn(Instance(PVInstance(BasePart(Unknown))), Float) -> Nil,
) -> Connection

/// Connects once to the `Explosion.Hit` event.
@external(javascript, "roblox:event_once", "Hit")
pub fn once_hit(
  self: Instance(Explosion),
  notify: fn(Instance(PVInstance(BasePart(Unknown))), Float) -> Nil,
) -> Connection

/// Yields until `Explosion.Hit` fires.
@external(javascript, "roblox:event_wait_tuple", "Hit")
pub fn wait_hit(
  self: Instance(Explosion),
  yield: Yield,
) -> #(Instance(PVInstance(BasePart(Unknown))), Float)
