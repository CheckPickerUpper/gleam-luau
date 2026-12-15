import roblox/enums/alpha_mode
import roblox/enums/material
import roblox/enums/material_pattern
import roblox/types.{
  type ClassToken, type Color3, type Instance, type MaterialVariant,
  type PhysicalProperties,
}

/// Class token for narrowing values to `MaterialVariant`.
pub fn class() -> ClassToken(Instance(MaterialVariant)) {
  types.class_token("MaterialVariant")
}

/// Creates a new `MaterialVariant` instance.
@external(javascript, "roblox:new", "MaterialVariant")
pub fn new() -> Instance(MaterialVariant)

/// Reads the `AlphaMode` property of `MaterialVariant`.
@external(javascript, "roblox:get", "AlphaMode")
pub fn alpha_mode(self: Instance(MaterialVariant)) -> alpha_mode.AlphaMode

/// Sets the `AlphaMode` property of `MaterialVariant`.
@external(javascript, "roblox:set", "AlphaMode")
pub fn set_alpha_mode(
  self: Instance(MaterialVariant),
  value value: alpha_mode.AlphaMode,
) -> Nil

/// Reads the `BaseMaterial` property of `MaterialVariant`.
@external(javascript, "roblox:get", "BaseMaterial")
pub fn base_material(self: Instance(MaterialVariant)) -> material.Material

/// Reads the `CustomPhysicalProperties` property of `MaterialVariant`.
@external(javascript, "roblox:get", "CustomPhysicalProperties")
pub fn custom_physical_properties(
  self: Instance(MaterialVariant),
) -> PhysicalProperties

/// Sets the `CustomPhysicalProperties` property of `MaterialVariant`.
@external(javascript, "roblox:set", "CustomPhysicalProperties")
pub fn set_custom_physical_properties(
  self: Instance(MaterialVariant),
  value value: PhysicalProperties,
) -> Nil

/// Reads the `EmissiveStrength` property of `MaterialVariant`.
@external(javascript, "roblox:get", "EmissiveStrength")
pub fn emissive_strength(self: Instance(MaterialVariant)) -> Float

/// Sets the `EmissiveStrength` property of `MaterialVariant`.
@external(javascript, "roblox:set", "EmissiveStrength")
pub fn set_emissive_strength(
  self: Instance(MaterialVariant),
  value value: Float,
) -> Nil

/// Reads the `EmissiveTint` property of `MaterialVariant`.
@external(javascript, "roblox:get", "EmissiveTint")
pub fn emissive_tint(self: Instance(MaterialVariant)) -> Color3

/// Sets the `EmissiveTint` property of `MaterialVariant`.
@external(javascript, "roblox:set", "EmissiveTint")
pub fn set_emissive_tint(
  self: Instance(MaterialVariant),
  value value: Color3,
) -> Nil

/// Reads the `MaterialPattern` property of `MaterialVariant`.
@external(javascript, "roblox:get", "MaterialPattern")
pub fn material_pattern(
  self: Instance(MaterialVariant),
) -> material_pattern.MaterialPattern

/// Sets the `MaterialPattern` property of `MaterialVariant`.
@external(javascript, "roblox:set", "MaterialPattern")
pub fn set_material_pattern(
  self: Instance(MaterialVariant),
  value value: material_pattern.MaterialPattern,
) -> Nil

/// Reads the `StudsPerTile` property of `MaterialVariant`.
@external(javascript, "roblox:get", "StudsPerTile")
pub fn studs_per_tile(self: Instance(MaterialVariant)) -> Float

/// Sets the `StudsPerTile` property of `MaterialVariant`.
@external(javascript, "roblox:set", "StudsPerTile")
pub fn set_studs_per_tile(
  self: Instance(MaterialVariant),
  value value: Float,
) -> Nil
