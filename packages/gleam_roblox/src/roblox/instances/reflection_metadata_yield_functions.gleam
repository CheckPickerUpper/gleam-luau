import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataYieldFunctions,
}

/// Class token for narrowing values to `ReflectionMetadataYieldFunctions`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataYieldFunctions)) {
  types.class_token("ReflectionMetadataYieldFunctions")
}

/// Creates a new `ReflectionMetadataYieldFunctions` instance.
@external(javascript, "roblox:new", "ReflectionMetadataYieldFunctions")
pub fn new() -> Instance(ReflectionMetadataYieldFunctions)
