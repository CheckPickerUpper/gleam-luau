import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Content, type Instance, type Variant, type VideoSampler,
  type VideoService, type Yield,
}

/// Class token for narrowing values to `VideoService`.
pub fn class() -> ClassToken(Instance(VideoService)) {
  types.class_token("VideoService")
}

/// Returns the `VideoService` singleton service.
@external(javascript, "roblox:service", "VideoService")
pub fn service() -> Instance(VideoService)

/// Calls `VideoService:CreateVideoSamplerAsync`.
@external(javascript, "roblox:yield_method_option", "CreateVideoSamplerAsync")
pub fn create_video_sampler_async(
  self: Instance(VideoService),
  content content: Content,
  options options: Option(Variant),
  yield yield: Yield,
) -> Option(VideoSampler)
