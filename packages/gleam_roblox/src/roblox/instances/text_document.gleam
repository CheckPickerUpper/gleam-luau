import roblox/types.{
  type ClassToken, type Content, type Instance, type TextDocument, type Yield,
}

/// Class token for narrowing values to `TextDocument`.
pub fn class() -> ClassToken(Instance(TextDocument)) {
  types.class_token("TextDocument")
}

/// Creates a new `TextDocument` instance.
@external(javascript, "roblox:new", "TextDocument")
pub fn new() -> Instance(TextDocument)

/// Reads the `TextContent` property of `TextDocument`.
@external(javascript, "roblox:get", "TextContent")
pub fn text_content(self: Instance(TextDocument)) -> Content

/// Sets the `TextContent` property of `TextDocument`.
@external(javascript, "roblox:set", "TextContent")
pub fn set_text_content(
  self: Instance(TextDocument),
  value value: Content,
) -> Nil

/// Calls `TextDocument:ReadAsync`.
@external(javascript, "roblox:yield_method", "ReadAsync")
pub fn read_async(self: Instance(TextDocument), yield yield: Yield) -> String
