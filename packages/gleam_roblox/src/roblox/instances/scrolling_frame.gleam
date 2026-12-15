import roblox/enums/automatic_size
import roblox/enums/elastic_behavior
import roblox/enums/scroll_bar_inset
import roblox/enums/scrolling_direction
import roblox/enums/vertical_scroll_bar_position
import roblox/types.{
  type ClassToken, type Color3, type Content, type ContentId, type GuiBase2d,
  type GuiObject, type Instance, type ScrollingFrame, type UDim2, type Vector2,
}

/// Class token for narrowing values to `ScrollingFrame`.
pub fn class() -> ClassToken(Instance(GuiBase2d(GuiObject(ScrollingFrame)))) {
  types.class_token("ScrollingFrame")
}

/// Creates a new `ScrollingFrame` instance.
@external(javascript, "roblox:new", "ScrollingFrame")
pub fn new() -> Instance(GuiBase2d(GuiObject(ScrollingFrame)))

/// Reads the `AbsoluteCanvasSize` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "AbsoluteCanvasSize")
pub fn absolute_canvas_size(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Vector2

/// Reads the `AbsoluteWindowSize` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "AbsoluteWindowSize")
pub fn absolute_window_size(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Vector2

/// Reads the `AutomaticCanvasSize` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "AutomaticCanvasSize")
pub fn automatic_canvas_size(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> automatic_size.AutomaticSize

/// Sets the `AutomaticCanvasSize` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "AutomaticCanvasSize")
pub fn set_automatic_canvas_size(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: automatic_size.AutomaticSize,
) -> Nil

/// Reads the `BottomImage` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "BottomImage")
pub fn bottom_image(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> ContentId

/// Sets the `BottomImage` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "BottomImage")
pub fn set_bottom_image(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: ContentId,
) -> Nil

/// Reads the `BottomImageContent` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "BottomImageContent")
pub fn bottom_image_content(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Content

/// Sets the `BottomImageContent` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "BottomImageContent")
pub fn set_bottom_image_content(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Content,
) -> Nil

/// Reads the `CanvasPosition` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "CanvasPosition")
pub fn canvas_position(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Vector2

/// Sets the `CanvasPosition` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "CanvasPosition")
pub fn set_canvas_position(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Vector2,
) -> Nil

/// Reads the `CanvasSize` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "CanvasSize")
pub fn canvas_size(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> UDim2

/// Sets the `CanvasSize` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "CanvasSize")
pub fn set_canvas_size(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: UDim2,
) -> Nil

/// Reads the `ElasticBehavior` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "ElasticBehavior")
pub fn elastic_behavior(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> elastic_behavior.ElasticBehavior

/// Sets the `ElasticBehavior` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "ElasticBehavior")
pub fn set_elastic_behavior(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: elastic_behavior.ElasticBehavior,
) -> Nil

/// Reads the `HorizontalScrollBarInset` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "HorizontalScrollBarInset")
pub fn horizontal_scroll_bar_inset(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> scroll_bar_inset.ScrollBarInset

/// Sets the `HorizontalScrollBarInset` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "HorizontalScrollBarInset")
pub fn set_horizontal_scroll_bar_inset(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: scroll_bar_inset.ScrollBarInset,
) -> Nil

/// Reads the `MidImage` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "MidImage")
pub fn mid_image(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> ContentId

/// Sets the `MidImage` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "MidImage")
pub fn set_mid_image(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: ContentId,
) -> Nil

/// Reads the `MidImageContent` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "MidImageContent")
pub fn mid_image_content(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Content

/// Sets the `MidImageContent` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "MidImageContent")
pub fn set_mid_image_content(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Content,
) -> Nil

/// Reads the `ScrollBarImageColor3` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "ScrollBarImageColor3")
pub fn scroll_bar_image_color3(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Color3

/// Sets the `ScrollBarImageColor3` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "ScrollBarImageColor3")
pub fn set_scroll_bar_image_color3(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Color3,
) -> Nil

/// Reads the `ScrollBarImageTransparency` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "ScrollBarImageTransparency")
pub fn scroll_bar_image_transparency(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Float

/// Sets the `ScrollBarImageTransparency` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "ScrollBarImageTransparency")
pub fn set_scroll_bar_image_transparency(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Float,
) -> Nil

/// Reads the `ScrollBarThickness` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "ScrollBarThickness")
pub fn scroll_bar_thickness(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Int

/// Sets the `ScrollBarThickness` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "ScrollBarThickness")
pub fn set_scroll_bar_thickness(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Int,
) -> Nil

/// Reads the `ScrollingDirection` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "ScrollingDirection")
pub fn scrolling_direction(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> scrolling_direction.ScrollingDirection

/// Sets the `ScrollingDirection` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "ScrollingDirection")
pub fn set_scrolling_direction(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: scrolling_direction.ScrollingDirection,
) -> Nil

/// Reads the `ScrollingEnabled` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "ScrollingEnabled")
pub fn scrolling_enabled(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Bool

/// Sets the `ScrollingEnabled` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "ScrollingEnabled")
pub fn set_scrolling_enabled(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Bool,
) -> Nil

/// Reads the `TopImage` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "TopImage")
pub fn top_image(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> ContentId

/// Sets the `TopImage` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "TopImage")
pub fn set_top_image(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: ContentId,
) -> Nil

/// Reads the `TopImageContent` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "TopImageContent")
pub fn top_image_content(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Content

/// Sets the `TopImageContent` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "TopImageContent")
pub fn set_top_image_content(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: Content,
) -> Nil

/// Reads the `VerticalScrollBarInset` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "VerticalScrollBarInset")
pub fn vertical_scroll_bar_inset(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> scroll_bar_inset.ScrollBarInset

/// Sets the `VerticalScrollBarInset` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "VerticalScrollBarInset")
pub fn set_vertical_scroll_bar_inset(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: scroll_bar_inset.ScrollBarInset,
) -> Nil

/// Reads the `VerticalScrollBarPosition` property of `ScrollingFrame`.
@external(javascript, "roblox:get", "VerticalScrollBarPosition")
pub fn vertical_scroll_bar_position(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> vertical_scroll_bar_position.VerticalScrollBarPosition

/// Sets the `VerticalScrollBarPosition` property of `ScrollingFrame`.
@external(javascript, "roblox:set", "VerticalScrollBarPosition")
pub fn set_vertical_scroll_bar_position(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
  value value: vertical_scroll_bar_position.VerticalScrollBarPosition,
) -> Nil

/// Calls `ScrollingFrame:GetScrollVelocity`.
@external(javascript, "roblox:method", "GetScrollVelocity")
pub fn get_scroll_velocity(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Vector2

/// Calls `ScrollingFrame:ResetScrollVelocity`.
@external(javascript, "roblox:method", "ResetScrollVelocity")
pub fn reset_scroll_velocity(
  self: Instance(GuiBase2d(GuiObject(ScrollingFrame))),
) -> Nil
