import roblox/enums/ad_shape
import roblox/enums/ad_unit_status
import roblox/types.{
  type AdGui, type ClassToken, type Content, type ContentId, type GuiBase2d,
  type Instance, type LayerCollector, type SurfaceGuiBase,
}

/// Class token for narrowing values to `AdGui`.
pub fn class() -> ClassToken(
  Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
) {
  types.class_token("AdGui")
}

/// Creates a new `AdGui` instance.
@external(javascript, "roblox:new", "AdGui")
pub fn new() -> Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui))))

/// Reads the `AdShape` property of `AdGui`.
@external(javascript, "roblox:get", "AdShape")
pub fn ad_shape(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
) -> ad_shape.AdShape

/// Sets the `AdShape` property of `AdGui`.
@external(javascript, "roblox:set", "AdShape")
pub fn set_ad_shape(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
  value value: ad_shape.AdShape,
) -> Nil

/// Reads the `EnableVideoAds` property of `AdGui`.
@external(javascript, "roblox:get", "EnableVideoAds")
pub fn enable_video_ads(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
) -> Bool

/// Sets the `EnableVideoAds` property of `AdGui`.
@external(javascript, "roblox:set", "EnableVideoAds")
pub fn set_enable_video_ads(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
  value value: Bool,
) -> Nil

/// Reads the `FallbackImage` property of `AdGui`.
@external(javascript, "roblox:get", "FallbackImage")
pub fn fallback_image(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
) -> ContentId

/// Sets the `FallbackImage` property of `AdGui`.
@external(javascript, "roblox:set", "FallbackImage")
pub fn set_fallback_image(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
  value value: ContentId,
) -> Nil

/// Reads the `FallbackImageContent` property of `AdGui`.
@external(javascript, "roblox:get", "FallbackImageContent")
pub fn fallback_image_content(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
) -> Content

/// Sets the `FallbackImageContent` property of `AdGui`.
@external(javascript, "roblox:set", "FallbackImageContent")
pub fn set_fallback_image_content(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
  value value: Content,
) -> Nil

/// Reads the `Status` property of `AdGui`.
@external(javascript, "roblox:get", "Status")
pub fn status(
  self: Instance(GuiBase2d(LayerCollector(SurfaceGuiBase(AdGui)))),
) -> ad_unit_status.AdUnitStatus
