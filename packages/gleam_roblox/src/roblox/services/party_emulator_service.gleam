import roblox/types.{type ClassToken, type Instance, type PartyEmulatorService}

/// Class token for narrowing values to `PartyEmulatorService`.
pub fn class() -> ClassToken(Instance(PartyEmulatorService)) {
  types.class_token("PartyEmulatorService")
}

/// Returns the `PartyEmulatorService` singleton service.
@external(javascript, "roblox:service", "PartyEmulatorService")
pub fn service() -> Instance(PartyEmulatorService)
