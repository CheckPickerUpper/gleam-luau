import roblox/enums/normal_id
import roblox/enums/particle_emitter_shape
import roblox/enums/particle_emitter_shape_in_out
import roblox/enums/particle_emitter_shape_style
import roblox/enums/particle_flipbook_layout
import roblox/enums/particle_flipbook_mode
import roblox/enums/particle_orientation
import roblox/types.{
  type ClassToken, type ColorSequence, type Content, type ContentId,
  type Instance, type NumberRange, type NumberSequence, type ParticleEmitter,
  type Vector2, type Vector3,
}

/// Class token for narrowing values to `ParticleEmitter`.
pub fn class() -> ClassToken(Instance(ParticleEmitter)) {
  types.class_token("ParticleEmitter")
}

/// Creates a new `ParticleEmitter` instance.
@external(javascript, "roblox:new", "ParticleEmitter")
pub fn new() -> Instance(ParticleEmitter)

/// Reads the `Acceleration` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Acceleration")
pub fn acceleration(self: Instance(ParticleEmitter)) -> Vector3

/// Sets the `Acceleration` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Acceleration")
pub fn set_acceleration(
  self: Instance(ParticleEmitter),
  value value: Vector3,
) -> Nil

/// Reads the `AlphaErosion` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "AlphaErosion")
pub fn alpha_erosion(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `AlphaErosion` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "AlphaErosion")
pub fn set_alpha_erosion(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `BaseWarpStrength` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "BaseWarpStrength")
pub fn base_warp_strength(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `BaseWarpStrength` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "BaseWarpStrength")
pub fn set_base_warp_strength(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `Brightness` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(ParticleEmitter)) -> Float

/// Sets the `Brightness` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(
  self: Instance(ParticleEmitter),
  value value: Float,
) -> Nil

/// Reads the `Color` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(ParticleEmitter)) -> ColorSequence

/// Sets the `Color` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(
  self: Instance(ParticleEmitter),
  value value: ColorSequence,
) -> Nil

/// Reads the `DetailContent` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailContent")
pub fn detail_content(self: Instance(ParticleEmitter)) -> Content

/// Sets the `DetailContent` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailContent")
pub fn set_detail_content(
  self: Instance(ParticleEmitter),
  value value: Content,
) -> Nil

/// Reads the `DetailEnabled` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailEnabled")
pub fn detail_enabled(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `DetailEnabled` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailEnabled")
pub fn set_detail_enabled(
  self: Instance(ParticleEmitter),
  value value: Bool,
) -> Nil

/// Reads the `DetailRotSpeed` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailRotSpeed")
pub fn detail_rot_speed(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `DetailRotSpeed` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailRotSpeed")
pub fn set_detail_rot_speed(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `DetailRotation` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailRotation")
pub fn detail_rotation(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `DetailRotation` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailRotation")
pub fn set_detail_rotation(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `DetailScrollSpeedX` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailScrollSpeedX")
pub fn detail_scroll_speed_x(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `DetailScrollSpeedX` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailScrollSpeedX")
pub fn set_detail_scroll_speed_x(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailScrollSpeedY` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailScrollSpeedY")
pub fn detail_scroll_speed_y(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `DetailScrollSpeedY` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailScrollSpeedY")
pub fn set_detail_scroll_speed_y(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailSize` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailSize")
pub fn detail_size(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `DetailSize` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailSize")
pub fn set_detail_size(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailSquash` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailSquash")
pub fn detail_squash(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `DetailSquash` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailSquash")
pub fn set_detail_squash(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailWarpStrength` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "DetailWarpStrength")
pub fn detail_warp_strength(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `DetailWarpStrength` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "DetailWarpStrength")
pub fn set_detail_warp_strength(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `Drag` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Drag")
pub fn drag(self: Instance(ParticleEmitter)) -> Float

/// Sets the `Drag` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Drag")
pub fn set_drag(self: Instance(ParticleEmitter), value value: Float) -> Nil

/// Reads the `EmissionDirection` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "EmissionDirection")
pub fn emission_direction(self: Instance(ParticleEmitter)) -> normal_id.NormalId

/// Sets the `EmissionDirection` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "EmissionDirection")
pub fn set_emission_direction(
  self: Instance(ParticleEmitter),
  value value: normal_id.NormalId,
) -> Nil

/// Reads the `Enabled` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `Enabled` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(ParticleEmitter), value value: Bool) -> Nil

/// Reads the `FlipbookBlendFrames` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookBlendFrames")
pub fn flipbook_blend_frames(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `FlipbookBlendFrames` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookBlendFrames")
pub fn set_flipbook_blend_frames(
  self: Instance(ParticleEmitter),
  value value: Bool,
) -> Nil

/// Reads the `FlipbookFramerate` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookFramerate")
pub fn flipbook_framerate(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `FlipbookFramerate` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookFramerate")
pub fn set_flipbook_framerate(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `FlipbookIncompatible` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookIncompatible")
pub fn flipbook_incompatible(self: Instance(ParticleEmitter)) -> String

/// Sets the `FlipbookIncompatible` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookIncompatible")
pub fn set_flipbook_incompatible(
  self: Instance(ParticleEmitter),
  value value: String,
) -> Nil

/// Reads the `FlipbookLayout` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookLayout")
pub fn flipbook_layout(
  self: Instance(ParticleEmitter),
) -> particle_flipbook_layout.ParticleFlipbookLayout

/// Sets the `FlipbookLayout` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookLayout")
pub fn set_flipbook_layout(
  self: Instance(ParticleEmitter),
  value value: particle_flipbook_layout.ParticleFlipbookLayout,
) -> Nil

/// Reads the `FlipbookMode` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookMode")
pub fn flipbook_mode(
  self: Instance(ParticleEmitter),
) -> particle_flipbook_mode.ParticleFlipbookMode

/// Sets the `FlipbookMode` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookMode")
pub fn set_flipbook_mode(
  self: Instance(ParticleEmitter),
  value value: particle_flipbook_mode.ParticleFlipbookMode,
) -> Nil

/// Reads the `FlipbookSizeX` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookSizeX")
pub fn flipbook_size_x(self: Instance(ParticleEmitter)) -> Int

/// Sets the `FlipbookSizeX` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookSizeX")
pub fn set_flipbook_size_x(
  self: Instance(ParticleEmitter),
  value value: Int,
) -> Nil

/// Reads the `FlipbookSizeY` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookSizeY")
pub fn flipbook_size_y(self: Instance(ParticleEmitter)) -> Int

/// Sets the `FlipbookSizeY` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookSizeY")
pub fn set_flipbook_size_y(
  self: Instance(ParticleEmitter),
  value value: Int,
) -> Nil

/// Reads the `FlipbookStartRandom` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "FlipbookStartRandom")
pub fn flipbook_start_random(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `FlipbookStartRandom` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "FlipbookStartRandom")
pub fn set_flipbook_start_random(
  self: Instance(ParticleEmitter),
  value value: Bool,
) -> Nil

/// Reads the `Lifetime` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Lifetime")
pub fn lifetime(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `Lifetime` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Lifetime")
pub fn set_lifetime(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `LightEmission` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "LightEmission")
pub fn light_emission(self: Instance(ParticleEmitter)) -> Float

/// Sets the `LightEmission` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "LightEmission")
pub fn set_light_emission(
  self: Instance(ParticleEmitter),
  value value: Float,
) -> Nil

/// Reads the `LightInfluence` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "LightInfluence")
pub fn light_influence(self: Instance(ParticleEmitter)) -> Float

/// Sets the `LightInfluence` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "LightInfluence")
pub fn set_light_influence(
  self: Instance(ParticleEmitter),
  value value: Float,
) -> Nil

/// Reads the `LockedToPart` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "LockedToPart")
pub fn locked_to_part(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `LockedToPart` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "LockedToPart")
pub fn set_locked_to_part(
  self: Instance(ParticleEmitter),
  value value: Bool,
) -> Nil

/// Reads the `Orientation` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Orientation")
pub fn orientation(
  self: Instance(ParticleEmitter),
) -> particle_orientation.ParticleOrientation

/// Sets the `Orientation` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Orientation")
pub fn set_orientation(
  self: Instance(ParticleEmitter),
  value value: particle_orientation.ParticleOrientation,
) -> Nil

/// Reads the `Rate` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Rate")
pub fn rate(self: Instance(ParticleEmitter)) -> Float

/// Sets the `Rate` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Rate")
pub fn set_rate(self: Instance(ParticleEmitter), value value: Float) -> Nil

/// Reads the `RotSpeed` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "RotSpeed")
pub fn rot_speed(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `RotSpeed` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "RotSpeed")
pub fn set_rot_speed(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `Rotation` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `Rotation` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `Shape` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Shape")
pub fn shape(
  self: Instance(ParticleEmitter),
) -> particle_emitter_shape.ParticleEmitterShape

/// Sets the `Shape` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Shape")
pub fn set_shape(
  self: Instance(ParticleEmitter),
  value value: particle_emitter_shape.ParticleEmitterShape,
) -> Nil

/// Reads the `ShapeInOut` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "ShapeInOut")
pub fn shape_in_out(
  self: Instance(ParticleEmitter),
) -> particle_emitter_shape_in_out.ParticleEmitterShapeInOut

/// Sets the `ShapeInOut` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "ShapeInOut")
pub fn set_shape_in_out(
  self: Instance(ParticleEmitter),
  value value: particle_emitter_shape_in_out.ParticleEmitterShapeInOut,
) -> Nil

/// Reads the `ShapePartial` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "ShapePartial")
pub fn shape_partial(self: Instance(ParticleEmitter)) -> Float

/// Sets the `ShapePartial` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "ShapePartial")
pub fn set_shape_partial(
  self: Instance(ParticleEmitter),
  value value: Float,
) -> Nil

/// Reads the `ShapeStyle` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "ShapeStyle")
pub fn shape_style(
  self: Instance(ParticleEmitter),
) -> particle_emitter_shape_style.ParticleEmitterShapeStyle

/// Sets the `ShapeStyle` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "ShapeStyle")
pub fn set_shape_style(
  self: Instance(ParticleEmitter),
  value value: particle_emitter_shape_style.ParticleEmitterShapeStyle,
) -> Nil

/// Reads the `Size` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `Size` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `Speed` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Speed")
pub fn speed(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `Speed` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Speed")
pub fn set_speed(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `SpreadAngle` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "SpreadAngle")
pub fn spread_angle(self: Instance(ParticleEmitter)) -> Vector2

/// Sets the `SpreadAngle` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "SpreadAngle")
pub fn set_spread_angle(
  self: Instance(ParticleEmitter),
  value value: Vector2,
) -> Nil

/// Reads the `Squash` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Squash")
pub fn squash(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `Squash` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Squash")
pub fn set_squash(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `Texture` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Texture")
pub fn texture(self: Instance(ParticleEmitter)) -> ContentId

/// Sets the `Texture` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Texture")
pub fn set_texture(
  self: Instance(ParticleEmitter),
  value value: ContentId,
) -> Nil

/// Reads the `TextureContent` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(ParticleEmitter)) -> Content

/// Sets the `TextureContent` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(ParticleEmitter),
  value value: Content,
) -> Nil

/// Reads the `TimeScale` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "TimeScale")
pub fn time_scale(self: Instance(ParticleEmitter)) -> Float

/// Sets the `TimeScale` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "TimeScale")
pub fn set_time_scale(
  self: Instance(ParticleEmitter),
  value value: Float,
) -> Nil

/// Reads the `Transparency` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `Transparency` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `VelocityInheritance` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "VelocityInheritance")
pub fn velocity_inheritance(self: Instance(ParticleEmitter)) -> Float

/// Sets the `VelocityInheritance` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "VelocityInheritance")
pub fn set_velocity_inheritance(
  self: Instance(ParticleEmitter),
  value value: Float,
) -> Nil

/// Reads the `WarpContent` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpContent")
pub fn warp_content(self: Instance(ParticleEmitter)) -> Content

/// Sets the `WarpContent` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpContent")
pub fn set_warp_content(
  self: Instance(ParticleEmitter),
  value value: Content,
) -> Nil

/// Reads the `WarpEnabled` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpEnabled")
pub fn warp_enabled(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `WarpEnabled` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpEnabled")
pub fn set_warp_enabled(
  self: Instance(ParticleEmitter),
  value value: Bool,
) -> Nil

/// Reads the `WarpRotSpeed` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpRotSpeed")
pub fn warp_rot_speed(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `WarpRotSpeed` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpRotSpeed")
pub fn set_warp_rot_speed(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `WarpRotation` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpRotation")
pub fn warp_rotation(self: Instance(ParticleEmitter)) -> NumberRange

/// Sets the `WarpRotation` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpRotation")
pub fn set_warp_rotation(
  self: Instance(ParticleEmitter),
  value value: NumberRange,
) -> Nil

/// Reads the `WarpScrollSpeedX` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpScrollSpeedX")
pub fn warp_scroll_speed_x(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `WarpScrollSpeedX` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpScrollSpeedX")
pub fn set_warp_scroll_speed_x(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpScrollSpeedY` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpScrollSpeedY")
pub fn warp_scroll_speed_y(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `WarpScrollSpeedY` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpScrollSpeedY")
pub fn set_warp_scroll_speed_y(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpSize` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpSize")
pub fn warp_size(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `WarpSize` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpSize")
pub fn set_warp_size(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpSquash` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WarpSquash")
pub fn warp_squash(self: Instance(ParticleEmitter)) -> NumberSequence

/// Sets the `WarpSquash` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WarpSquash")
pub fn set_warp_squash(
  self: Instance(ParticleEmitter),
  value value: NumberSequence,
) -> Nil

/// Reads the `WindAffectsDrag` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "WindAffectsDrag")
pub fn wind_affects_drag(self: Instance(ParticleEmitter)) -> Bool

/// Sets the `WindAffectsDrag` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "WindAffectsDrag")
pub fn set_wind_affects_drag(
  self: Instance(ParticleEmitter),
  value value: Bool,
) -> Nil

/// Reads the `ZOffset` property of `ParticleEmitter`.
@external(javascript, "roblox:get", "ZOffset")
pub fn z_offset(self: Instance(ParticleEmitter)) -> Float

/// Sets the `ZOffset` property of `ParticleEmitter`.
@external(javascript, "roblox:set", "ZOffset")
pub fn set_z_offset(self: Instance(ParticleEmitter), value value: Float) -> Nil

/// Calls `ParticleEmitter:Clear`.
@external(javascript, "roblox:method", "Clear")
pub fn clear(self: Instance(ParticleEmitter)) -> Nil

/// Calls `ParticleEmitter:Emit`.
@external(javascript, "roblox:method", "Emit")
pub fn emit(
  self: Instance(ParticleEmitter),
  particle_count particle_count: Int,
) -> Nil
