import roblox/enums/accessory_type
import roblox/types.{
  type Accessory, type Accoutrement, type ClassToken, type Instance,
}

/// Class token for narrowing values to `Accessory`.
pub fn class() -> ClassToken(Instance(Accoutrement(Accessory))) {
  types.class_token("Accessory")
}

/// Creates a new `Accessory` instance.
@external(javascript, "roblox:new", "Accessory")
pub fn new() -> Instance(Accoutrement(Accessory))

/// Reads the `AccessoryType` property of `Accessory`.
@external(javascript, "roblox:get", "AccessoryType")
pub fn accessory_type(
  self: Instance(Accoutrement(Accessory)),
) -> accessory_type.AccessoryType

/// Sets the `AccessoryType` property of `Accessory`.
@external(javascript, "roblox:set", "AccessoryType")
pub fn set_accessory_type(
  self: Instance(Accoutrement(Accessory)),
  value value: accessory_type.AccessoryType,
) -> Nil
