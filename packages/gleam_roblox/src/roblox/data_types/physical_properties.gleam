import roblox/enums/material
import roblox/types.{type PhysicalProperties}

/// Constructs `PhysicalProperties` with explicit density, friction, elasticity, and weights.
@external(javascript, "roblox:call:PhysicalProperties", "new")
pub fn new(
  density density: Float,
  friction friction: Float,
  elasticity elasticity: Float,
  friction_weight friction_weight: Float,
  elasticity_weight elasticity_weight: Float,
) -> PhysicalProperties

/// Constructs default `PhysicalProperties` for a Roblox `Material`.
@external(javascript, "roblox:call:PhysicalProperties", "new")
pub fn from_material(material: material.Material) -> PhysicalProperties

/// Returns the density of a `PhysicalProperties` value.
@external(javascript, "roblox:get", "Density")
pub fn density(self: PhysicalProperties) -> Float

/// Returns the friction coefficient of a `PhysicalProperties` value.
@external(javascript, "roblox:get", "Friction")
pub fn friction(self: PhysicalProperties) -> Float

/// Returns the elasticity coefficient of a `PhysicalProperties` value.
@external(javascript, "roblox:get", "Elasticity")
pub fn elasticity(self: PhysicalProperties) -> Float

/// Returns the friction weight of a `PhysicalProperties` value.
@external(javascript, "roblox:get", "FrictionWeight")
pub fn friction_weight(self: PhysicalProperties) -> Float

/// Returns the elasticity weight of a `PhysicalProperties` value.
@external(javascript, "roblox:get", "ElasticityWeight")
pub fn elasticity_weight(self: PhysicalProperties) -> Float
