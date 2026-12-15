import roblox/types.{
  type Accoutrement, type CFrame, type ClassToken, type Exact, type Instance,
  type Unknown,
}

/// Class token for narrowing values to `Accoutrement`.
pub fn class() -> ClassToken(Instance(Accoutrement(Unknown))) {
  types.class_token("Accoutrement")
}

/// Creates a new `Accoutrement` instance.
@external(javascript, "roblox:new", "Accoutrement")
pub fn new() -> Instance(Accoutrement(Exact))

/// Reads the `AttachmentPoint` property of `Accoutrement`.
@external(javascript, "roblox:get", "AttachmentPoint")
pub fn attachment_point(self: Instance(Accoutrement(sub))) -> CFrame

/// Sets the `AttachmentPoint` property of `Accoutrement`.
@external(javascript, "roblox:set", "AttachmentPoint")
pub fn set_attachment_point(
  self: Instance(Accoutrement(sub)),
  value value: CFrame,
) -> Nil
