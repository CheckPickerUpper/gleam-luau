import roblox/enums/prediction_mode
import roblox/enums/prediction_status
import roblox/enums/run_state
import roblox/enums/step_frequency
import roblox/types.{
  type Array, type ClassToken, type Connection, type Instance, type LuauFunction,
  type RunService, type Variant, type Yield,
}

/// Class token for narrowing values to `RunService`.
pub fn class() -> ClassToken(Instance(RunService)) {
  types.class_token("RunService")
}

/// Returns the `RunService` singleton service.
@external(javascript, "roblox:service", "RunService")
pub fn service() -> Instance(RunService)

/// Reads the `FrameNumber` property of `RunService`.
@external(javascript, "roblox:get", "FrameNumber")
pub fn frame_number(self: Instance(RunService)) -> Int

/// Reads the `RunState` property of `RunService`.
@external(javascript, "roblox:get", "RunState")
pub fn run_state(self: Instance(RunService)) -> run_state.RunState

/// Calls `RunService:BindToAnimation`.
@external(javascript, "roblox:method", "BindToAnimation")
pub fn bind_to_animation(
  self: Instance(RunService),
  function function: LuauFunction,
  frequency frequency: step_frequency.StepFrequency,
  priority priority: Int,
) -> Connection

/// Calls `RunService:BindToAnimationParallel`.
@external(javascript, "roblox:method", "BindToAnimationParallel")
pub fn bind_to_animation_parallel(
  self: Instance(RunService),
  function function: LuauFunction,
  frequency frequency: step_frequency.StepFrequency,
  priority priority: Int,
) -> Connection

/// Calls `RunService:BindToRenderStep`.
@external(javascript, "roblox:method", "BindToRenderStep")
pub fn bind_to_render_step(
  self: Instance(RunService),
  name name: String,
  priority priority: Int,
  function function: LuauFunction,
) -> Nil

/// Calls `RunService:BindToSimulation`.
@external(javascript, "roblox:method", "BindToSimulation")
pub fn bind_to_simulation(
  self: Instance(RunService),
  function function: LuauFunction,
  frequency frequency: step_frequency.StepFrequency,
  priority priority: Int,
) -> Connection

/// Calls `RunService:BindToSimulationParallel`.
@external(javascript, "roblox:method", "BindToSimulationParallel")
pub fn bind_to_simulation_parallel(
  self: Instance(RunService),
  function function: LuauFunction,
  frequency frequency: step_frequency.StepFrequency,
  priority priority: Int,
) -> Connection

/// Calls `RunService:GetPredictionStatus`.
@external(javascript, "roblox:method", "GetPredictionStatus")
pub fn get_prediction_status(
  self: Instance(RunService),
  context context: Instance(sub_1),
) -> prediction_status.PredictionStatus

/// Calls `RunService:IsClient`.
@external(javascript, "roblox:method", "IsClient")
pub fn is_client(self: Instance(RunService)) -> Bool

/// Calls `RunService:IsEdit`.
@external(javascript, "roblox:method", "IsEdit")
pub fn is_edit(self: Instance(RunService)) -> Bool

/// Calls `RunService:IsResimulating`.
@external(javascript, "roblox:method", "IsResimulating")
pub fn is_resimulating(self: Instance(RunService)) -> Bool

/// Calls `RunService:IsRunMode`.
@external(javascript, "roblox:method", "IsRunMode")
pub fn is_run_mode(self: Instance(RunService)) -> Bool

/// Calls `RunService:IsRunning`.
@external(javascript, "roblox:method", "IsRunning")
pub fn is_running(self: Instance(RunService)) -> Bool

/// Calls `RunService:IsServer`.
@external(javascript, "roblox:method", "IsServer")
pub fn is_server(self: Instance(RunService)) -> Bool

/// Calls `RunService:IsStudio`.
@external(javascript, "roblox:method", "IsStudio")
pub fn is_studio(self: Instance(RunService)) -> Bool

/// Calls `RunService:SetPredictionMode`.
@external(javascript, "roblox:method", "SetPredictionMode")
pub fn set_prediction_mode(
  self: Instance(RunService),
  context context: Instance(sub_1),
  mode mode: prediction_mode.PredictionMode,
) -> Nil

/// Calls `RunService:UnbindFromRenderStep`.
@external(javascript, "roblox:method", "UnbindFromRenderStep")
pub fn unbind_from_render_step(
  self: Instance(RunService),
  name name: String,
) -> Nil

/// Connects to the `RunService.Heartbeat` event.
@external(javascript, "roblox:event_connect", "Heartbeat")
pub fn on_heartbeat(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.Heartbeat` event.
@external(javascript, "roblox:event_once", "Heartbeat")
pub fn once_heartbeat(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.Heartbeat` fires.
@external(javascript, "roblox:event_wait", "Heartbeat")
pub fn wait_heartbeat(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.Misprediction` event.
@external(javascript, "roblox:event_connect", "Misprediction")
pub fn on_misprediction(
  self: Instance(RunService),
  notify: fn(Float, Array(Variant), Variant) -> Nil,
) -> Connection

/// Connects once to the `RunService.Misprediction` event.
@external(javascript, "roblox:event_once", "Misprediction")
pub fn once_misprediction(
  self: Instance(RunService),
  notify: fn(Float, Array(Variant), Variant) -> Nil,
) -> Connection

/// Yields until `RunService.Misprediction` fires.
@external(javascript, "roblox:event_wait_tuple", "Misprediction")
pub fn wait_misprediction(
  self: Instance(RunService),
  yield: Yield,
) -> #(Float, Array(Variant), Variant)

/// Connects to the `RunService.PostSimulation` event.
@external(javascript, "roblox:event_connect", "PostSimulation")
pub fn on_post_simulation(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.PostSimulation` event.
@external(javascript, "roblox:event_once", "PostSimulation")
pub fn once_post_simulation(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.PostSimulation` fires.
@external(javascript, "roblox:event_wait", "PostSimulation")
pub fn wait_post_simulation(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.PreAnimation` event.
@external(javascript, "roblox:event_connect", "PreAnimation")
pub fn on_pre_animation(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.PreAnimation` event.
@external(javascript, "roblox:event_once", "PreAnimation")
pub fn once_pre_animation(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.PreAnimation` fires.
@external(javascript, "roblox:event_wait", "PreAnimation")
pub fn wait_pre_animation(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.PreRender` event.
@external(javascript, "roblox:event_connect", "PreRender")
pub fn on_pre_render(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.PreRender` event.
@external(javascript, "roblox:event_once", "PreRender")
pub fn once_pre_render(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.PreRender` fires.
@external(javascript, "roblox:event_wait", "PreRender")
pub fn wait_pre_render(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.PreSimulation` event.
@external(javascript, "roblox:event_connect", "PreSimulation")
pub fn on_pre_simulation(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.PreSimulation` event.
@external(javascript, "roblox:event_once", "PreSimulation")
pub fn once_pre_simulation(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.PreSimulation` fires.
@external(javascript, "roblox:event_wait", "PreSimulation")
pub fn wait_pre_simulation(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.RenderStepped` event.
@external(javascript, "roblox:event_connect", "RenderStepped")
pub fn on_render_stepped(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.RenderStepped` event.
@external(javascript, "roblox:event_once", "RenderStepped")
pub fn once_render_stepped(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.RenderStepped` fires.
@external(javascript, "roblox:event_wait", "RenderStepped")
pub fn wait_render_stepped(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.Rollback` event.
@external(javascript, "roblox:event_connect", "Rollback")
pub fn on_rollback(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.Rollback` event.
@external(javascript, "roblox:event_once", "Rollback")
pub fn once_rollback(
  self: Instance(RunService),
  notify: fn(Float) -> Nil,
) -> Connection

/// Yields until `RunService.Rollback` fires.
@external(javascript, "roblox:event_wait", "Rollback")
pub fn wait_rollback(self: Instance(RunService), yield: Yield) -> Float

/// Connects to the `RunService.Stepped` event.
@external(javascript, "roblox:event_connect", "Stepped")
pub fn on_stepped(
  self: Instance(RunService),
  notify: fn(Float, Float) -> Nil,
) -> Connection

/// Connects once to the `RunService.Stepped` event.
@external(javascript, "roblox:event_once", "Stepped")
pub fn once_stepped(
  self: Instance(RunService),
  notify: fn(Float, Float) -> Nil,
) -> Connection

/// Yields until `RunService.Stepped` fires.
@external(javascript, "roblox:event_wait_tuple", "Stepped")
pub fn wait_stepped(self: Instance(RunService), yield: Yield) -> #(Float, Float)
