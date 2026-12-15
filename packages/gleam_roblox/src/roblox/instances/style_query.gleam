import roblox/types.{
  type ClassToken, type Instance, type StyleQuery, type Variant,
}

/// Class token for narrowing values to `StyleQuery`.
pub fn class() -> ClassToken(Instance(StyleQuery)) {
  types.class_token("StyleQuery")
}

/// Creates a new `StyleQuery` instance.
@external(javascript, "roblox:new", "StyleQuery")
pub fn new() -> Instance(StyleQuery)

/// Reads the `IsActive` property of `StyleQuery`.
@external(javascript, "roblox:get", "IsActive")
pub fn is_active(self: Instance(StyleQuery)) -> Bool

/// Calls `StyleQuery:GetCondition`.
@external(javascript, "roblox:method", "GetCondition")
pub fn get_condition(self: Instance(StyleQuery), name name: String) -> Variant

/// Calls `StyleQuery:GetConditions`.
@external(javascript, "roblox:method", "GetConditions")
pub fn get_conditions(self: Instance(StyleQuery)) -> Variant

/// Calls `StyleQuery:SetCondition`.
@external(javascript, "roblox:method", "SetCondition")
pub fn set_condition(
  self: Instance(StyleQuery),
  name name: String,
  value value: Variant,
) -> Nil

/// Calls `StyleQuery:SetConditions`.
@external(javascript, "roblox:method", "SetConditions")
pub fn set_conditions(
  self: Instance(StyleQuery),
  conditions conditions: Variant,
) -> Nil
