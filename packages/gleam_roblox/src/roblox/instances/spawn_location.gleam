import roblox/types.{
  type BasePart, type BrickColor, type ClassToken, type Instance,
  type PVInstance, type Part, type SpawnLocation,
}

/// Class token for narrowing values to `SpawnLocation`.
pub fn class() -> ClassToken(
  Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) {
  types.class_token("SpawnLocation")
}

/// Creates a new `SpawnLocation` instance.
@external(javascript, "roblox:new", "SpawnLocation")
pub fn new() -> Instance(PVInstance(BasePart(Part(SpawnLocation))))

/// Reads the `AllowTeamChangeOnTouch` property of `SpawnLocation`.
@external(javascript, "roblox:get", "AllowTeamChangeOnTouch")
pub fn allow_team_change_on_touch(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) -> Bool

/// Sets the `AllowTeamChangeOnTouch` property of `SpawnLocation`.
@external(javascript, "roblox:set", "AllowTeamChangeOnTouch")
pub fn set_allow_team_change_on_touch(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
  value value: Bool,
) -> Nil

/// Reads the `Duration` property of `SpawnLocation`.
@external(javascript, "roblox:get", "Duration")
pub fn duration(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) -> Int

/// Sets the `Duration` property of `SpawnLocation`.
@external(javascript, "roblox:set", "Duration")
pub fn set_duration(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
  value value: Int,
) -> Nil

/// Reads the `Enabled` property of `SpawnLocation`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) -> Bool

/// Sets the `Enabled` property of `SpawnLocation`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
  value value: Bool,
) -> Nil

/// Reads the `Neutral` property of `SpawnLocation`.
@external(javascript, "roblox:get", "Neutral")
pub fn neutral(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) -> Bool

/// Sets the `Neutral` property of `SpawnLocation`.
@external(javascript, "roblox:set", "Neutral")
pub fn set_neutral(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
  value value: Bool,
) -> Nil

/// Reads the `TeamColor` property of `SpawnLocation`.
@external(javascript, "roblox:get", "TeamColor")
pub fn team_color(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
) -> BrickColor

/// Sets the `TeamColor` property of `SpawnLocation`.
@external(javascript, "roblox:set", "TeamColor")
pub fn set_team_color(
  self: Instance(PVInstance(BasePart(Part(SpawnLocation)))),
  value value: BrickColor,
) -> Nil
