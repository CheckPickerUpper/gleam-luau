import roblox/types.{
  type Annotation, type ClassToken, type Exact, type Instance, type Unknown,
}

/// Class token for narrowing values to `Annotation`.
pub fn class() -> ClassToken(Instance(Annotation(Unknown))) {
  types.class_token("Annotation")
}

/// Creates a new `Annotation` instance.
@external(javascript, "roblox:new", "Annotation")
pub fn new() -> Instance(Annotation(Exact))
