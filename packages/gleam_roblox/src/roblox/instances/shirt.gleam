import roblox/types.{
  type ClassToken, type Clothing, type Content, type ContentId, type Instance,
  type Shirt,
}

/// Class token for narrowing values to `Shirt`.
pub fn class() -> ClassToken(Instance(Clothing(Shirt))) {
  types.class_token("Shirt")
}

/// Creates a new `Shirt` instance.
@external(javascript, "roblox:new", "Shirt")
pub fn new() -> Instance(Clothing(Shirt))

/// Reads the `ShirtTemplate` property of `Shirt`.
@external(javascript, "roblox:get", "ShirtTemplate")
pub fn shirt_template(self: Instance(Clothing(Shirt))) -> ContentId

/// Sets the `ShirtTemplate` property of `Shirt`.
@external(javascript, "roblox:set", "ShirtTemplate")
pub fn set_shirt_template(
  self: Instance(Clothing(Shirt)),
  value value: ContentId,
) -> Nil

/// Reads the `ShirtTemplateContent` property of `Shirt`.
@external(javascript, "roblox:get", "ShirtTemplateContent")
pub fn shirt_template_content(self: Instance(Clothing(Shirt))) -> Content

/// Sets the `ShirtTemplateContent` property of `Shirt`.
@external(javascript, "roblox:set", "ShirtTemplateContent")
pub fn set_shirt_template_content(
  self: Instance(Clothing(Shirt)),
  value value: Content,
) -> Nil
