import roblox/types.{
  type Array, type ClassToken, type Instance, type PhysicsService, type Variant,
}

/// Class token for narrowing values to `PhysicsService`.
pub fn class() -> ClassToken(Instance(PhysicsService)) {
  types.class_token("PhysicsService")
}

/// Returns the `PhysicsService` singleton service.
@external(javascript, "roblox:service", "PhysicsService")
pub fn service() -> Instance(PhysicsService)

/// Calls `PhysicsService:CollisionGroupSetCollidable`.
@external(javascript, "roblox:method", "CollisionGroupSetCollidable")
pub fn collision_group_set_collidable(
  self: Instance(PhysicsService),
  name1 name1: String,
  name2 name2: String,
  collidable collidable: Bool,
) -> Nil

/// Calls `PhysicsService:CollisionGroupsAreCollidable`.
@external(javascript, "roblox:method", "CollisionGroupsAreCollidable")
pub fn collision_groups_are_collidable(
  self: Instance(PhysicsService),
  name1 name1: String,
  name2 name2: String,
) -> Bool

/// Calls `PhysicsService:GetMaxCollisionGroups`.
@external(javascript, "roblox:method", "GetMaxCollisionGroups")
pub fn get_max_collision_groups(self: Instance(PhysicsService)) -> Int

/// Calls `PhysicsService:GetRegisteredCollisionGroups`.
@external(javascript, "roblox:method_array", "GetRegisteredCollisionGroups")
pub fn get_registered_collision_groups(
  self: Instance(PhysicsService),
) -> Array(Variant)

/// Calls `PhysicsService:IsCollisionGroupRegistered`.
@external(javascript, "roblox:method", "IsCollisionGroupRegistered")
pub fn is_collision_group_registered(
  self: Instance(PhysicsService),
  name name: String,
) -> Bool

/// Calls `PhysicsService:RegisterCollisionGroup`.
@external(javascript, "roblox:method", "RegisterCollisionGroup")
pub fn register_collision_group(
  self: Instance(PhysicsService),
  name name: String,
) -> Nil

/// Calls `PhysicsService:RenameCollisionGroup`.
@external(javascript, "roblox:method", "RenameCollisionGroup")
pub fn rename_collision_group(
  self: Instance(PhysicsService),
  from from: String,
  to to: String,
) -> Nil

/// Calls `PhysicsService:UnregisterCollisionGroup`.
@external(javascript, "roblox:method", "UnregisterCollisionGroup")
pub fn unregister_collision_group(
  self: Instance(PhysicsService),
  name name: String,
) -> Nil
