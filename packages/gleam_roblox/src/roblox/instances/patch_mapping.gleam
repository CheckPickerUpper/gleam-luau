import roblox/types.{type ClassToken, type Instance, type PatchMapping}

/// Class token for narrowing values to `PatchMapping`.
pub fn class() -> ClassToken(Instance(PatchMapping)) {
  types.class_token("PatchMapping")
}

/// Reads the `FlattenTree` property of `PatchMapping`.
@external(javascript, "roblox:get", "FlattenTree")
pub fn flatten_tree(self: Instance(PatchMapping)) -> Bool

/// Sets the `FlattenTree` property of `PatchMapping`.
@external(javascript, "roblox:set", "FlattenTree")
pub fn set_flatten_tree(self: Instance(PatchMapping), value value: Bool) -> Nil

/// Reads the `PatchId` property of `PatchMapping`.
@external(javascript, "roblox:get", "PatchId")
pub fn patch_id(self: Instance(PatchMapping)) -> String

/// Sets the `PatchId` property of `PatchMapping`.
@external(javascript, "roblox:set", "PatchId")
pub fn set_patch_id(self: Instance(PatchMapping), value value: String) -> Nil

/// Reads the `TargetPath` property of `PatchMapping`.
@external(javascript, "roblox:get", "TargetPath")
pub fn target_path(self: Instance(PatchMapping)) -> String

/// Sets the `TargetPath` property of `PatchMapping`.
@external(javascript, "roblox:set", "TargetPath")
pub fn set_target_path(self: Instance(PatchMapping), value value: String) -> Nil
