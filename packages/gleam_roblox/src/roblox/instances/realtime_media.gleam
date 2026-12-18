import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance,
  type RealtimeMedia, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `RealtimeMedia`.
pub fn class() -> ClassToken(Instance(RealtimeMedia)) {
  types.class_token("RealtimeMedia")
}

/// Creates a new `RealtimeMedia` instance.
@external(javascript, "roblox:new", "RealtimeMedia")
pub fn new() -> Instance(RealtimeMedia)

/// Reads the `AudioInputActive` property of `RealtimeMedia`.
@external(javascript, "roblox:get", "AudioInputActive")
pub fn audio_input_active(self: Instance(RealtimeMedia)) -> Bool

/// Reads the `IsConnected` property of `RealtimeMedia`.
@external(javascript, "roblox:get", "IsConnected")
pub fn is_connected(self: Instance(RealtimeMedia)) -> Bool

/// Reads the `IsConnectionWeak` property of `RealtimeMedia`.
@external(javascript, "roblox:get", "IsConnectionWeak")
pub fn is_connection_weak(self: Instance(RealtimeMedia)) -> Bool

/// Calls `RealtimeMedia:Disconnect`.
@external(javascript, "roblox:method", "Disconnect")
pub fn disconnect(self: Instance(RealtimeMedia)) -> Nil

/// Calls `RealtimeMedia:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(RealtimeMedia),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `RealtimeMedia:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(RealtimeMedia)) -> Array(Variant)

/// Calls `RealtimeMedia:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(RealtimeMedia)) -> Array(Variant)

/// Calls `RealtimeMedia:SendMessage`.
@external(javascript, "roblox:method", "SendMessage")
pub fn send_message(
  self: Instance(RealtimeMedia),
  message message: String,
  binary binary: Bool,
) -> Bool

/// Calls `RealtimeMedia:ConnectAsync`.
@external(javascript, "roblox:yield_method", "ConnectAsync")
pub fn connect_async(
  self: Instance(RealtimeMedia),
  server_url server_url: String,
  connect_params connect_params: Variant,
  yield yield: Yield,
) -> Bool

/// Connects to the `RealtimeMedia.AudioInputRequested` event.
@external(javascript, "roblox:event_connect", "AudioInputRequested")
pub fn on_audio_input_requested(
  self: Instance(RealtimeMedia),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `RealtimeMedia.AudioInputRequested` event.
@external(javascript, "roblox:event_once", "AudioInputRequested")
pub fn once_audio_input_requested(
  self: Instance(RealtimeMedia),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `RealtimeMedia.AudioInputRequested` fires.
@external(javascript, "roblox:event_wait", "AudioInputRequested")
pub fn wait_audio_input_requested(
  self: Instance(RealtimeMedia),
  yield: Yield,
) -> Nil

/// Connects to the `RealtimeMedia.Disconnected` event.
@external(javascript, "roblox:event_connect", "Disconnected")
pub fn on_disconnected(
  self: Instance(RealtimeMedia),
  notify: fn(Bool, String) -> Nil,
) -> Connection

/// Connects once to the `RealtimeMedia.Disconnected` event.
@external(javascript, "roblox:event_once", "Disconnected")
pub fn once_disconnected(
  self: Instance(RealtimeMedia),
  notify: fn(Bool, String) -> Nil,
) -> Connection

/// Yields until `RealtimeMedia.Disconnected` fires.
@external(javascript, "roblox:event_wait_tuple", "Disconnected")
pub fn wait_disconnected(
  self: Instance(RealtimeMedia),
  yield: Yield,
) -> #(Bool, String)

/// Connects to the `RealtimeMedia.OnMessage` event.
@external(javascript, "roblox:event_connect", "OnMessage")
pub fn on_on_message(
  self: Instance(RealtimeMedia),
  notify: fn(String, Bool) -> Nil,
) -> Connection

/// Connects once to the `RealtimeMedia.OnMessage` event.
@external(javascript, "roblox:event_once", "OnMessage")
pub fn once_on_message(
  self: Instance(RealtimeMedia),
  notify: fn(String, Bool) -> Nil,
) -> Connection

/// Yields until `RealtimeMedia.OnMessage` fires.
@external(javascript, "roblox:event_wait_tuple", "OnMessage")
pub fn wait_on_message(
  self: Instance(RealtimeMedia),
  yield: Yield,
) -> #(String, Bool)

/// Connects to the `RealtimeMedia.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(RealtimeMedia),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `RealtimeMedia.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(RealtimeMedia),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `RealtimeMedia.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(RealtimeMedia),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
