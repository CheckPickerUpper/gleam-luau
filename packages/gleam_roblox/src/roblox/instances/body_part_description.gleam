import gleam/option.{type Option}
import roblox/enums/body_part
import roblox/types.{
  type BodyPartDescription, type ClassToken, type Color3, type Instance,
  type Unknown,
}

/// Class token for narrowing values to `BodyPartDescription`.
pub fn class() -> ClassToken(Instance(BodyPartDescription)) {
  types.class_token("BodyPartDescription")
}

/// Creates a new `BodyPartDescription` instance.
@external(javascript, "roblox:new", "BodyPartDescription")
pub fn new() -> Instance(BodyPartDescription)

/// Reads the `AssetId` property of `BodyPartDescription`.
@external(javascript, "roblox:get", "AssetId")
pub fn asset_id(self: Instance(BodyPartDescription)) -> Int

/// Sets the `AssetId` property of `BodyPartDescription`.
@external(javascript, "roblox:set", "AssetId")
pub fn set_asset_id(
  self: Instance(BodyPartDescription),
  value value: Int,
) -> Nil

/// Reads the `BodyPart` property of `BodyPartDescription`.
@external(javascript, "roblox:get", "BodyPart")
pub fn body_part(self: Instance(BodyPartDescription)) -> body_part.BodyPart

/// Sets the `BodyPart` property of `BodyPartDescription`.
@external(javascript, "roblox:set", "BodyPart")
pub fn set_body_part(
  self: Instance(BodyPartDescription),
  value value: body_part.BodyPart,
) -> Nil

/// Reads the `Color` property of `BodyPartDescription`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(BodyPartDescription)) -> Color3

/// Sets the `Color` property of `BodyPartDescription`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(
  self: Instance(BodyPartDescription),
  value value: Color3,
) -> Nil

/// Reads the `HeadShape` property of `BodyPartDescription`.
@external(javascript, "roblox:get", "HeadShape")
pub fn head_shape(self: Instance(BodyPartDescription)) -> String

/// Sets the `HeadShape` property of `BodyPartDescription`.
@external(javascript, "roblox:set", "HeadShape")
pub fn set_head_shape(
  self: Instance(BodyPartDescription),
  value value: String,
) -> Nil

/// Reads the `Instance` property of `BodyPartDescription`.
@external(javascript, "roblox:get_option", "Instance")
pub fn instance(
  self: Instance(BodyPartDescription),
) -> Option(Instance(Unknown))

/// Sets the `Instance` property of `BodyPartDescription`.
@external(javascript, "roblox:set_option", "Instance")
pub fn set_instance(
  self: Instance(BodyPartDescription),
  value value: Option(Instance(sub_1)),
) -> Nil
