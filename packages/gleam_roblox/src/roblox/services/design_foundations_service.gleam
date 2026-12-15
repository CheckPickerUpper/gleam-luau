import roblox/types.{
  type ClassToken, type DesignFoundationsService, type Instance,
}

/// Class token for narrowing values to `DesignFoundationsService`.
pub fn class() -> ClassToken(Instance(DesignFoundationsService)) {
  types.class_token("DesignFoundationsService")
}

/// Returns the `DesignFoundationsService` singleton service.
@external(javascript, "roblox:service", "DesignFoundationsService")
pub fn service() -> Instance(DesignFoundationsService)
