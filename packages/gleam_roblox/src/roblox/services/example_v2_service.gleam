import roblox/types.{type ClassToken, type ExampleV2Service, type Instance}

/// Class token for narrowing values to `ExampleV2Service`.
pub fn class() -> ClassToken(Instance(ExampleV2Service)) {
  types.class_token("ExampleV2Service")
}

/// Returns the `ExampleV2Service` singleton service.
@external(javascript, "roblox:service", "ExampleV2Service")
pub fn service() -> Instance(ExampleV2Service)
