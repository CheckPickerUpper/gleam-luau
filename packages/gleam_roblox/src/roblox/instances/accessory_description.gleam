import gleam/option.{type Option}
import roblox/enums/accessory_type
import roblox/types.{
  type AccessoryDescription, type ClassToken, type Instance, type Unknown,
  type Vector3,
}

/// Class token for narrowing values to `AccessoryDescription`.
pub fn class() -> ClassToken(Instance(AccessoryDescription)) {
  types.class_token("AccessoryDescription")
}

/// Creates a new `AccessoryDescription` instance.
@external(javascript, "roblox:new", "AccessoryDescription")
pub fn new() -> Instance(AccessoryDescription)

/// Reads the `AccessoryType` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "AccessoryType")
pub fn accessory_type(
  self: Instance(AccessoryDescription),
) -> accessory_type.AccessoryType

/// Sets the `AccessoryType` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "AccessoryType")
pub fn set_accessory_type(
  self: Instance(AccessoryDescription),
  value value: accessory_type.AccessoryType,
) -> Nil

/// Reads the `AssetId` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "AssetId")
pub fn asset_id(self: Instance(AccessoryDescription)) -> Int

/// Sets the `AssetId` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "AssetId")
pub fn set_asset_id(
  self: Instance(AccessoryDescription),
  value value: Int,
) -> Nil

/// Reads the `Instance` property of `AccessoryDescription`.
@external(javascript, "roblox:get_option", "Instance")
pub fn instance(
  self: Instance(AccessoryDescription),
) -> Option(Instance(Unknown))

/// Sets the `Instance` property of `AccessoryDescription`.
@external(javascript, "roblox:set_option", "Instance")
pub fn set_instance(
  self: Instance(AccessoryDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `IsLayered` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "IsLayered")
pub fn is_layered(self: Instance(AccessoryDescription)) -> Bool

/// Sets the `IsLayered` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "IsLayered")
pub fn set_is_layered(
  self: Instance(AccessoryDescription),
  value value: Bool,
) -> Nil

/// Reads the `Order` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "Order")
pub fn order(self: Instance(AccessoryDescription)) -> Int

/// Sets the `Order` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "Order")
pub fn set_order(self: Instance(AccessoryDescription), value value: Int) -> Nil

/// Reads the `Position` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "Position")
pub fn position(self: Instance(AccessoryDescription)) -> Vector3

/// Sets the `Position` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "Position")
pub fn set_position(
  self: Instance(AccessoryDescription),
  value value: Vector3,
) -> Nil

/// Reads the `Rotation` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(AccessoryDescription)) -> Vector3

/// Sets the `Rotation` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(
  self: Instance(AccessoryDescription),
  value value: Vector3,
) -> Nil

/// Reads the `Scale` property of `AccessoryDescription`.
@external(javascript, "roblox:get", "Scale")
pub fn scale(self: Instance(AccessoryDescription)) -> Vector3

/// Sets the `Scale` property of `AccessoryDescription`.
@external(javascript, "roblox:set", "Scale")
pub fn set_scale(
  self: Instance(AccessoryDescription),
  value value: Vector3,
) -> Nil

/// Calls `AccessoryDescription:GetAppliedInstance`.
@external(javascript, "roblox:method_option", "GetAppliedInstance")
pub fn get_applied_instance(
  self: Instance(AccessoryDescription),
) -> Option(Instance(Unknown))
