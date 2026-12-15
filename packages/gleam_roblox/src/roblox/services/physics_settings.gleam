import roblox/types.{type ClassToken, type Instance, type PhysicsSettings}

/// Class token for narrowing values to `PhysicsSettings`.
pub fn class() -> ClassToken(Instance(PhysicsSettings)) {
  types.class_token("PhysicsSettings")
}

/// Returns the `PhysicsSettings` singleton service.
@external(javascript, "roblox:service", "PhysicsSettings")
pub fn service() -> Instance(PhysicsSettings)
