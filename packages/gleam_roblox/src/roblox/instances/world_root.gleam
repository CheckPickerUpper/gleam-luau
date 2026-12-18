import gleam/option.{type Option}
import roblox/enums/bulk_move_mode
import roblox/types.{
  type Array, type BasePart, type CFrame, type ClassToken, type Instance,
  type Model, type OverlapParams, type PVInstance, type RaycastParams,
  type RaycastResult, type Unknown, type Variant, type Vector3, type WorldRoot,
}

/// Class token for narrowing values to `WorldRoot`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(WorldRoot(Unknown))))) {
  types.class_token("WorldRoot")
}

/// Calls `WorldRoot:ArePartsTouchingOthers`.
@external(javascript, "roblox:method", "ArePartsTouchingOthers")
pub fn are_parts_touching_others(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  part_list part_list: Array(Instance(sub_1)),
  overlap_ignored overlap_ignored: Float,
) -> Bool

/// Calls `WorldRoot:Blockcast`.
@external(javascript, "roblox:method_option", "Blockcast")
pub fn blockcast(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  cframe cframe: CFrame,
  size size: Vector3,
  direction direction: Vector3,
  params params: RaycastParams,
) -> Option(RaycastResult)

/// Calls `WorldRoot:BulkMoveTo`.
@external(javascript, "roblox:method", "BulkMoveTo")
pub fn bulk_move_to(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  part_list part_list: Array(Instance(sub_1)),
  cframe_list cframe_list: Array(Variant),
  event_mode event_mode: bulk_move_mode.BulkMoveMode,
) -> Nil

/// Calls `WorldRoot:CollisionGroupSetCollidable`.
@external(javascript, "roblox:method", "CollisionGroupSetCollidable")
pub fn collision_group_set_collidable(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  name1 name1: String,
  name2 name2: String,
  collidable collidable: Bool,
) -> Nil

/// Calls `WorldRoot:CollisionGroupsAreCollidable`.
@external(javascript, "roblox:method", "CollisionGroupsAreCollidable")
pub fn collision_groups_are_collidable(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  name1 name1: String,
  name2 name2: String,
) -> Bool

/// Calls `WorldRoot:GetMaxCollisionGroups`.
@external(javascript, "roblox:method", "GetMaxCollisionGroups")
pub fn get_max_collision_groups(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
) -> Int

/// Calls `WorldRoot:GetPartBoundsInBox`.
@external(javascript, "roblox:method_array", "GetPartBoundsInBox")
pub fn get_part_bounds_in_box(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  cframe cframe: CFrame,
  size size: Vector3,
  overlap_params overlap_params: OverlapParams,
) -> Array(Instance(Unknown))

/// Calls `WorldRoot:GetPartBoundsInRadius`.
@external(javascript, "roblox:method_array", "GetPartBoundsInRadius")
pub fn get_part_bounds_in_radius(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  position position: Vector3,
  radius radius: Float,
  overlap_params overlap_params: OverlapParams,
) -> Array(Instance(Unknown))

/// Calls `WorldRoot:GetPartsInPart`.
@external(javascript, "roblox:method_array", "GetPartsInPart")
pub fn get_parts_in_part(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  part part: Instance(PVInstance(BasePart(sub_1))),
  overlap_params overlap_params: OverlapParams,
) -> Array(Instance(Unknown))

/// Calls `WorldRoot:GetRegisteredCollisionGroups`.
@external(javascript, "roblox:method_array", "GetRegisteredCollisionGroups")
pub fn get_registered_collision_groups(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
) -> Array(Variant)

/// Calls `WorldRoot:IsCollisionGroupRegistered`.
@external(javascript, "roblox:method", "IsCollisionGroupRegistered")
pub fn is_collision_group_registered(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  name name: String,
) -> Bool

/// Calls `WorldRoot:Raycast`.
@external(javascript, "roblox:method_option", "Raycast")
pub fn raycast(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  origin origin: Vector3,
  direction direction: Vector3,
  raycast_params raycast_params: RaycastParams,
) -> Option(RaycastResult)

/// Calls `WorldRoot:RegisterCollisionGroup`.
@external(javascript, "roblox:method", "RegisterCollisionGroup")
pub fn register_collision_group(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  name name: String,
) -> Nil

/// Calls `WorldRoot:RenameCollisionGroup`.
@external(javascript, "roblox:method", "RenameCollisionGroup")
pub fn rename_collision_group(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  from from: String,
  to to: String,
) -> Nil

/// Calls `WorldRoot:Shapecast`.
@external(javascript, "roblox:method_option", "Shapecast")
pub fn shapecast(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  part part: Instance(PVInstance(BasePart(sub_1))),
  direction direction: Vector3,
  params params: RaycastParams,
  cframe_override cframe_override: Option(CFrame),
  size_override size_override: Option(Vector3),
) -> Option(RaycastResult)

/// Calls `WorldRoot:Spherecast`.
@external(javascript, "roblox:method_option", "Spherecast")
pub fn spherecast(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  position position: Vector3,
  radius radius: Float,
  direction direction: Vector3,
  params params: RaycastParams,
) -> Option(RaycastResult)

/// Calls `WorldRoot:UnregisterCollisionGroup`.
@external(javascript, "roblox:method", "UnregisterCollisionGroup")
pub fn unregister_collision_group(
  self: Instance(PVInstance(Model(WorldRoot(sub)))),
  name name: String,
) -> Nil
