import roblox/types.{
  type ClassToken, type Connection, type Instance, type LuauBuffer,
  type MicroProfilerService, type Yield,
}

/// Class token for narrowing values to `MicroProfilerService`.
pub fn class() -> ClassToken(Instance(MicroProfilerService)) {
  types.class_token("MicroProfilerService")
}

/// Returns the `MicroProfilerService` singleton service.
@external(javascript, "roblox:service", "MicroProfilerService")
pub fn service() -> Instance(MicroProfilerService)

/// Calls `MicroProfilerService:GetDataInRange`.
@external(javascript, "roblox:method", "GetDataInRange")
pub fn get_data_in_range(
  self: Instance(MicroProfilerService),
  slot_id slot_id: Int,
  offset offset: Int,
  size size: Int,
  dest_buffer dest_buffer: LuauBuffer,
  dest_buffer_offset dest_buffer_offset: Int,
) -> Int

/// Calls `MicroProfilerService:GetDataSize`.
@external(javascript, "roblox:method", "GetDataSize")
pub fn get_data_size(
  self: Instance(MicroProfilerService),
  slot_id slot_id: Int,
) -> Int

/// Calls `MicroProfilerService:ProcessCommand`.
@external(javascript, "roblox:method", "ProcessCommand")
pub fn process_command(
  self: Instance(MicroProfilerService),
  cmd_buf cmd_buf: LuauBuffer,
  cmd_offset cmd_offset: Int,
  cmd_size cmd_size: Int,
  resp_buf resp_buf: LuauBuffer,
  resp_offset resp_offset: Int,
  resp_size resp_size: Int,
) -> Int

/// Connects to the `MicroProfilerService.DataChanged` event.
@external(javascript, "roblox:event_connect", "DataChanged")
pub fn on_data_changed(
  self: Instance(MicroProfilerService),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Connects once to the `MicroProfilerService.DataChanged` event.
@external(javascript, "roblox:event_once", "DataChanged")
pub fn once_data_changed(
  self: Instance(MicroProfilerService),
  notify: fn(Int, Int) -> Nil,
) -> Connection

/// Yields until `MicroProfilerService.DataChanged` fires.
@external(javascript, "roblox:event_wait_tuple", "DataChanged")
pub fn wait_data_changed(
  self: Instance(MicroProfilerService),
  yield: Yield,
) -> #(Int, Int)
