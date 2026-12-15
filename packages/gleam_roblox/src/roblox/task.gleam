import roblox/types.{type Thread, type Yield}

/// Yields the current coroutine for `seconds` and returns elapsed seconds.
@external(javascript, "roblox:yield_call:task", "wait")
pub fn wait(yield: Yield, seconds seconds: Float) -> Float

/// Yields the current coroutine for one frame and returns elapsed seconds.
@external(javascript, "roblox:yield_call:task", "wait")
pub fn wait_frame(yield: Yield) -> Float

/// Starts a coroutine immediately and returns its thread handle.
@external(javascript, "roblox:task_spawn", "spawn")
pub fn spawn(run: fn(Yield) -> Nil) -> Thread

/// Schedules a coroutine for the next resumption cycle and returns its thread handle.
@external(javascript, "roblox:task_spawn", "defer")
pub fn defer(run: fn(Yield) -> Nil) -> Thread

/// Schedules a coroutine to run after `seconds` and returns its thread handle.
@external(javascript, "roblox:task_delay", "delay")
pub fn delay(seconds: Float, run: fn(Yield) -> Nil) -> Thread

/// Cancels a scheduled or suspended thread.
@external(javascript, "roblox:call:task", "cancel")
pub fn cancel(thread: Thread) -> Nil

/// Resumes serial execution on the main Luau thread.
@external(javascript, "roblox:call:task", "synchronize")
pub fn synchronize() -> Nil

/// Switches execution to parallel Luau mode inside an `Actor`.
@external(javascript, "roblox:call:task", "desynchronize")
pub fn desynchronize() -> Nil
