import roblox/types.{
  type ClassToken, type FlyweightService, type Instance,
  type NonReplicatedCSGDictionaryService,
}

/// Class token for narrowing values to `NonReplicatedCSGDictionaryService`.
pub fn class() -> ClassToken(
  Instance(FlyweightService(NonReplicatedCSGDictionaryService)),
) {
  types.class_token("NonReplicatedCSGDictionaryService")
}

/// Creates a new `NonReplicatedCSGDictionaryService` instance.
@external(javascript, "roblox:new", "NonReplicatedCSGDictionaryService")
pub fn new() -> Instance(FlyweightService(NonReplicatedCSGDictionaryService))

/// Returns the `NonReplicatedCSGDictionaryService` singleton service.
@external(javascript, "roblox:service", "NonReplicatedCSGDictionaryService")
pub fn service() -> Instance(
  FlyweightService(NonReplicatedCSGDictionaryService),
)
