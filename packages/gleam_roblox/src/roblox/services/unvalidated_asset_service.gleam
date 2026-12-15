import roblox/types.{
  type ClassToken, type Instance, type UnvalidatedAssetService,
}

/// Class token for narrowing values to `UnvalidatedAssetService`.
pub fn class() -> ClassToken(Instance(UnvalidatedAssetService)) {
  types.class_token("UnvalidatedAssetService")
}

/// Returns the `UnvalidatedAssetService` singleton service.
@external(javascript, "roblox:service", "UnvalidatedAssetService")
pub fn service() -> Instance(UnvalidatedAssetService)
