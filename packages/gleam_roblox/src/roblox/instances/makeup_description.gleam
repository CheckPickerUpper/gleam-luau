import gleam/option.{type Option}
import roblox/enums/makeup_type
import roblox/types.{
  type ClassToken, type Instance, type MakeupDescription, type Unknown,
}

/// Class token for narrowing values to `MakeupDescription`.
pub fn class() -> ClassToken(Instance(MakeupDescription)) {
  types.class_token("MakeupDescription")
}

/// Creates a new `MakeupDescription` instance.
@external(javascript, "roblox:new", "MakeupDescription")
pub fn new() -> Instance(MakeupDescription)

/// Reads the `AssetId` property of `MakeupDescription`.
@external(javascript, "roblox:get", "AssetId")
pub fn asset_id(self: Instance(MakeupDescription)) -> Int

/// Sets the `AssetId` property of `MakeupDescription`.
@external(javascript, "roblox:set", "AssetId")
pub fn set_asset_id(self: Instance(MakeupDescription), value value: Int) -> Nil

/// Reads the `Instance` property of `MakeupDescription`.
@external(javascript, "roblox:get_option", "Instance")
pub fn instance(self: Instance(MakeupDescription)) -> Option(Instance(Unknown))

/// Sets the `Instance` property of `MakeupDescription`.
@external(javascript, "roblox:set_option", "Instance")
pub fn set_instance(
  self: Instance(MakeupDescription),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `MakeupType` property of `MakeupDescription`.
@external(javascript, "roblox:get", "MakeupType")
pub fn makeup_type(self: Instance(MakeupDescription)) -> makeup_type.MakeupType

/// Sets the `MakeupType` property of `MakeupDescription`.
@external(javascript, "roblox:set", "MakeupType")
pub fn set_makeup_type(
  self: Instance(MakeupDescription),
  value value: makeup_type.MakeupType,
) -> Nil

/// Reads the `Order` property of `MakeupDescription`.
@external(javascript, "roblox:get", "Order")
pub fn order(self: Instance(MakeupDescription)) -> Int

/// Sets the `Order` property of `MakeupDescription`.
@external(javascript, "roblox:set", "Order")
pub fn set_order(self: Instance(MakeupDescription), value value: Int) -> Nil

/// Calls `MakeupDescription:GetAppliedInstance`.
@external(javascript, "roblox:method_option", "GetAppliedInstance")
pub fn get_applied_instance(
  self: Instance(MakeupDescription),
) -> Option(Instance(Unknown))
