import roblox/types.{
  type ClassToken, type Instance, type Model, type PVInstance, type WorldModel,
  type WorldRoot,
}

/// Class token for narrowing values to `WorldModel`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(WorldRoot(WorldModel))))) {
  types.class_token("WorldModel")
}

/// Creates a new `WorldModel` instance.
@external(javascript, "roblox:new", "WorldModel")
pub fn new() -> Instance(PVInstance(Model(WorldRoot(WorldModel))))

/// Reads the `UseWorkspaceCollisionGroups` property of `WorldModel`.
@external(javascript, "roblox:get", "UseWorkspaceCollisionGroups")
pub fn use_workspace_collision_groups(
  self: Instance(PVInstance(Model(WorldRoot(WorldModel)))),
) -> Bool

/// Sets the `UseWorkspaceCollisionGroups` property of `WorldModel`.
@external(javascript, "roblox:set", "UseWorkspaceCollisionGroups")
pub fn set_use_workspace_collision_groups(
  self: Instance(PVInstance(Model(WorldRoot(WorldModel)))),
  value value: Bool,
) -> Nil
