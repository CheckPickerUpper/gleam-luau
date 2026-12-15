import roblox/enums/avatar_settings_collision_mode
import roblox/enums/avatar_settings_touch_and_query_detection_mode
import roblox/types.{
  type AvatarCollisionRules, type ClassToken, type Instance, type Vector3,
}

/// Class token for narrowing values to `AvatarCollisionRules`.
pub fn class() -> ClassToken(Instance(AvatarCollisionRules)) {
  types.class_token("AvatarCollisionRules")
}

/// Creates a new `AvatarCollisionRules` instance.
@external(javascript, "roblox:new", "AvatarCollisionRules")
pub fn new() -> Instance(AvatarCollisionRules)

/// Reads the `BodyPartsCollidableOnDeath` property of `AvatarCollisionRules`.
@external(javascript, "roblox:get", "BodyPartsCollidableOnDeath")
pub fn body_parts_collidable_on_death(
  self: Instance(AvatarCollisionRules),
) -> Bool

/// Sets the `BodyPartsCollidableOnDeath` property of `AvatarCollisionRules`.
@external(javascript, "roblox:set", "BodyPartsCollidableOnDeath")
pub fn set_body_parts_collidable_on_death(
  self: Instance(AvatarCollisionRules),
  value value: Bool,
) -> Nil

/// Reads the `CollisionMode` property of `AvatarCollisionRules`.
@external(javascript, "roblox:get", "CollisionMode")
pub fn collision_mode(
  self: Instance(AvatarCollisionRules),
) -> avatar_settings_collision_mode.AvatarSettingsCollisionMode

/// Sets the `CollisionMode` property of `AvatarCollisionRules`.
@external(javascript, "roblox:set", "CollisionMode")
pub fn set_collision_mode(
  self: Instance(AvatarCollisionRules),
  value value: avatar_settings_collision_mode.AvatarSettingsCollisionMode,
) -> Nil

/// Reads the `HitboxSize` property of `AvatarCollisionRules`.
@external(javascript, "roblox:get", "HitboxSize")
pub fn hitbox_size(self: Instance(AvatarCollisionRules)) -> Vector3

/// Sets the `HitboxSize` property of `AvatarCollisionRules`.
@external(javascript, "roblox:set", "HitboxSize")
pub fn set_hitbox_size(
  self: Instance(AvatarCollisionRules),
  value value: Vector3,
) -> Nil

/// Reads the `SingleColliderSize` property of `AvatarCollisionRules`.
@external(javascript, "roblox:get", "SingleColliderSize")
pub fn single_collider_size(self: Instance(AvatarCollisionRules)) -> Vector3

/// Sets the `SingleColliderSize` property of `AvatarCollisionRules`.
@external(javascript, "roblox:set", "SingleColliderSize")
pub fn set_single_collider_size(
  self: Instance(AvatarCollisionRules),
  value value: Vector3,
) -> Nil

/// Reads the `TouchAndQueryDetectionMode` property of `AvatarCollisionRules`.
@external(javascript, "roblox:get", "TouchAndQueryDetectionMode")
pub fn touch_and_query_detection_mode(
  self: Instance(AvatarCollisionRules),
) -> avatar_settings_touch_and_query_detection_mode.AvatarSettingsTouchAndQueryDetectionMode

/// Sets the `TouchAndQueryDetectionMode` property of `AvatarCollisionRules`.
@external(javascript, "roblox:set", "TouchAndQueryDetectionMode")
pub fn set_touch_and_query_detection_mode(
  self: Instance(AvatarCollisionRules),
  value value: avatar_settings_touch_and_query_detection_mode.AvatarSettingsTouchAndQueryDetectionMode,
) -> Nil
