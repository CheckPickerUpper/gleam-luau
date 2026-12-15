import roblox/types.{type ClassToken, type Instance, type StudioCallout}

/// Class token for narrowing values to `StudioCallout`.
pub fn class() -> ClassToken(Instance(StudioCallout)) {
  types.class_token("StudioCallout")
}

/// Creates a new `StudioCallout` instance.
@external(javascript, "roblox:new", "StudioCallout")
pub fn new() -> Instance(StudioCallout)
