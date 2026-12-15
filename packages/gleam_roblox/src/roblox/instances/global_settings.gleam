import roblox/types.{
  type ClassToken, type GlobalSettings, type Instance, type ServiceProvider,
}

/// Class token for narrowing values to `GlobalSettings`.
pub fn class() -> ClassToken(Instance(ServiceProvider(GlobalSettings))) {
  types.class_token("GlobalSettings")
}

/// Calls `GlobalSettings:GetFFlag`.
@external(javascript, "roblox:method", "GetFFlag")
pub fn get_f_flag(
  self: Instance(ServiceProvider(GlobalSettings)),
  name name: String,
) -> Bool

/// Calls `GlobalSettings:GetFVariable`.
@external(javascript, "roblox:method", "GetFVariable")
pub fn get_f_variable(
  self: Instance(ServiceProvider(GlobalSettings)),
  name name: String,
) -> String
