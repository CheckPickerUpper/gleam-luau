import roblox/enums/particle_emitter_2d_emission_mode
import roblox/enums/particle_flipbook_layout
import roblox/enums/particle_flipbook_mode
import roblox/types.{
  type ClassToken, type ColorSequence, type Content, type Instance,
  type NumberRange, type NumberSequence, type ParticleEmitter2D, type Vector2,
}

/// Class token for narrowing values to `ParticleEmitter2D`.
pub fn class() -> ClassToken(Instance(ParticleEmitter2D)) {
  types.class_token("ParticleEmitter2D")
}

/// Creates a new `ParticleEmitter2D` instance.
@external(javascript, "roblox:new", "ParticleEmitter2D")
pub fn new() -> Instance(ParticleEmitter2D)

/// Reads the `Acceleration` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Acceleration")
pub fn acceleration(self: Instance(ParticleEmitter2D)) -> Vector2

/// Sets the `Acceleration` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Acceleration")
pub fn set_acceleration(
  self: Instance(ParticleEmitter2D),
  value value: Vector2,
) -> Nil

/// Reads the `AlphaErosion` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "AlphaErosion")
pub fn alpha_erosion(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `AlphaErosion` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "AlphaErosion")
pub fn set_alpha_erosion(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `BaseWarpStrength` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "BaseWarpStrength")
pub fn base_warp_strength(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `BaseWarpStrength` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "BaseWarpStrength")
pub fn set_base_warp_strength(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `Blend` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Blend")
pub fn blend(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `Blend` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Blend")
pub fn set_blend(self: Instance(ParticleEmitter2D), value value: Float) -> Nil

/// Reads the `Brightness` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Brightness")
pub fn brightness(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `Brightness` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Brightness")
pub fn set_brightness(
  self: Instance(ParticleEmitter2D),
  value value: Float,
) -> Nil

/// Reads the `Color` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(ParticleEmitter2D)) -> ColorSequence

/// Sets the `Color` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(
  self: Instance(ParticleEmitter2D),
  value value: ColorSequence,
) -> Nil

/// Reads the `DetailContent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailContent")
pub fn detail_content(self: Instance(ParticleEmitter2D)) -> Content

/// Sets the `DetailContent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailContent")
pub fn set_detail_content(
  self: Instance(ParticleEmitter2D),
  value value: Content,
) -> Nil

/// Reads the `DetailEnabled` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailEnabled")
pub fn detail_enabled(self: Instance(ParticleEmitter2D)) -> Bool

/// Sets the `DetailEnabled` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailEnabled")
pub fn set_detail_enabled(
  self: Instance(ParticleEmitter2D),
  value value: Bool,
) -> Nil

/// Reads the `DetailRotSpeed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailRotSpeed")
pub fn detail_rot_speed(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `DetailRotSpeed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailRotSpeed")
pub fn set_detail_rot_speed(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `DetailRotation` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailRotation")
pub fn detail_rotation(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `DetailRotation` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailRotation")
pub fn set_detail_rotation(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `DetailScrollSpeedX` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailScrollSpeedX")
pub fn detail_scroll_speed_x(
  self: Instance(ParticleEmitter2D),
) -> NumberSequence

/// Sets the `DetailScrollSpeedX` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailScrollSpeedX")
pub fn set_detail_scroll_speed_x(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailScrollSpeedY` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailScrollSpeedY")
pub fn detail_scroll_speed_y(
  self: Instance(ParticleEmitter2D),
) -> NumberSequence

/// Sets the `DetailScrollSpeedY` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailScrollSpeedY")
pub fn set_detail_scroll_speed_y(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailSize` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailSize")
pub fn detail_size(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `DetailSize` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailSize")
pub fn set_detail_size(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailSquash` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailSquash")
pub fn detail_squash(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `DetailSquash` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailSquash")
pub fn set_detail_squash(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `DetailWarpStrength` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "DetailWarpStrength")
pub fn detail_warp_strength(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `DetailWarpStrength` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "DetailWarpStrength")
pub fn set_detail_warp_strength(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `Drag` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Drag")
pub fn drag(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `Drag` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Drag")
pub fn set_drag(self: Instance(ParticleEmitter2D), value value: Float) -> Nil

/// Reads the `EmissionAngle` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "EmissionAngle")
pub fn emission_angle(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `EmissionAngle` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "EmissionAngle")
pub fn set_emission_angle(
  self: Instance(ParticleEmitter2D),
  value value: Float,
) -> Nil

/// Reads the `EmissionMode` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "EmissionMode")
pub fn emission_mode(
  self: Instance(ParticleEmitter2D),
) -> particle_emitter_2d_emission_mode.ParticleEmitter2DEmissionMode

/// Sets the `EmissionMode` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "EmissionMode")
pub fn set_emission_mode(
  self: Instance(ParticleEmitter2D),
  value value: particle_emitter_2d_emission_mode.ParticleEmitter2DEmissionMode,
) -> Nil

/// Reads the `EmissionOffset` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "EmissionOffset")
pub fn emission_offset(self: Instance(ParticleEmitter2D)) -> Vector2

/// Sets the `EmissionOffset` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "EmissionOffset")
pub fn set_emission_offset(
  self: Instance(ParticleEmitter2D),
  value value: Vector2,
) -> Nil

/// Reads the `EmissionSpread` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "EmissionSpread")
pub fn emission_spread(self: Instance(ParticleEmitter2D)) -> Vector2

/// Sets the `EmissionSpread` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "EmissionSpread")
pub fn set_emission_spread(
  self: Instance(ParticleEmitter2D),
  value value: Vector2,
) -> Nil

/// Reads the `Enabled` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ParticleEmitter2D)) -> Bool

/// Sets the `Enabled` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(ParticleEmitter2D), value value: Bool) -> Nil

/// Reads the `FlipbookBlendFrames` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookBlendFrames")
pub fn flipbook_blend_frames(self: Instance(ParticleEmitter2D)) -> Bool

/// Sets the `FlipbookBlendFrames` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookBlendFrames")
pub fn set_flipbook_blend_frames(
  self: Instance(ParticleEmitter2D),
  value value: Bool,
) -> Nil

/// Reads the `FlipbookFramerate` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookFramerate")
pub fn flipbook_framerate(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `FlipbookFramerate` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookFramerate")
pub fn set_flipbook_framerate(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `FlipbookLayout` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookLayout")
pub fn flipbook_layout(
  self: Instance(ParticleEmitter2D),
) -> particle_flipbook_layout.ParticleFlipbookLayout

/// Sets the `FlipbookLayout` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookLayout")
pub fn set_flipbook_layout(
  self: Instance(ParticleEmitter2D),
  value value: particle_flipbook_layout.ParticleFlipbookLayout,
) -> Nil

/// Reads the `FlipbookMode` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookMode")
pub fn flipbook_mode(
  self: Instance(ParticleEmitter2D),
) -> particle_flipbook_mode.ParticleFlipbookMode

/// Sets the `FlipbookMode` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookMode")
pub fn set_flipbook_mode(
  self: Instance(ParticleEmitter2D),
  value value: particle_flipbook_mode.ParticleFlipbookMode,
) -> Nil

/// Reads the `FlipbookSizeX` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookSizeX")
pub fn flipbook_size_x(self: Instance(ParticleEmitter2D)) -> Int

/// Sets the `FlipbookSizeX` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookSizeX")
pub fn set_flipbook_size_x(
  self: Instance(ParticleEmitter2D),
  value value: Int,
) -> Nil

/// Reads the `FlipbookSizeY` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookSizeY")
pub fn flipbook_size_y(self: Instance(ParticleEmitter2D)) -> Int

/// Sets the `FlipbookSizeY` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookSizeY")
pub fn set_flipbook_size_y(
  self: Instance(ParticleEmitter2D),
  value value: Int,
) -> Nil

/// Reads the `FlipbookStartRandom` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "FlipbookStartRandom")
pub fn flipbook_start_random(self: Instance(ParticleEmitter2D)) -> Bool

/// Sets the `FlipbookStartRandom` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "FlipbookStartRandom")
pub fn set_flipbook_start_random(
  self: Instance(ParticleEmitter2D),
  value value: Bool,
) -> Nil

/// Reads the `Lifetime` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Lifetime")
pub fn lifetime(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `Lifetime` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Lifetime")
pub fn set_lifetime(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `LightInfluence` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "LightInfluence")
pub fn light_influence(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `LightInfluence` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "LightInfluence")
pub fn set_light_influence(
  self: Instance(ParticleEmitter2D),
  value value: Float,
) -> Nil

/// Reads the `LockedToParent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "LockedToParent")
pub fn locked_to_parent(self: Instance(ParticleEmitter2D)) -> Bool

/// Sets the `LockedToParent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "LockedToParent")
pub fn set_locked_to_parent(
  self: Instance(ParticleEmitter2D),
  value value: Bool,
) -> Nil

/// Reads the `Rate` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Rate")
pub fn rate(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `Rate` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Rate")
pub fn set_rate(self: Instance(ParticleEmitter2D), value value: Float) -> Nil

/// Reads the `RotSpeed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "RotSpeed")
pub fn rot_speed(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `RotSpeed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "RotSpeed")
pub fn set_rot_speed(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `Rotation` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `Rotation` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `Size` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `Size` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `Speed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Speed")
pub fn speed(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `Speed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Speed")
pub fn set_speed(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `SpreadAngle` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "SpreadAngle")
pub fn spread_angle(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `SpreadAngle` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "SpreadAngle")
pub fn set_spread_angle(
  self: Instance(ParticleEmitter2D),
  value value: Float,
) -> Nil

/// Reads the `Squash` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Squash")
pub fn squash(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `Squash` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Squash")
pub fn set_squash(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `TextureContent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "TextureContent")
pub fn texture_content(self: Instance(ParticleEmitter2D)) -> Content

/// Sets the `TextureContent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "TextureContent")
pub fn set_texture_content(
  self: Instance(ParticleEmitter2D),
  value value: Content,
) -> Nil

/// Reads the `TimeScale` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "TimeScale")
pub fn time_scale(self: Instance(ParticleEmitter2D)) -> Float

/// Sets the `TimeScale` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "TimeScale")
pub fn set_time_scale(
  self: Instance(ParticleEmitter2D),
  value value: Float,
) -> Nil

/// Reads the `Transparency` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `Transparency` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpContent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpContent")
pub fn warp_content(self: Instance(ParticleEmitter2D)) -> Content

/// Sets the `WarpContent` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpContent")
pub fn set_warp_content(
  self: Instance(ParticleEmitter2D),
  value value: Content,
) -> Nil

/// Reads the `WarpEnabled` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpEnabled")
pub fn warp_enabled(self: Instance(ParticleEmitter2D)) -> Bool

/// Sets the `WarpEnabled` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpEnabled")
pub fn set_warp_enabled(
  self: Instance(ParticleEmitter2D),
  value value: Bool,
) -> Nil

/// Reads the `WarpRotSpeed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpRotSpeed")
pub fn warp_rot_speed(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `WarpRotSpeed` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpRotSpeed")
pub fn set_warp_rot_speed(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `WarpRotation` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpRotation")
pub fn warp_rotation(self: Instance(ParticleEmitter2D)) -> NumberRange

/// Sets the `WarpRotation` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpRotation")
pub fn set_warp_rotation(
  self: Instance(ParticleEmitter2D),
  value value: NumberRange,
) -> Nil

/// Reads the `WarpScrollSpeedX` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpScrollSpeedX")
pub fn warp_scroll_speed_x(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `WarpScrollSpeedX` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpScrollSpeedX")
pub fn set_warp_scroll_speed_x(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpScrollSpeedY` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpScrollSpeedY")
pub fn warp_scroll_speed_y(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `WarpScrollSpeedY` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpScrollSpeedY")
pub fn set_warp_scroll_speed_y(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpSize` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpSize")
pub fn warp_size(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `WarpSize` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpSize")
pub fn set_warp_size(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `WarpSquash` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "WarpSquash")
pub fn warp_squash(self: Instance(ParticleEmitter2D)) -> NumberSequence

/// Sets the `WarpSquash` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "WarpSquash")
pub fn set_warp_squash(
  self: Instance(ParticleEmitter2D),
  value value: NumberSequence,
) -> Nil

/// Reads the `ZIndex` property of `ParticleEmitter2D`.
@external(javascript, "roblox:get", "ZIndex")
pub fn z_index(self: Instance(ParticleEmitter2D)) -> Int

/// Sets the `ZIndex` property of `ParticleEmitter2D`.
@external(javascript, "roblox:set", "ZIndex")
pub fn set_z_index(self: Instance(ParticleEmitter2D), value value: Int) -> Nil

/// Calls `ParticleEmitter2D:Clear`.
@external(javascript, "roblox:method", "Clear")
pub fn clear(self: Instance(ParticleEmitter2D)) -> Nil

/// Calls `ParticleEmitter2D:Emit`.
@external(javascript, "roblox:method", "Emit")
pub fn emit(
  self: Instance(ParticleEmitter2D),
  particle_count particle_count: Int,
) -> Nil
