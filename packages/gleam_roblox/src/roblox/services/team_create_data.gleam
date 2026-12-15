import roblox/types.{type ClassToken, type Instance, type TeamCreateData}

/// Class token for narrowing values to `TeamCreateData`.
pub fn class() -> ClassToken(Instance(TeamCreateData)) {
  types.class_token("TeamCreateData")
}

/// Returns the `TeamCreateData` singleton service.
@external(javascript, "roblox:service", "TeamCreateData")
pub fn service() -> Instance(TeamCreateData)
