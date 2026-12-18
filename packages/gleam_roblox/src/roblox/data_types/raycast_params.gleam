import roblox/enums/raycast_filter_type
import roblox/types.{type Array, type Instance, type RaycastParams, type Unknown}

/// Constructs a `RaycastParams` with default settings.
@external(javascript, "roblox:call:RaycastParams", "new")
pub fn new() -> RaycastParams

/// Reads the `FilterType` property of `RaycastParams`.
@external(javascript, "roblox:get", "FilterType")
pub fn filter_type(self: RaycastParams) -> raycast_filter_type.RaycastFilterType

/// Sets the `FilterType` property of `RaycastParams`.
@external(javascript, "roblox:set", "FilterType")
pub fn set_filter_type(
  self: RaycastParams,
  value value: raycast_filter_type.RaycastFilterType,
) -> Nil

/// Reads the `FilterDescendantsInstances` property of `RaycastParams`.
@external(javascript, "roblox:get_array", "FilterDescendantsInstances")
pub fn filter_descendants_instances(
  self: RaycastParams,
) -> Array(Instance(Unknown))

/// Sets the `FilterDescendantsInstances` property of `RaycastParams`.
@external(javascript, "roblox:set", "FilterDescendantsInstances")
pub fn set_filter_descendants_instances(
  self: RaycastParams,
  value value: Array(Instance(sub)),
) -> Nil

/// Appends instances to the `RaycastParams` filter list.
@external(javascript, "roblox:method", "AddToFilter")
pub fn add_to_filter(
  self: RaycastParams,
  instances instances: Array(Instance(sub)),
) -> Nil

/// Reads the `IgnoreWater` property of `RaycastParams`.
@external(javascript, "roblox:get", "IgnoreWater")
pub fn ignore_water(self: RaycastParams) -> Bool

/// Sets the `IgnoreWater` property of `RaycastParams`.
@external(javascript, "roblox:set", "IgnoreWater")
pub fn set_ignore_water(self: RaycastParams, value value: Bool) -> Nil

/// Reads the `CollisionGroup` property of `RaycastParams`.
@external(javascript, "roblox:get", "CollisionGroup")
pub fn collision_group(self: RaycastParams) -> String

/// Sets the `CollisionGroup` property of `RaycastParams`.
@external(javascript, "roblox:set", "CollisionGroup")
pub fn set_collision_group(self: RaycastParams, value value: String) -> Nil

/// Reads the `RespectCanCollide` property of `RaycastParams`.
@external(javascript, "roblox:get", "RespectCanCollide")
pub fn respect_can_collide(self: RaycastParams) -> Bool

/// Sets the `RespectCanCollide` property of `RaycastParams`.
@external(javascript, "roblox:set", "RespectCanCollide")
pub fn set_respect_can_collide(self: RaycastParams, value value: Bool) -> Nil

/// Reads the `BruteForceAllSlow` property of `RaycastParams`.
@external(javascript, "roblox:get", "BruteForceAllSlow")
pub fn brute_force_all_slow(self: RaycastParams) -> Bool

/// Sets the `BruteForceAllSlow` property of `RaycastParams`.
@external(javascript, "roblox:set", "BruteForceAllSlow")
pub fn set_brute_force_all_slow(self: RaycastParams, value value: Bool) -> Nil
