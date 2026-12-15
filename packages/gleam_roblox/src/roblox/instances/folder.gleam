import roblox/types.{
  type ClassToken, type Color3, type Content, type Exact, type Folder,
  type Instance, type Unknown,
}

/// Class token for narrowing values to `Folder`.
pub fn class() -> ClassToken(Instance(Folder(Unknown))) {
  types.class_token("Folder")
}

/// Creates a new `Folder` instance.
@external(javascript, "roblox:new", "Folder")
pub fn new() -> Instance(Folder(Exact))

/// Reads the `ExplorerIconContent` property of `Folder`.
@external(javascript, "roblox:get", "ExplorerIconContent")
pub fn explorer_icon_content(self: Instance(Folder(sub))) -> Content

/// Sets the `ExplorerIconContent` property of `Folder`.
@external(javascript, "roblox:set", "ExplorerIconContent")
pub fn set_explorer_icon_content(
  self: Instance(Folder(sub)),
  value value: Content,
) -> Nil

/// Reads the `IconTint` property of `Folder`.
@external(javascript, "roblox:get", "IconTint")
pub fn icon_tint(self: Instance(Folder(sub))) -> Color3

/// Sets the `IconTint` property of `Folder`.
@external(javascript, "roblox:set", "IconTint")
pub fn set_icon_tint(self: Instance(Folder(sub)), value value: Color3) -> Nil
