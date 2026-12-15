import roblox/types.{
  type ClassToken, type Clothing, type Content, type ContentId, type Instance,
  type Pants,
}

/// Class token for narrowing values to `Pants`.
pub fn class() -> ClassToken(Instance(Clothing(Pants))) {
  types.class_token("Pants")
}

/// Creates a new `Pants` instance.
@external(javascript, "roblox:new", "Pants")
pub fn new() -> Instance(Clothing(Pants))

/// Reads the `PantsTemplate` property of `Pants`.
@external(javascript, "roblox:get", "PantsTemplate")
pub fn pants_template(self: Instance(Clothing(Pants))) -> ContentId

/// Sets the `PantsTemplate` property of `Pants`.
@external(javascript, "roblox:set", "PantsTemplate")
pub fn set_pants_template(
  self: Instance(Clothing(Pants)),
  value value: ContentId,
) -> Nil

/// Reads the `PantsTemplateContent` property of `Pants`.
@external(javascript, "roblox:get", "PantsTemplateContent")
pub fn pants_template_content(self: Instance(Clothing(Pants))) -> Content

/// Sets the `PantsTemplateContent` property of `Pants`.
@external(javascript, "roblox:set", "PantsTemplateContent")
pub fn set_pants_template_content(
  self: Instance(Clothing(Pants)),
  value value: Content,
) -> Nil
