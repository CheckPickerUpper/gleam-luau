import roblox/enums/audio_channel_layout
import roblox/types.{
  type Array, type AudioRecorder, type ClassToken, type Connection, type Content,
  type Instance, type Unknown, type Variant, type Wire, type Yield,
}

/// Class token for narrowing values to `AudioRecorder`.
pub fn class() -> ClassToken(Instance(AudioRecorder)) {
  types.class_token("AudioRecorder")
}

/// Creates a new `AudioRecorder` instance.
@external(javascript, "roblox:new", "AudioRecorder")
pub fn new() -> Instance(AudioRecorder)

/// Reads the `IsRecording` property of `AudioRecorder`.
@external(javascript, "roblox:get", "IsRecording")
pub fn is_recording(self: Instance(AudioRecorder)) -> Bool

/// Reads the `Layout` property of `AudioRecorder`.
@external(javascript, "roblox:get", "Layout")
pub fn layout(
  self: Instance(AudioRecorder),
) -> audio_channel_layout.AudioChannelLayout

/// Sets the `Layout` property of `AudioRecorder`.
@external(javascript, "roblox:set", "Layout")
pub fn set_layout(
  self: Instance(AudioRecorder),
  value value: audio_channel_layout.AudioChannelLayout,
) -> Nil

/// Reads the `TimeLength` property of `AudioRecorder`.
@external(javascript, "roblox:get", "TimeLength")
pub fn time_length(self: Instance(AudioRecorder)) -> Float

/// Calls `AudioRecorder:Clear`.
@external(javascript, "roblox:method", "Clear")
pub fn clear(self: Instance(AudioRecorder)) -> Nil

/// Calls `AudioRecorder:GetConnectedWires`.
@external(javascript, "roblox:method_array", "GetConnectedWires")
pub fn get_connected_wires(
  self: Instance(AudioRecorder),
  pin pin: String,
) -> Array(Instance(Unknown))

/// Calls `AudioRecorder:GetInputPins`.
@external(javascript, "roblox:method_array", "GetInputPins")
pub fn get_input_pins(self: Instance(AudioRecorder)) -> Array(Variant)

/// Calls `AudioRecorder:GetOutputPins`.
@external(javascript, "roblox:method_array", "GetOutputPins")
pub fn get_output_pins(self: Instance(AudioRecorder)) -> Array(Variant)

/// Calls `AudioRecorder:GetTemporaryContent`.
@external(javascript, "roblox:method", "GetTemporaryContent")
pub fn get_temporary_content(self: Instance(AudioRecorder)) -> Content

/// Calls `AudioRecorder:Stop`.
@external(javascript, "roblox:method", "Stop")
pub fn stop(self: Instance(AudioRecorder)) -> Nil

/// Calls `AudioRecorder:CanRecordAsync`.
@external(javascript, "roblox:yield_method", "CanRecordAsync")
pub fn can_record_async(
  self: Instance(AudioRecorder),
  yield yield: Yield,
) -> Bool

/// Calls `AudioRecorder:GetUnrecordableInstancesAsync`.
@external(javascript, "roblox:yield_method_array", "GetUnrecordableInstancesAsync")
pub fn get_unrecordable_instances_async(
  self: Instance(AudioRecorder),
  yield yield: Yield,
) -> Array(Instance(Unknown))

/// Calls `AudioRecorder:RecordAsync`.
@external(javascript, "roblox:yield_method", "RecordAsync")
pub fn record_async(self: Instance(AudioRecorder), yield yield: Yield) -> Nil

/// Connects to the `AudioRecorder.WiringChanged` event.
@external(javascript, "roblox:event_connect", "WiringChanged")
pub fn on_wiring_changed(
  self: Instance(AudioRecorder),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Connects once to the `AudioRecorder.WiringChanged` event.
@external(javascript, "roblox:event_once", "WiringChanged")
pub fn once_wiring_changed(
  self: Instance(AudioRecorder),
  notify: fn(Bool, String, Instance(Wire), Instance(Unknown)) -> Nil,
) -> Connection

/// Yields until `AudioRecorder.WiringChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "WiringChanged")
pub fn wait_wiring_changed(
  self: Instance(AudioRecorder),
  yield: Yield,
) -> #(Bool, String, Instance(Wire), Instance(Unknown))
