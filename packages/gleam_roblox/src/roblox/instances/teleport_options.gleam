import roblox/types.{
  type ClassToken, type Instance, type TeleportOptions, type Variant,
}

/// Class token for narrowing values to `TeleportOptions`.
pub fn class() -> ClassToken(Instance(TeleportOptions)) {
  types.class_token("TeleportOptions")
}

/// Creates a new `TeleportOptions` instance.
@external(javascript, "roblox:new", "TeleportOptions")
pub fn new() -> Instance(TeleportOptions)

/// Reads the `ForcePublicServer` property of `TeleportOptions`.
@external(javascript, "roblox:get", "ForcePublicServer")
pub fn force_public_server(self: Instance(TeleportOptions)) -> Bool

/// Sets the `ForcePublicServer` property of `TeleportOptions`.
@external(javascript, "roblox:set", "ForcePublicServer")
pub fn set_force_public_server(
  self: Instance(TeleportOptions),
  value value: Bool,
) -> Nil

/// Reads the `ReservedServerId` property of `TeleportOptions`.
@external(javascript, "roblox:get", "ReservedServerId")
pub fn reserved_server_id(self: Instance(TeleportOptions)) -> String

/// Sets the `ReservedServerId` property of `TeleportOptions`.
@external(javascript, "roblox:set", "ReservedServerId")
pub fn set_reserved_server_id(
  self: Instance(TeleportOptions),
  value value: String,
) -> Nil

/// Reads the `ServerInstanceId` property of `TeleportOptions`.
@external(javascript, "roblox:get", "ServerInstanceId")
pub fn server_instance_id(self: Instance(TeleportOptions)) -> String

/// Sets the `ServerInstanceId` property of `TeleportOptions`.
@external(javascript, "roblox:set", "ServerInstanceId")
pub fn set_server_instance_id(
  self: Instance(TeleportOptions),
  value value: String,
) -> Nil

/// Reads the `VipServerId` property of `TeleportOptions`.
@external(javascript, "roblox:get", "VipServerId")
pub fn vip_server_id(self: Instance(TeleportOptions)) -> String

/// Sets the `VipServerId` property of `TeleportOptions`.
@external(javascript, "roblox:set", "VipServerId")
pub fn set_vip_server_id(
  self: Instance(TeleportOptions),
  value value: String,
) -> Nil

/// Calls `TeleportOptions:GetTeleportData`.
@external(javascript, "roblox:method", "GetTeleportData")
pub fn get_teleport_data(self: Instance(TeleportOptions)) -> Variant

/// Calls `TeleportOptions:SetTeleportData`.
@external(javascript, "roblox:method", "SetTeleportData")
pub fn set_teleport_data(
  self: Instance(TeleportOptions),
  teleport_data teleport_data: Variant,
) -> Nil
