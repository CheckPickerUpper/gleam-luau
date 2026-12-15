import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type SharedTable, type SharedTableRegistry,
}

/// Class token for narrowing values to `SharedTableRegistry`.
pub fn class() -> ClassToken(Instance(SharedTableRegistry)) {
  types.class_token("SharedTableRegistry")
}

/// Returns the `SharedTableRegistry` singleton service.
@external(javascript, "roblox:service", "SharedTableRegistry")
pub fn service() -> Instance(SharedTableRegistry)

/// Calls `SharedTableRegistry:GetSharedTable`.
@external(javascript, "roblox:method", "GetSharedTable")
pub fn get_shared_table(
  self: Instance(SharedTableRegistry),
  name name: String,
) -> SharedTable

/// Calls `SharedTableRegistry:SetSharedTable`.
@external(javascript, "roblox:method", "SetSharedTable")
pub fn set_shared_table(
  self: Instance(SharedTableRegistry),
  name name: String,
  st st: Option(SharedTable),
) -> Nil
