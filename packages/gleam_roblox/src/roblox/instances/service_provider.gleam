import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Connection, type Instance, type ServiceProvider,
  type Unknown, type Yield,
}

/// Class token for narrowing values to `ServiceProvider`.
pub fn class() -> ClassToken(Instance(ServiceProvider(Unknown))) {
  types.class_token("ServiceProvider")
}

/// Calls `ServiceProvider:FindService`.
@external(javascript, "roblox:method_option", "FindService")
pub fn find_service(
  self: Instance(ServiceProvider(sub)),
  class_name class_name: String,
) -> Option(Instance(Unknown))

/// Calls `ServiceProvider:GetService`.
@external(javascript, "roblox:method_option", "GetService")
pub fn get_service(
  self: Instance(ServiceProvider(sub)),
  class_name class_name: String,
) -> Option(Instance(Unknown))

/// Connects to the `ServiceProvider.Close` event.
@external(javascript, "roblox:event_connect", "Close")
pub fn on_close(
  self: Instance(ServiceProvider(sub)),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `ServiceProvider.Close` event.
@external(javascript, "roblox:event_once", "Close")
pub fn once_close(
  self: Instance(ServiceProvider(sub)),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `ServiceProvider.Close` fires.
@external(javascript, "roblox:event_wait", "Close")
pub fn wait_close(self: Instance(ServiceProvider(sub)), yield: Yield) -> Nil

/// Connects to the `ServiceProvider.ServiceAdded` event.
@external(javascript, "roblox:event_connect", "ServiceAdded")
pub fn on_service_added(
  self: Instance(ServiceProvider(sub)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ServiceProvider.ServiceAdded` event.
@external(javascript, "roblox:event_once", "ServiceAdded")
pub fn once_service_added(
  self: Instance(ServiceProvider(sub)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ServiceProvider.ServiceAdded` fires.
@external(javascript, "roblox:event_wait", "ServiceAdded")
pub fn wait_service_added(
  self: Instance(ServiceProvider(sub)),
  yield: Yield,
) -> Instance(Unknown)

/// Connects to the `ServiceProvider.ServiceRemoving` event.
@external(javascript, "roblox:event_connect", "ServiceRemoving")
pub fn on_service_removing(
  self: Instance(ServiceProvider(sub)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `ServiceProvider.ServiceRemoving` event.
@external(javascript, "roblox:event_once", "ServiceRemoving")
pub fn once_service_removing(
  self: Instance(ServiceProvider(sub)),
  notify: fn(Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `ServiceProvider.ServiceRemoving` fires.
@external(javascript, "roblox:event_wait", "ServiceRemoving")
pub fn wait_service_removing(
  self: Instance(ServiceProvider(sub)),
  yield: Yield,
) -> Instance(Unknown)
