import roblox/types.{
  type BasePart, type ClassToken, type Folder, type GeneratedFolder,
  type Instance, type PVInstance,
}

/// Class token for narrowing values to `GeneratedFolder`.
pub fn class() -> ClassToken(Instance(Folder(GeneratedFolder))) {
  types.class_token("GeneratedFolder")
}

/// Creates a new `GeneratedFolder` instance.
@external(javascript, "roblox:new", "GeneratedFolder")
pub fn new() -> Instance(Folder(GeneratedFolder))

/// Calls `GeneratedFolder:SetPrimaryPart`.
@external(javascript, "roblox:method", "SetPrimaryPart")
pub fn set_primary_part(
  self: Instance(Folder(GeneratedFolder)),
  part part: Instance(PVInstance(BasePart(sub_1))),
) -> Nil
