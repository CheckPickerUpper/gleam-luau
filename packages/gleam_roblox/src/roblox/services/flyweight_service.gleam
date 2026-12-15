import roblox/types.{
  type ClassToken, type Exact, type FlyweightService, type Instance,
  type Unknown,
}

/// Class token for narrowing values to `FlyweightService`.
pub fn class() -> ClassToken(Instance(FlyweightService(Unknown))) {
  types.class_token("FlyweightService")
}

/// Creates a new `FlyweightService` instance.
@external(javascript, "roblox:new", "FlyweightService")
pub fn new() -> Instance(FlyweightService(Exact))

/// Returns the `FlyweightService` singleton service.
@external(javascript, "roblox:service", "FlyweightService")
pub fn service() -> Instance(FlyweightService(Exact))
