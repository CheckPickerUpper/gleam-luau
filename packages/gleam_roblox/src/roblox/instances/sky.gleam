import roblox/types.{
  type ClassToken, type Content, type ContentId, type Instance, type Sky,
  type Vector3,
}

/// Class token for narrowing values to `Sky`.
pub fn class() -> ClassToken(Instance(Sky)) {
  types.class_token("Sky")
}

/// Creates a new `Sky` instance.
@external(javascript, "roblox:new", "Sky")
pub fn new() -> Instance(Sky)

/// Reads the `CelestialBodiesShown` property of `Sky`.
@external(javascript, "roblox:get", "CelestialBodiesShown")
pub fn celestial_bodies_shown(self: Instance(Sky)) -> Bool

/// Sets the `CelestialBodiesShown` property of `Sky`.
@external(javascript, "roblox:set", "CelestialBodiesShown")
pub fn set_celestial_bodies_shown(self: Instance(Sky), value value: Bool) -> Nil

/// Reads the `MoonAngularSize` property of `Sky`.
@external(javascript, "roblox:get", "MoonAngularSize")
pub fn moon_angular_size(self: Instance(Sky)) -> Float

/// Sets the `MoonAngularSize` property of `Sky`.
@external(javascript, "roblox:set", "MoonAngularSize")
pub fn set_moon_angular_size(self: Instance(Sky), value value: Float) -> Nil

/// Reads the `MoonTextureContent` property of `Sky`.
@external(javascript, "roblox:get", "MoonTextureContent")
pub fn moon_texture_content(self: Instance(Sky)) -> Content

/// Sets the `MoonTextureContent` property of `Sky`.
@external(javascript, "roblox:set", "MoonTextureContent")
pub fn set_moon_texture_content(
  self: Instance(Sky),
  value value: Content,
) -> Nil

/// Reads the `MoonTextureId` property of `Sky`.
@external(javascript, "roblox:get", "MoonTextureId")
pub fn moon_texture_id(self: Instance(Sky)) -> ContentId

/// Sets the `MoonTextureId` property of `Sky`.
@external(javascript, "roblox:set", "MoonTextureId")
pub fn set_moon_texture_id(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxBackContent` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxBackContent")
pub fn skybox_back_content(self: Instance(Sky)) -> Content

/// Sets the `SkyboxBackContent` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxBackContent")
pub fn set_skybox_back_content(self: Instance(Sky), value value: Content) -> Nil

/// Reads the `SkyboxBk` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxBk")
pub fn skybox_bk(self: Instance(Sky)) -> ContentId

/// Sets the `SkyboxBk` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxBk")
pub fn set_skybox_bk(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxDn` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxDn")
pub fn skybox_dn(self: Instance(Sky)) -> ContentId

/// Sets the `SkyboxDn` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxDn")
pub fn set_skybox_dn(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxDownContent` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxDownContent")
pub fn skybox_down_content(self: Instance(Sky)) -> Content

/// Sets the `SkyboxDownContent` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxDownContent")
pub fn set_skybox_down_content(self: Instance(Sky), value value: Content) -> Nil

/// Reads the `SkyboxFrontContent` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxFrontContent")
pub fn skybox_front_content(self: Instance(Sky)) -> Content

/// Sets the `SkyboxFrontContent` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxFrontContent")
pub fn set_skybox_front_content(
  self: Instance(Sky),
  value value: Content,
) -> Nil

/// Reads the `SkyboxFt` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxFt")
pub fn skybox_ft(self: Instance(Sky)) -> ContentId

/// Sets the `SkyboxFt` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxFt")
pub fn set_skybox_ft(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxLeftContent` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxLeftContent")
pub fn skybox_left_content(self: Instance(Sky)) -> Content

/// Sets the `SkyboxLeftContent` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxLeftContent")
pub fn set_skybox_left_content(self: Instance(Sky), value value: Content) -> Nil

/// Reads the `SkyboxLf` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxLf")
pub fn skybox_lf(self: Instance(Sky)) -> ContentId

/// Sets the `SkyboxLf` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxLf")
pub fn set_skybox_lf(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxOrientation` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxOrientation")
pub fn skybox_orientation(self: Instance(Sky)) -> Vector3

/// Sets the `SkyboxOrientation` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxOrientation")
pub fn set_skybox_orientation(self: Instance(Sky), value value: Vector3) -> Nil

/// Reads the `SkyboxRightContent` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxRightContent")
pub fn skybox_right_content(self: Instance(Sky)) -> Content

/// Sets the `SkyboxRightContent` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxRightContent")
pub fn set_skybox_right_content(
  self: Instance(Sky),
  value value: Content,
) -> Nil

/// Reads the `SkyboxRt` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxRt")
pub fn skybox_rt(self: Instance(Sky)) -> ContentId

/// Sets the `SkyboxRt` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxRt")
pub fn set_skybox_rt(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxUp` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxUp")
pub fn skybox_up(self: Instance(Sky)) -> ContentId

/// Sets the `SkyboxUp` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxUp")
pub fn set_skybox_up(self: Instance(Sky), value value: ContentId) -> Nil

/// Reads the `SkyboxUpContent` property of `Sky`.
@external(javascript, "roblox:get", "SkyboxUpContent")
pub fn skybox_up_content(self: Instance(Sky)) -> Content

/// Sets the `SkyboxUpContent` property of `Sky`.
@external(javascript, "roblox:set", "SkyboxUpContent")
pub fn set_skybox_up_content(self: Instance(Sky), value value: Content) -> Nil

/// Reads the `StarCount` property of `Sky`.
@external(javascript, "roblox:get", "StarCount")
pub fn star_count(self: Instance(Sky)) -> Int

/// Sets the `StarCount` property of `Sky`.
@external(javascript, "roblox:set", "StarCount")
pub fn set_star_count(self: Instance(Sky), value value: Int) -> Nil

/// Reads the `SunAngularSize` property of `Sky`.
@external(javascript, "roblox:get", "SunAngularSize")
pub fn sun_angular_size(self: Instance(Sky)) -> Float

/// Sets the `SunAngularSize` property of `Sky`.
@external(javascript, "roblox:set", "SunAngularSize")
pub fn set_sun_angular_size(self: Instance(Sky), value value: Float) -> Nil

/// Reads the `SunTextureContent` property of `Sky`.
@external(javascript, "roblox:get", "SunTextureContent")
pub fn sun_texture_content(self: Instance(Sky)) -> Content

/// Sets the `SunTextureContent` property of `Sky`.
@external(javascript, "roblox:set", "SunTextureContent")
pub fn set_sun_texture_content(self: Instance(Sky), value value: Content) -> Nil

/// Reads the `SunTextureId` property of `Sky`.
@external(javascript, "roblox:get", "SunTextureId")
pub fn sun_texture_id(self: Instance(Sky)) -> ContentId

/// Sets the `SunTextureId` property of `Sky`.
@external(javascript, "roblox:set", "SunTextureId")
pub fn set_sun_texture_id(self: Instance(Sky), value value: ContentId) -> Nil
