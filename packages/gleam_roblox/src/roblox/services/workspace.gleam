import gleam/option.{type Option}
import roblox/enums/animator_retargeting_mode
import roblox/enums/authority_mode
import roblox/enums/client_animator_throttling_mode
import roblox/enums/joint_creation_mode
import roblox/enums/luau_type_check_mode
import roblox/enums/predictive_streaming_mode
import roblox/enums/replication_mode
import roblox/enums/rollout_state
import roblox/enums/stream_out_behavior
import roblox/enums/streaming_integrity_mode
import roblox/types.{
  type Array, type BasePart, type Camera, type ClassToken, type Connection,
  type Instance, type Model, type PVInstance, type Player, type Terrain,
  type Unknown, type Vector3, type Workspace, type WorldRoot, type Yield,
}

/// Class token for narrowing values to `Workspace`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(WorldRoot(Workspace))))) {
  types.class_token("Workspace")
}

/// Returns the `Workspace` singleton service.
@external(javascript, "roblox:service", "Workspace")
pub fn service() -> Instance(PVInstance(Model(WorldRoot(Workspace))))

/// Returns the global Roblox `workspace`.
@external(javascript, "roblox:global", "workspace")
pub fn current() -> Instance(PVInstance(Model(WorldRoot(Workspace))))

/// Reads the `AirDensity` property of `Workspace`.
@external(javascript, "roblox:get", "AirDensity")
pub fn air_density(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Float

/// Sets the `AirDensity` property of `Workspace`.
@external(javascript, "roblox:set", "AirDensity")
pub fn set_air_density(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Float,
) -> Nil

/// Reads the `AirTurbulenceIntensity` property of `Workspace`.
@external(javascript, "roblox:get", "AirTurbulenceIntensity")
pub fn air_turbulence_intensity(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Float

/// Sets the `AirTurbulenceIntensity` property of `Workspace`.
@external(javascript, "roblox:set", "AirTurbulenceIntensity")
pub fn set_air_turbulence_intensity(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Float,
) -> Nil

/// Reads the `AllowThirdPartySales` property of `Workspace`.
@external(javascript, "roblox:get", "AllowThirdPartySales")
pub fn allow_third_party_sales(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Bool

/// Sets the `AllowThirdPartySales` property of `Workspace`.
@external(javascript, "roblox:set", "AllowThirdPartySales")
pub fn set_allow_third_party_sales(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Bool,
) -> Nil

/// Reads the `AuthorityMode` property of `Workspace`.
@external(javascript, "roblox:get", "AuthorityMode")
pub fn authority_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> authority_mode.AuthorityMode

/// Sets the `AuthorityMode` property of `Workspace`.
@external(javascript, "roblox:set", "AuthorityMode")
pub fn set_authority_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: authority_mode.AuthorityMode,
) -> Nil

/// Reads the `ClientAnimatorThrottling` property of `Workspace`.
@external(javascript, "roblox:get", "ClientAnimatorThrottling")
pub fn client_animator_throttling(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> client_animator_throttling_mode.ClientAnimatorThrottlingMode

/// Sets the `ClientAnimatorThrottling` property of `Workspace`.
@external(javascript, "roblox:set", "ClientAnimatorThrottling")
pub fn set_client_animator_throttling(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: client_animator_throttling_mode.ClientAnimatorThrottlingMode,
) -> Nil

/// Reads the `CurrentCamera` property of `Workspace`.
@external(javascript, "roblox:get_option", "CurrentCamera")
pub fn current_camera(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Option(Instance(PVInstance(Camera(Unknown))))

/// Sets the `CurrentCamera` property of `Workspace`.
@external(javascript, "roblox:set_option", "CurrentCamera")
pub fn set_current_camera(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Option(Instance(PVInstance(Camera(sub_1)))),
) -> Nil

/// Reads the `DistributedGameTime` property of `Workspace`.
@external(javascript, "roblox:get", "DistributedGameTime")
pub fn distributed_game_time(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Float

/// Sets the `DistributedGameTime` property of `Workspace`.
@external(javascript, "roblox:set", "DistributedGameTime")
pub fn set_distributed_game_time(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Float,
) -> Nil

/// Reads the `FallHeightEnabled` property of `Workspace`.
@external(javascript, "roblox:get", "FallHeightEnabled")
pub fn fall_height_enabled(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Bool

/// Sets the `FallHeightEnabled` property of `Workspace`.
@external(javascript, "roblox:set", "FallHeightEnabled")
pub fn set_fall_height_enabled(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Bool,
) -> Nil

/// Reads the `FallenPartsDestroyHeight` property of `Workspace`.
@external(javascript, "roblox:get", "FallenPartsDestroyHeight")
pub fn fallen_parts_destroy_height(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Float

/// Sets the `FallenPartsDestroyHeight` property of `Workspace`.
@external(javascript, "roblox:set", "FallenPartsDestroyHeight")
pub fn set_fallen_parts_destroy_height(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Float,
) -> Nil

/// Reads the `GlobalWind` property of `Workspace`.
@external(javascript, "roblox:get", "GlobalWind")
pub fn global_wind(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Vector3

/// Sets the `GlobalWind` property of `Workspace`.
@external(javascript, "roblox:set", "GlobalWind")
pub fn set_global_wind(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Vector3,
) -> Nil

/// Reads the `Gravity` property of `Workspace`.
@external(javascript, "roblox:get", "Gravity")
pub fn gravity(self: Instance(PVInstance(Model(WorldRoot(Workspace))))) -> Float

/// Sets the `Gravity` property of `Workspace`.
@external(javascript, "roblox:set", "Gravity")
pub fn set_gravity(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Float,
) -> Nil

/// Reads the `InsertPoint` property of `Workspace`.
@external(javascript, "roblox:get", "InsertPoint")
pub fn insert_point(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Vector3

/// Sets the `InsertPoint` property of `Workspace`.
@external(javascript, "roblox:set", "InsertPoint")
pub fn set_insert_point(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Vector3,
) -> Nil

/// Reads the `LuauTypeCheckMode` property of `Workspace`.
@external(javascript, "roblox:get", "LuauTypeCheckMode")
pub fn luau_type_check_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> luau_type_check_mode.LuauTypeCheckMode

/// Sets the `LuauTypeCheckMode` property of `Workspace`.
@external(javascript, "roblox:set", "LuauTypeCheckMode")
pub fn set_luau_type_check_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: luau_type_check_mode.LuauTypeCheckMode,
) -> Nil

/// Reads the `NextGenerationPhysicsSolver` property of `Workspace`.
@external(javascript, "roblox:get", "NextGenerationPhysicsSolver")
pub fn next_generation_physics_solver(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> rollout_state.RolloutState

/// Sets the `NextGenerationPhysicsSolver` property of `Workspace`.
@external(javascript, "roblox:set", "NextGenerationPhysicsSolver")
pub fn set_next_generation_physics_solver(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: rollout_state.RolloutState,
) -> Nil

/// Reads the `PredictiveStreamingMode` property of `Workspace`.
@external(javascript, "roblox:get", "PredictiveStreamingMode")
pub fn predictive_streaming_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> predictive_streaming_mode.PredictiveStreamingMode

/// Sets the `PredictiveStreamingMode` property of `Workspace`.
@external(javascript, "roblox:set", "PredictiveStreamingMode")
pub fn set_predictive_streaming_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: predictive_streaming_mode.PredictiveStreamingMode,
) -> Nil

/// Reads the `ReplicationFrequency` property of `Workspace`.
@external(javascript, "roblox:get", "ReplicationFrequency")
pub fn replication_frequency(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> replication_mode.ReplicationMode

/// Sets the `ReplicationFrequency` property of `Workspace`.
@external(javascript, "roblox:set", "ReplicationFrequency")
pub fn set_replication_frequency(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: replication_mode.ReplicationMode,
) -> Nil

/// Reads the `ReplicationThroughput` property of `Workspace`.
@external(javascript, "roblox:get", "ReplicationThroughput")
pub fn replication_throughput(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> replication_mode.ReplicationMode

/// Sets the `ReplicationThroughput` property of `Workspace`.
@external(javascript, "roblox:set", "ReplicationThroughput")
pub fn set_replication_throughput(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: replication_mode.ReplicationMode,
) -> Nil

/// Reads the `Retargeting` property of `Workspace`.
@external(javascript, "roblox:get", "Retargeting")
pub fn retargeting(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> animator_retargeting_mode.AnimatorRetargetingMode

/// Sets the `Retargeting` property of `Workspace`.
@external(javascript, "roblox:set", "Retargeting")
pub fn set_retargeting(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: animator_retargeting_mode.AnimatorRetargetingMode,
) -> Nil

/// Reads the `StreamOutBehavior` property of `Workspace`.
@external(javascript, "roblox:get", "StreamOutBehavior")
pub fn stream_out_behavior(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> stream_out_behavior.StreamOutBehavior

/// Sets the `StreamOutBehavior` property of `Workspace`.
@external(javascript, "roblox:set", "StreamOutBehavior")
pub fn set_stream_out_behavior(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: stream_out_behavior.StreamOutBehavior,
) -> Nil

/// Reads the `StreamingAdaptiveRadius` property of `Workspace`.
@external(javascript, "roblox:get", "StreamingAdaptiveRadius")
pub fn streaming_adaptive_radius(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Bool

/// Sets the `StreamingAdaptiveRadius` property of `Workspace`.
@external(javascript, "roblox:set", "StreamingAdaptiveRadius")
pub fn set_streaming_adaptive_radius(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Bool,
) -> Nil

/// Reads the `StreamingEnabled` property of `Workspace`.
@external(javascript, "roblox:get", "StreamingEnabled")
pub fn streaming_enabled(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Bool

/// Sets the `StreamingEnabled` property of `Workspace`.
@external(javascript, "roblox:set", "StreamingEnabled")
pub fn set_streaming_enabled(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Bool,
) -> Nil

/// Reads the `StreamingIntegrityMode` property of `Workspace`.
@external(javascript, "roblox:get", "StreamingIntegrityMode")
pub fn streaming_integrity_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> streaming_integrity_mode.StreamingIntegrityMode

/// Sets the `StreamingIntegrityMode` property of `Workspace`.
@external(javascript, "roblox:set", "StreamingIntegrityMode")
pub fn set_streaming_integrity_mode(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: streaming_integrity_mode.StreamingIntegrityMode,
) -> Nil

/// Reads the `StreamingMinRadius` property of `Workspace`.
@external(javascript, "roblox:get", "StreamingMinRadius")
pub fn streaming_min_radius(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Int

/// Sets the `StreamingMinRadius` property of `Workspace`.
@external(javascript, "roblox:set", "StreamingMinRadius")
pub fn set_streaming_min_radius(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Int,
) -> Nil

/// Reads the `StreamingTargetRadius` property of `Workspace`.
@external(javascript, "roblox:get", "StreamingTargetRadius")
pub fn streaming_target_radius(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Int

/// Sets the `StreamingTargetRadius` property of `Workspace`.
@external(javascript, "roblox:set", "StreamingTargetRadius")
pub fn set_streaming_target_radius(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  value value: Int,
) -> Nil

/// Reads the `Terrain` property of `Workspace`.
@external(javascript, "roblox:get_option", "Terrain")
pub fn terrain(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Option(Instance(PVInstance(BasePart(Terrain))))

/// Calls `Workspace:GetNumAwakeParts`.
@external(javascript, "roblox:method", "GetNumAwakeParts")
pub fn get_num_awake_parts(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Int

/// Calls `Workspace:GetPhysicsThrottling`.
@external(javascript, "roblox:method", "GetPhysicsThrottling")
pub fn get_physics_throttling(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Int

/// Calls `Workspace:GetRealPhysicsFPS`.
@external(javascript, "roblox:method", "GetRealPhysicsFPS")
pub fn get_real_physics_fps(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Float

/// Calls `Workspace:GetServerTimeNow`.
@external(javascript, "roblox:method", "GetServerTimeNow")
pub fn get_server_time_now(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Float

/// Calls `Workspace:JoinToOutsiders`.
@external(javascript, "roblox:method", "JoinToOutsiders")
pub fn join_to_outsiders(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  objects objects: Array(Instance(sub_1)),
  joint_type joint_type: joint_creation_mode.JointCreationMode,
) -> Nil

/// Calls `Workspace:PGSIsEnabled`.
@external(javascript, "roblox:method", "PGSIsEnabled")
pub fn pgs_is_enabled(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
) -> Bool

/// Calls `Workspace:UnjoinFromOutsiders`.
@external(javascript, "roblox:method", "UnjoinFromOutsiders")
pub fn unjoin_from_outsiders(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  objects objects: Array(Instance(sub_1)),
) -> Nil

/// Connects to the `Workspace.PersistentLoaded` event.
@external(javascript, "roblox:event_connect", "PersistentLoaded")
pub fn on_persistent_loaded(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `Workspace.PersistentLoaded` event.
@external(javascript, "roblox:event_once", "PersistentLoaded")
pub fn once_persistent_loaded(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  notify: fn(Instance(Player)) -> Nil,
) -> Connection

/// Yields until `Workspace.PersistentLoaded` fires.
@external(javascript, "roblox:event_wait", "PersistentLoaded")
pub fn wait_persistent_loaded(
  self: Instance(PVInstance(Model(WorldRoot(Workspace)))),
  yield: Yield,
) -> Instance(Player)
