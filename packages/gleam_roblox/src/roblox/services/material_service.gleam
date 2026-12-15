import gleam/option.{type Option}
import roblox/enums/material
import roblox/types.{
  type ClassToken, type Instance, type MaterialService, type MaterialVariant,
}

/// Class token for narrowing values to `MaterialService`.
pub fn class() -> ClassToken(Instance(MaterialService)) {
  types.class_token("MaterialService")
}

/// Returns the `MaterialService` singleton service.
@external(javascript, "roblox:service", "MaterialService")
pub fn service() -> Instance(MaterialService)

/// Calls `MaterialService:GetBaseMaterialOverride`.
@external(javascript, "roblox:method", "GetBaseMaterialOverride")
pub fn get_base_material_override(
  self: Instance(MaterialService),
  material material: material.Material,
) -> String

/// Calls `MaterialService:GetMaterialVariant`.
@external(javascript, "roblox:method_option", "GetMaterialVariant")
pub fn get_material_variant(
  self: Instance(MaterialService),
  material material: material.Material,
  name name: String,
) -> Option(Instance(MaterialVariant))

/// Calls `MaterialService:SetBaseMaterialOverride`.
@external(javascript, "roblox:method", "SetBaseMaterialOverride")
pub fn set_base_material_override(
  self: Instance(MaterialService),
  material material: material.Material,
  name name: String,
) -> Nil
