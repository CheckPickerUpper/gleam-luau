import roblox/types.{type ClassToken, type Instance, type Noise}

/// Class token for narrowing values to `Noise`.
pub fn class() -> ClassToken(Instance(Noise)) {
  types.class_token("Noise")
}

/// Creates a new `Noise` instance.
@external(javascript, "roblox:new", "Noise")
pub fn new() -> Instance(Noise)
