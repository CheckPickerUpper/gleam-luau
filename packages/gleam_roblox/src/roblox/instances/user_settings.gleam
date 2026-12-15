import roblox/types.{
  type ClassToken, type Instance, type ServiceProvider, type UserSettings,
}

/// Class token for narrowing values to `UserSettings`.
pub fn class() -> ClassToken(Instance(ServiceProvider(UserSettings))) {
  types.class_token("UserSettings")
}

/// Calls `UserSettings:IsUserFeatureEnabled`.
@external(javascript, "roblox:method", "IsUserFeatureEnabled")
pub fn is_user_feature_enabled(
  self: Instance(ServiceProvider(UserSettings)),
  name name: String,
) -> Bool

/// Calls `UserSettings:Reset`.
@external(javascript, "roblox:method", "Reset")
pub fn reset(self: Instance(ServiceProvider(UserSettings))) -> Nil
