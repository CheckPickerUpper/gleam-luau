import gleam/option.{type Option}
import roblox/enums/close_reason
import roblox/enums/creator_type
import roblox/enums/genre
import roblox/enums/matchmaking_type
import roblox/enums/memory_pressure
import roblox/types.{
  type ClassToken, type Connection, type DataModel, type DateTime, type Instance,
  type LuauFunction, type Model, type PVInstance, type RunService,
  type ServiceProvider, type Variant, type Workspace, type WorldRoot, type Yield,
}

/// Class token for narrowing values to `DataModel`.
pub fn class() -> ClassToken(Instance(ServiceProvider(DataModel))) {
  types.class_token("DataModel")
}

/// Returns the global Roblox `game` data model.
@external(javascript, "roblox:global", "game")
pub fn game() -> Instance(ServiceProvider(DataModel))

/// Reads the `CreatorId` property of `DataModel`.
@external(javascript, "roblox:get", "CreatorId")
pub fn creator_id(self: Instance(ServiceProvider(DataModel))) -> Int

/// Reads the `CreatorType` property of `DataModel`.
@external(javascript, "roblox:get", "CreatorType")
pub fn creator_type(
  self: Instance(ServiceProvider(DataModel)),
) -> creator_type.CreatorType

/// Reads the `GameId` property of `DataModel`.
@external(javascript, "roblox:get", "GameId")
pub fn game_id(self: Instance(ServiceProvider(DataModel))) -> Int

/// Reads the `Genre` property of `DataModel`.
@external(javascript, "roblox:get", "Genre")
pub fn genre(self: Instance(ServiceProvider(DataModel))) -> genre.Genre

/// Reads the `JobId` property of `DataModel`.
@external(javascript, "roblox:get", "JobId")
pub fn job_id(self: Instance(ServiceProvider(DataModel))) -> String

/// Reads the `MatchmakingType` property of `DataModel`.
@external(javascript, "roblox:get", "MatchmakingType")
pub fn matchmaking_type(
  self: Instance(ServiceProvider(DataModel)),
) -> matchmaking_type.MatchmakingType

/// Reads the `PlaceId` property of `DataModel`.
@external(javascript, "roblox:get", "PlaceId")
pub fn place_id(self: Instance(ServiceProvider(DataModel))) -> Int

/// Reads the `PlaceVersion` property of `DataModel`.
@external(javascript, "roblox:get", "PlaceVersion")
pub fn place_version(self: Instance(ServiceProvider(DataModel))) -> Int

/// Reads the `PrivateServerId` property of `DataModel`.
@external(javascript, "roblox:get", "PrivateServerId")
pub fn private_server_id(self: Instance(ServiceProvider(DataModel))) -> String

/// Reads the `PrivateServerOwnerId` property of `DataModel`.
@external(javascript, "roblox:get", "PrivateServerOwnerId")
pub fn private_server_owner_id(
  self: Instance(ServiceProvider(DataModel)),
) -> Int

/// Reads the `ServerRegion` property of `DataModel`.
@external(javascript, "roblox:get", "ServerRegion")
pub fn server_region(self: Instance(ServiceProvider(DataModel))) -> String

/// Reads the `RunService` property of `DataModel`.
@external(javascript, "roblox:get_option", "RunService")
pub fn run_service(
  self: Instance(ServiceProvider(DataModel)),
) -> Option(Instance(RunService))

/// Reads the `Workspace` property of `DataModel`.
@external(javascript, "roblox:get_option", "Workspace")
pub fn workspace(
  self: Instance(ServiceProvider(DataModel)),
) -> Option(Instance(PVInstance(Model(WorldRoot(Workspace)))))

/// Calls `DataModel:BindToClose`.
@external(javascript, "roblox:method", "BindToClose")
pub fn bind_to_close(
  self: Instance(ServiceProvider(DataModel)),
  function function: LuauFunction,
) -> Nil

/// Calls `DataModel:IsLoaded`.
@external(javascript, "roblox:method", "IsLoaded")
pub fn is_loaded(self: Instance(ServiceProvider(DataModel))) -> Bool

/// Connects to the `DataModel.ClientMemoryPressureChanged` event.
@external(javascript, "roblox:event_connect", "ClientMemoryPressureChanged")
pub fn on_client_memory_pressure_changed(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(memory_pressure.MemoryPressure) -> Nil,
) -> Connection

/// Connects once to the `DataModel.ClientMemoryPressureChanged` event.
@external(javascript, "roblox:event_once", "ClientMemoryPressureChanged")
pub fn once_client_memory_pressure_changed(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(memory_pressure.MemoryPressure) -> Nil,
) -> Connection

/// Yields until `DataModel.ClientMemoryPressureChanged` fires.
@external(javascript, "roblox:event_wait", "ClientMemoryPressureChanged")
pub fn wait_client_memory_pressure_changed(
  self: Instance(ServiceProvider(DataModel)),
  yield: Yield,
) -> memory_pressure.MemoryPressure

/// Connects to the `DataModel.GraphicsQualityChangeRequest` event.
@external(javascript, "roblox:event_connect", "GraphicsQualityChangeRequest")
pub fn on_graphics_quality_change_request(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Connects once to the `DataModel.GraphicsQualityChangeRequest` event.
@external(javascript, "roblox:event_once", "GraphicsQualityChangeRequest")
pub fn once_graphics_quality_change_request(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(Bool) -> Nil,
) -> Connection

/// Yields until `DataModel.GraphicsQualityChangeRequest` fires.
@external(javascript, "roblox:event_wait", "GraphicsQualityChangeRequest")
pub fn wait_graphics_quality_change_request(
  self: Instance(ServiceProvider(DataModel)),
  yield: Yield,
) -> Bool

/// Connects to the `DataModel.Loaded` event.
@external(javascript, "roblox:event_connect", "Loaded")
pub fn on_loaded(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `DataModel.Loaded` event.
@external(javascript, "roblox:event_once", "Loaded")
pub fn once_loaded(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `DataModel.Loaded` fires.
@external(javascript, "roblox:event_wait", "Loaded")
pub fn wait_loaded(
  self: Instance(ServiceProvider(DataModel)),
  yield: Yield,
) -> Nil

/// Connects to the `DataModel.ServerLifecycleChanged` event.
@external(javascript, "roblox:event_connect", "ServerLifecycleChanged")
pub fn on_server_lifecycle_changed(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `DataModel.ServerLifecycleChanged` event.
@external(javascript, "roblox:event_once", "ServerLifecycleChanged")
pub fn once_server_lifecycle_changed(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `DataModel.ServerLifecycleChanged` fires.
@external(javascript, "roblox:event_wait", "ServerLifecycleChanged")
pub fn wait_server_lifecycle_changed(
  self: Instance(ServiceProvider(DataModel)),
  yield: Yield,
) -> Variant

/// Connects to the `DataModel.ServerLowMemoryWarning` event.
@external(javascript, "roblox:event_connect", "ServerLowMemoryWarning")
pub fn on_server_low_memory_warning(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn() -> Nil,
) -> Connection

/// Connects once to the `DataModel.ServerLowMemoryWarning` event.
@external(javascript, "roblox:event_once", "ServerLowMemoryWarning")
pub fn once_server_low_memory_warning(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn() -> Nil,
) -> Connection

/// Yields until `DataModel.ServerLowMemoryWarning` fires.
@external(javascript, "roblox:event_wait", "ServerLowMemoryWarning")
pub fn wait_server_low_memory_warning(
  self: Instance(ServiceProvider(DataModel)),
  yield: Yield,
) -> Nil

/// Connects to the `DataModel.ServerRestartScheduled` event.
@external(javascript, "roblox:event_connect", "ServerRestartScheduled")
pub fn on_server_restart_scheduled(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(DateTime, close_reason.CloseReason, Variant) -> Nil,
) -> Connection

/// Connects once to the `DataModel.ServerRestartScheduled` event.
@external(javascript, "roblox:event_once", "ServerRestartScheduled")
pub fn once_server_restart_scheduled(
  self: Instance(ServiceProvider(DataModel)),
  notify: fn(DateTime, close_reason.CloseReason, Variant) -> Nil,
) -> Connection

/// Yields until `DataModel.ServerRestartScheduled` fires.
@external(javascript, "roblox:event_wait_tuple", "ServerRestartScheduled")
pub fn wait_server_restart_scheduled(
  self: Instance(ServiceProvider(DataModel)),
  yield: Yield,
) -> #(DateTime, close_reason.CloseReason, Variant)
