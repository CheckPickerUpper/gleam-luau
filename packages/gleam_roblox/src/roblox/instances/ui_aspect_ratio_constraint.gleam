import roblox/enums/aspect_type
import roblox/enums/dominant_axis
import roblox/types.{
  type ClassToken, type Instance, type UIAspectRatioConstraint,
}

/// Class token for narrowing values to `UIAspectRatioConstraint`.
pub fn class() -> ClassToken(Instance(UIAspectRatioConstraint)) {
  types.class_token("UIAspectRatioConstraint")
}

/// Creates a new `UIAspectRatioConstraint` instance.
@external(javascript, "roblox:new", "UIAspectRatioConstraint")
pub fn new() -> Instance(UIAspectRatioConstraint)

/// Reads the `AspectRatio` property of `UIAspectRatioConstraint`.
@external(javascript, "roblox:get", "AspectRatio")
pub fn aspect_ratio(self: Instance(UIAspectRatioConstraint)) -> Float

/// Sets the `AspectRatio` property of `UIAspectRatioConstraint`.
@external(javascript, "roblox:set", "AspectRatio")
pub fn set_aspect_ratio(
  self: Instance(UIAspectRatioConstraint),
  value value: Float,
) -> Nil

/// Reads the `AspectType` property of `UIAspectRatioConstraint`.
@external(javascript, "roblox:get", "AspectType")
pub fn aspect_type(
  self: Instance(UIAspectRatioConstraint),
) -> aspect_type.AspectType

/// Sets the `AspectType` property of `UIAspectRatioConstraint`.
@external(javascript, "roblox:set", "AspectType")
pub fn set_aspect_type(
  self: Instance(UIAspectRatioConstraint),
  value value: aspect_type.AspectType,
) -> Nil

/// Reads the `DominantAxis` property of `UIAspectRatioConstraint`.
@external(javascript, "roblox:get", "DominantAxis")
pub fn dominant_axis(
  self: Instance(UIAspectRatioConstraint),
) -> dominant_axis.DominantAxis

/// Sets the `DominantAxis` property of `UIAspectRatioConstraint`.
@external(javascript, "roblox:set", "DominantAxis")
pub fn set_dominant_axis(
  self: Instance(UIAspectRatioConstraint),
  value value: dominant_axis.DominantAxis,
) -> Nil
