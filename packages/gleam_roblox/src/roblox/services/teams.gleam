import roblox/types.{
  type Array, type ClassToken, type Instance, type Teams, type Unknown,
}

/// Class token for narrowing values to `Teams`.
pub fn class() -> ClassToken(Instance(Teams)) {
  types.class_token("Teams")
}

/// Returns the `Teams` singleton service.
@external(javascript, "roblox:service", "Teams")
pub fn service() -> Instance(Teams)

/// Calls `Teams:GetTeams`.
@external(javascript, "roblox:method_array", "GetTeams")
pub fn get_teams(self: Instance(Teams)) -> Array(Instance(Unknown))
