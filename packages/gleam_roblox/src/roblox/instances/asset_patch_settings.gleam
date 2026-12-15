import roblox/types.{type AssetPatchSettings, type ClassToken, type Instance}

/// Class token for narrowing values to `AssetPatchSettings`.
pub fn class() -> ClassToken(Instance(AssetPatchSettings)) {
  types.class_token("AssetPatchSettings")
}

/// Reads the `ContentId` property of `AssetPatchSettings`.
@external(javascript, "roblox:get", "ContentId")
pub fn content_id(self: Instance(AssetPatchSettings)) -> String

/// Sets the `ContentId` property of `AssetPatchSettings`.
@external(javascript, "roblox:set", "ContentId")
pub fn set_content_id(
  self: Instance(AssetPatchSettings),
  value value: String,
) -> Nil

/// Reads the `OutputPath` property of `AssetPatchSettings`.
@external(javascript, "roblox:get", "OutputPath")
pub fn output_path(self: Instance(AssetPatchSettings)) -> String

/// Sets the `OutputPath` property of `AssetPatchSettings`.
@external(javascript, "roblox:set", "OutputPath")
pub fn set_output_path(
  self: Instance(AssetPatchSettings),
  value value: String,
) -> Nil

/// Reads the `PatchId` property of `AssetPatchSettings`.
@external(javascript, "roblox:get", "PatchId")
pub fn patch_id(self: Instance(AssetPatchSettings)) -> String

/// Sets the `PatchId` property of `AssetPatchSettings`.
@external(javascript, "roblox:set", "PatchId")
pub fn set_patch_id(
  self: Instance(AssetPatchSettings),
  value value: String,
) -> Nil
