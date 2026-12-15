import roblox/types.{
  type BinaryString, type ClassToken, type Content, type ContentId,
  type Instance, type PackageLink,
}

/// Class token for narrowing values to `PackageLink`.
pub fn class() -> ClassToken(Instance(PackageLink)) {
  types.class_token("PackageLink")
}

/// Reads the `DefaultName` property of `PackageLink`.
@external(javascript, "roblox:get", "DefaultName")
pub fn default_name(self: Instance(PackageLink)) -> String

/// Reads the `PackageContent` property of `PackageLink`.
@external(javascript, "roblox:get", "PackageContent")
pub fn package_content(self: Instance(PackageLink)) -> Content

/// Reads the `PackageId` property of `PackageLink`.
@external(javascript, "roblox:get", "PackageId")
pub fn package_id(self: Instance(PackageLink)) -> ContentId

/// Reads the `SerializedDefaultAttributes` property of `PackageLink`.
@external(javascript, "roblox:get", "SerializedDefaultAttributes")
pub fn serialized_default_attributes(
  self: Instance(PackageLink),
) -> BinaryString

/// Reads the `VersionNumber` property of `PackageLink`.
@external(javascript, "roblox:get", "VersionNumber")
pub fn version_number(self: Instance(PackageLink)) -> Int
