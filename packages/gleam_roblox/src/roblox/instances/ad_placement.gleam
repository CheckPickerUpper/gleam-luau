import gleam/option.{type Option}
import roblox/enums/ad_format
import roblox/types.{
  type AdPlacement, type ClassToken, type Content, type Instance, type Unknown,
}

/// Class token for narrowing values to `AdPlacement`.
pub fn class() -> ClassToken(Instance(AdPlacement)) {
  types.class_token("AdPlacement")
}

/// Creates a new `AdPlacement` instance.
@external(javascript, "roblox:new", "AdPlacement")
pub fn new() -> Instance(AdPlacement)

/// Reads the `ActivationInstance` property of `AdPlacement`.
@external(javascript, "roblox:get_option", "ActivationInstance")
pub fn activation_instance(
  self: Instance(AdPlacement),
) -> Option(Instance(Unknown))

/// Sets the `ActivationInstance` property of `AdPlacement`.
@external(javascript, "roblox:set_option", "ActivationInstance")
pub fn set_activation_instance(
  self: Instance(AdPlacement),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `AdFormat` property of `AdPlacement`.
@external(javascript, "roblox:get", "AdFormat")
pub fn ad_format(self: Instance(AdPlacement)) -> ad_format.AdFormat

/// Sets the `AdFormat` property of `AdPlacement`.
@external(javascript, "roblox:set", "AdFormat")
pub fn set_ad_format(
  self: Instance(AdPlacement),
  value value: ad_format.AdFormat,
) -> Nil

/// Reads the `PlacementId` property of `AdPlacement`.
@external(javascript, "roblox:get", "PlacementId")
pub fn placement_id(self: Instance(AdPlacement)) -> Int

/// Sets the `PlacementId` property of `AdPlacement`.
@external(javascript, "roblox:set", "PlacementId")
pub fn set_placement_id(self: Instance(AdPlacement), value value: Int) -> Nil

/// Reads the `RewardId` property of `AdPlacement`.
@external(javascript, "roblox:get", "RewardId")
pub fn reward_id(self: Instance(AdPlacement)) -> String

/// Reads the `RewardImageContent` property of `AdPlacement`.
@external(javascript, "roblox:get", "RewardImageContent")
pub fn reward_image_content(self: Instance(AdPlacement)) -> Content

/// Reads the `RewardName` property of `AdPlacement`.
@external(javascript, "roblox:get", "RewardName")
pub fn reward_name(self: Instance(AdPlacement)) -> String

/// Reads the `Visible` property of `AdPlacement`.
@external(javascript, "roblox:get", "Visible")
pub fn visible(self: Instance(AdPlacement)) -> Bool
