import roblox/types.{type ClassToken, type HeapProfilerService, type Instance}

/// Class token for narrowing values to `HeapProfilerService`.
pub fn class() -> ClassToken(Instance(HeapProfilerService)) {
  types.class_token("HeapProfilerService")
}

/// Returns the `HeapProfilerService` singleton service.
@external(javascript, "roblox:service", "HeapProfilerService")
pub fn service() -> Instance(HeapProfilerService)
