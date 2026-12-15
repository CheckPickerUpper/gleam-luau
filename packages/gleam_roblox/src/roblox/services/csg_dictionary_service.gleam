import roblox/types.{
  type CSGDictionaryService, type ClassToken, type FlyweightService,
  type Instance,
}

/// Class token for narrowing values to `CSGDictionaryService`.
pub fn class() -> ClassToken(Instance(FlyweightService(CSGDictionaryService))) {
  types.class_token("CSGDictionaryService")
}

/// Creates a new `CSGDictionaryService` instance.
@external(javascript, "roblox:new", "CSGDictionaryService")
pub fn new() -> Instance(FlyweightService(CSGDictionaryService))

/// Returns the `CSGDictionaryService` singleton service.
@external(javascript, "roblox:service", "CSGDictionaryService")
pub fn service() -> Instance(FlyweightService(CSGDictionaryService))
