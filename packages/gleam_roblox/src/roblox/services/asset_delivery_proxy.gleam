import roblox/types.{type AssetDeliveryProxy, type ClassToken, type Instance}

/// Class token for narrowing values to `AssetDeliveryProxy`.
pub fn class() -> ClassToken(Instance(AssetDeliveryProxy)) {
  types.class_token("AssetDeliveryProxy")
}

/// Returns the `AssetDeliveryProxy` singleton service.
@external(javascript, "roblox:service", "AssetDeliveryProxy")
pub fn service() -> Instance(AssetDeliveryProxy)

/// Reads the `Interface` property of `AssetDeliveryProxy`.
@external(javascript, "roblox:get", "Interface")
pub fn interface(self: Instance(AssetDeliveryProxy)) -> String

/// Sets the `Interface` property of `AssetDeliveryProxy`.
@external(javascript, "roblox:set", "Interface")
pub fn set_interface(
  self: Instance(AssetDeliveryProxy),
  value value: String,
) -> Nil

/// Reads the `Port` property of `AssetDeliveryProxy`.
@external(javascript, "roblox:get", "Port")
pub fn port(self: Instance(AssetDeliveryProxy)) -> Int

/// Sets the `Port` property of `AssetDeliveryProxy`.
@external(javascript, "roblox:set", "Port")
pub fn set_port(self: Instance(AssetDeliveryProxy), value value: Int) -> Nil

/// Reads the `StartServer` property of `AssetDeliveryProxy`.
@external(javascript, "roblox:get", "StartServer")
pub fn start_server(self: Instance(AssetDeliveryProxy)) -> Bool

/// Sets the `StartServer` property of `AssetDeliveryProxy`.
@external(javascript, "roblox:set", "StartServer")
pub fn set_start_server(
  self: Instance(AssetDeliveryProxy),
  value value: Bool,
) -> Nil
