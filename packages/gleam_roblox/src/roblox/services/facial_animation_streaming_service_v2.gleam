import roblox/types.{
  type ClassToken, type FacialAnimationStreamingServiceV2, type Instance,
}

/// Class token for narrowing values to `FacialAnimationStreamingServiceV2`.
pub fn class() -> ClassToken(Instance(FacialAnimationStreamingServiceV2)) {
  types.class_token("FacialAnimationStreamingServiceV2")
}

/// Returns the `FacialAnimationStreamingServiceV2` singleton service.
@external(javascript, "roblox:service", "FacialAnimationStreamingServiceV2")
pub fn service() -> Instance(FacialAnimationStreamingServiceV2)
