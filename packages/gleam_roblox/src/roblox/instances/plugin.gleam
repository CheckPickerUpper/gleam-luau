import roblox/types.{type ClassToken, type Instance, type Plugin}

/// Class token for narrowing values to `Plugin`.
pub fn class() -> ClassToken(Instance(Plugin)) {
  types.class_token("Plugin")
}

/// Reads the `CollisionEnabled` property of `Plugin`.
@external(javascript, "roblox:get", "CollisionEnabled")
pub fn collision_enabled(self: Instance(Plugin)) -> Bool

/// Reads the `GridSize` property of `Plugin`.
@external(javascript, "roblox:get", "GridSize")
pub fn grid_size(self: Instance(Plugin)) -> Float
