import roblox/types.{
  type ClassToken, type Instance, type ReflectionMetadataItem, type Unknown,
}

/// Class token for narrowing values to `ReflectionMetadataItem`.
pub fn class() -> ClassToken(Instance(ReflectionMetadataItem(Unknown))) {
  types.class_token("ReflectionMetadataItem")
}

/// Reads the `Browsable` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "Browsable")
pub fn browsable(self: Instance(ReflectionMetadataItem(sub))) -> Bool

/// Sets the `Browsable` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "Browsable")
pub fn set_browsable(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Bool,
) -> Nil

/// Reads the `ClassCategory` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "ClassCategory")
pub fn class_category(self: Instance(ReflectionMetadataItem(sub))) -> String

/// Sets the `ClassCategory` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "ClassCategory")
pub fn set_class_category(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: String,
) -> Nil

/// Reads the `ClientOnly` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "ClientOnly")
pub fn client_only(self: Instance(ReflectionMetadataItem(sub))) -> Bool

/// Sets the `ClientOnly` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "ClientOnly")
pub fn set_client_only(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Bool,
) -> Nil

/// Reads the `Constraint` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "Constraint")
pub fn constraint(self: Instance(ReflectionMetadataItem(sub))) -> String

/// Sets the `Constraint` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "Constraint")
pub fn set_constraint(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: String,
) -> Nil

/// Reads the `Deprecated` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "Deprecated")
pub fn deprecated(self: Instance(ReflectionMetadataItem(sub))) -> Bool

/// Sets the `Deprecated` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "Deprecated")
pub fn set_deprecated(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Bool,
) -> Nil

/// Reads the `EditingDisabled` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "EditingDisabled")
pub fn editing_disabled(self: Instance(ReflectionMetadataItem(sub))) -> Bool

/// Sets the `EditingDisabled` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "EditingDisabled")
pub fn set_editing_disabled(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Bool,
) -> Nil

/// Reads the `EditorType` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "EditorType")
pub fn editor_type(self: Instance(ReflectionMetadataItem(sub))) -> String

/// Sets the `EditorType` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "EditorType")
pub fn set_editor_type(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: String,
) -> Nil

/// Reads the `FFlag` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "FFlag")
pub fn f_flag(self: Instance(ReflectionMetadataItem(sub))) -> String

/// Sets the `FFlag` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "FFlag")
pub fn set_f_flag(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: String,
) -> Nil

/// Reads the `IsBackend` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "IsBackend")
pub fn is_backend(self: Instance(ReflectionMetadataItem(sub))) -> Bool

/// Sets the `IsBackend` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "IsBackend")
pub fn set_is_backend(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Bool,
) -> Nil

/// Reads the `PropertyOrder` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "PropertyOrder")
pub fn property_order(self: Instance(ReflectionMetadataItem(sub))) -> Int

/// Sets the `PropertyOrder` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "PropertyOrder")
pub fn set_property_order(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Int,
) -> Nil

/// Reads the `ScriptContext` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "ScriptContext")
pub fn script_context(self: Instance(ReflectionMetadataItem(sub))) -> String

/// Sets the `ScriptContext` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "ScriptContext")
pub fn set_script_context(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: String,
) -> Nil

/// Reads the `ServerOnly` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "ServerOnly")
pub fn server_only(self: Instance(ReflectionMetadataItem(sub))) -> Bool

/// Sets the `ServerOnly` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "ServerOnly")
pub fn set_server_only(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Bool,
) -> Nil

/// Reads the `SliderScaling` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "SliderScaling")
pub fn slider_scaling(self: Instance(ReflectionMetadataItem(sub))) -> String

/// Sets the `SliderScaling` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "SliderScaling")
pub fn set_slider_scaling(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: String,
) -> Nil

/// Reads the `UIMaximum` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "UIMaximum")
pub fn ui_maximum(self: Instance(ReflectionMetadataItem(sub))) -> Float

/// Sets the `UIMaximum` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "UIMaximum")
pub fn set_ui_maximum(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Float,
) -> Nil

/// Reads the `UIMinimum` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "UIMinimum")
pub fn ui_minimum(self: Instance(ReflectionMetadataItem(sub))) -> Float

/// Sets the `UIMinimum` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "UIMinimum")
pub fn set_ui_minimum(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Float,
) -> Nil

/// Reads the `UINumTicks` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:get", "UINumTicks")
pub fn ui_num_ticks(self: Instance(ReflectionMetadataItem(sub))) -> Float

/// Sets the `UINumTicks` property of `ReflectionMetadataItem`.
@external(javascript, "roblox:set", "UINumTicks")
pub fn set_ui_num_ticks(
  self: Instance(ReflectionMetadataItem(sub)),
  value value: Float,
) -> Nil
