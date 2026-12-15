import roblox/enums/thread_pool_config
import roblox/types.{type ClassToken, type Instance, type TaskScheduler}

/// Class token for narrowing values to `TaskScheduler`.
pub fn class() -> ClassToken(Instance(TaskScheduler)) {
  types.class_token("TaskScheduler")
}

/// Returns the `TaskScheduler` singleton service.
@external(javascript, "roblox:service", "TaskScheduler")
pub fn service() -> Instance(TaskScheduler)

/// Reads the `SchedulerDutyCycle` property of `TaskScheduler`.
@external(javascript, "roblox:get", "SchedulerDutyCycle")
pub fn scheduler_duty_cycle(self: Instance(TaskScheduler)) -> Float

/// Reads the `SchedulerRate` property of `TaskScheduler`.
@external(javascript, "roblox:get", "SchedulerRate")
pub fn scheduler_rate(self: Instance(TaskScheduler)) -> Float

/// Reads the `ThreadPoolConfig` property of `TaskScheduler`.
@external(javascript, "roblox:get", "ThreadPoolConfig")
pub fn thread_pool_config(
  self: Instance(TaskScheduler),
) -> thread_pool_config.ThreadPoolConfig

/// Sets the `ThreadPoolConfig` property of `TaskScheduler`.
@external(javascript, "roblox:set", "ThreadPoolConfig")
pub fn set_thread_pool_config(
  self: Instance(TaskScheduler),
  value value: thread_pool_config.ThreadPoolConfig,
) -> Nil

/// Reads the `ThreadPoolSize` property of `TaskScheduler`.
@external(javascript, "roblox:get", "ThreadPoolSize")
pub fn thread_pool_size(self: Instance(TaskScheduler)) -> Int
