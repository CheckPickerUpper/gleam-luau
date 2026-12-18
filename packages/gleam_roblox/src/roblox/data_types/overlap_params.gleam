import roblox/enums/raycast_filter_type
import roblox/types.{type Array, type Instance, type OverlapParams, type Unknown}

/// Constructs an `OverlapParams` with default settings.
@external(javascript, "roblox:call:OverlapParams", "new")
pub fn new() -> OverlapParams

/// Reads the `FilterType` property of `OverlapParams`.
@external(javascript, "roblox:get", "FilterType")
pub fn filter_type(self: OverlapParams) -> raycast_filter_type.RaycastFilterType

/// Sets the `FilterType` property of `OverlapParams`.
@external(javascript, "roblox:set", "FilterType")
pub fn set_filter_type(
  self: OverlapParams,
  value value: raycast_filter_type.RaycastFilterType,
) -> Nil

/// Reads the `FilterDescendantsInstances` property of `OverlapParams`.
@external(javascript, "roblox:get_array", "FilterDescendantsInstances")
pub fn filter_descendants_instances(
  self: OverlapParams,
) -> Array(Instance(Unknown))

/// Sets the `FilterDescendantsInstances` property of `OverlapParams`.
@external(javascript, "roblox:set", "FilterDescendantsInstances")
pub fn set_filter_descendants_instances(
  self: OverlapParams,
  value value: Array(Instance(sub)),
) -> Nil

/// Appends instances to the `OverlapParams` filter list.
@external(javascript, "roblox:method", "AddToFilter")
pub fn add_to_filter(
  self: OverlapParams,
  instances instances: Array(Instance(sub)),
) -> Nil

/// Reads the `MaxParts` property of `OverlapParams`.
@external(javascript, "roblox:get", "MaxParts")
pub fn max_parts(self: OverlapParams) -> Int

/// Sets the `MaxParts` property of `OverlapParams`.
@external(javascript, "roblox:set", "MaxParts")
pub fn set_max_parts(self: OverlapParams, value value: Int) -> Nil

/// Reads the `CollisionGroup` property of `OverlapParams`.
@external(javascript, "roblox:get", "CollisionGroup")
pub fn collision_group(self: OverlapParams) -> String

/// Sets the `CollisionGroup` property of `OverlapParams`.
@external(javascript, "roblox:set", "CollisionGroup")
pub fn set_collision_group(self: OverlapParams, value value: String) -> Nil

/// Reads the `RespectCanCollide` property of `OverlapParams`.
@external(javascript, "roblox:get", "RespectCanCollide")
pub fn respect_can_collide(self: OverlapParams) -> Bool

/// Sets the `RespectCanCollide` property of `OverlapParams`.
@external(javascript, "roblox:set", "RespectCanCollide")
pub fn set_respect_can_collide(self: OverlapParams, value value: Bool) -> Nil

/// Reads the `BruteForceAllSlow` property of `OverlapParams`.
@external(javascript, "roblox:get", "BruteForceAllSlow")
pub fn brute_force_all_slow(self: OverlapParams) -> Bool

/// Sets the `BruteForceAllSlow` property of `OverlapParams`.
@external(javascript, "roblox:set", "BruteForceAllSlow")
pub fn set_brute_force_all_slow(self: OverlapParams, value value: Bool) -> Nil
