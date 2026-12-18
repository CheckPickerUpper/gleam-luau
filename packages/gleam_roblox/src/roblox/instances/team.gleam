import roblox/types.{
  type Array, type BrickColor, type ClassToken, type Connection, type Instance,
  type Player, type Team, type Unknown, type Yield,
}

/// Class token for narrowing values to `Team`.
pub fn class() -> ClassToken(Instance(Team)) {
  types.class_token("Team")
}

/// Creates a new `Team` instance.
@external(javascript, "roblox:new", "Team")
pub fn new() -> Instance(Team)

/// Reads the `AutoAssignable` property of `Team`.
@external(javascript, "roblox:get", "AutoAssignable")
pub fn auto_assignable(self: Instance(Team)) -> Bool

/// Sets the `AutoAssignable` property of `Team`.
@external(javascript, "roblox:set", "AutoAssignable")
pub fn set_auto_assignable(self: Instance(Team), value value: Bool) -> Nil

/// Reads the `TeamColor` property of `Team`.
@external(javascript, "roblox:get", "TeamColor")
pub fn team_color(self: Instance(Team)) -> BrickColor

/// Sets the `TeamColor` property of `Team`.
@external(javascript, "roblox:set", "TeamColor")
pub fn set_team_color(self: Instance(Team), value value: BrickColor) -> Nil

/// Calls `Team:GetPlayers`.
@external(javascript, "roblox:method_array", "GetPlayers")
pub fn get_players(self: Instance(Team)) -> Array(Instance(Unknown))

/// Connects to the `Team.PlayerAdded` event.
@external(javascript, "roblox:event_connect", "PlayerAdded")
pub fn on_player_added(
  self: Instance(Team),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `Team.PlayerAdded` event.
@external(javascript, "roblox:event_once", "PlayerAdded")
pub fn once_player_added(
  self: Instance(Team),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `Team.PlayerAdded` fires.
@external(javascript, "roblox:event_wait", "PlayerAdded")
pub fn wait_player_added(self: Instance(Team), yield: Yield) -> Instance(Player)

/// Connects to the `Team.PlayerRemoved` event.
@external(javascript, "roblox:event_connect", "PlayerRemoved")
pub fn on_player_removed(
  self: Instance(Team),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `Team.PlayerRemoved` event.
@external(javascript, "roblox:event_once", "PlayerRemoved")
pub fn once_player_removed(
  self: Instance(Team),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `Team.PlayerRemoved` fires.
@external(javascript, "roblox:event_wait", "PlayerRemoved")
pub fn wait_player_removed(
  self: Instance(Team),
  yield: Yield,
) -> Instance(Player)
