import roblox/types.{
  type Array, type ClassToken, type Color3, type Connection,
  type HumanoidDescription, type Instance, type Variant, type Yield,
}

/// Class token for narrowing values to `HumanoidDescription`.
pub fn class() -> ClassToken(Instance(HumanoidDescription)) {
  types.class_token("HumanoidDescription")
}

/// Creates a new `HumanoidDescription` instance.
@external(javascript, "roblox:new", "HumanoidDescription")
pub fn new() -> Instance(HumanoidDescription)

/// Reads the `BackAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "BackAccessory")
pub fn back_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `BackAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "BackAccessory")
pub fn set_back_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `BodyTypeScale` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "BodyTypeScale")
pub fn body_type_scale(self: Instance(HumanoidDescription)) -> Float

/// Sets the `BodyTypeScale` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "BodyTypeScale")
pub fn set_body_type_scale(
  self: Instance(HumanoidDescription),
  value value: Float,
) -> Nil

/// Reads the `ClimbAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "ClimbAnimation")
pub fn climb_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `ClimbAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "ClimbAnimation")
pub fn set_climb_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `DepthScale` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "DepthScale")
pub fn depth_scale(self: Instance(HumanoidDescription)) -> Float

/// Sets the `DepthScale` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "DepthScale")
pub fn set_depth_scale(
  self: Instance(HumanoidDescription),
  value value: Float,
) -> Nil

/// Reads the `Face` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "Face")
pub fn face(self: Instance(HumanoidDescription)) -> Int

/// Sets the `Face` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "Face")
pub fn set_face(self: Instance(HumanoidDescription), value value: Int) -> Nil

/// Reads the `FaceAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "FaceAccessory")
pub fn face_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `FaceAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "FaceAccessory")
pub fn set_face_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `FallAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "FallAnimation")
pub fn fall_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `FallAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "FallAnimation")
pub fn set_fall_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `FrontAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "FrontAccessory")
pub fn front_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `FrontAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "FrontAccessory")
pub fn set_front_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `GraphicTShirt` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "GraphicTShirt")
pub fn graphic_t_shirt(self: Instance(HumanoidDescription)) -> Int

/// Sets the `GraphicTShirt` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "GraphicTShirt")
pub fn set_graphic_t_shirt(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `HairAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "HairAccessory")
pub fn hair_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `HairAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "HairAccessory")
pub fn set_hair_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `HatAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "HatAccessory")
pub fn hat_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `HatAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "HatAccessory")
pub fn set_hat_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `Head` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "Head")
pub fn head(self: Instance(HumanoidDescription)) -> Int

/// Sets the `Head` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "Head")
pub fn set_head(self: Instance(HumanoidDescription), value value: Int) -> Nil

/// Reads the `HeadColor` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "HeadColor")
pub fn head_color(self: Instance(HumanoidDescription)) -> Color3

/// Sets the `HeadColor` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "HeadColor")
pub fn set_head_color(
  self: Instance(HumanoidDescription),
  value value: Color3,
) -> Nil

/// Reads the `HeadScale` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "HeadScale")
pub fn head_scale(self: Instance(HumanoidDescription)) -> Float

/// Sets the `HeadScale` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "HeadScale")
pub fn set_head_scale(
  self: Instance(HumanoidDescription),
  value value: Float,
) -> Nil

/// Reads the `HeightScale` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "HeightScale")
pub fn height_scale(self: Instance(HumanoidDescription)) -> Float

/// Sets the `HeightScale` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "HeightScale")
pub fn set_height_scale(
  self: Instance(HumanoidDescription),
  value value: Float,
) -> Nil

/// Reads the `IdleAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "IdleAnimation")
pub fn idle_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `IdleAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "IdleAnimation")
pub fn set_idle_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `JumpAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "JumpAnimation")
pub fn jump_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `JumpAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "JumpAnimation")
pub fn set_jump_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `LeftArm` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "LeftArm")
pub fn left_arm(self: Instance(HumanoidDescription)) -> Int

/// Sets the `LeftArm` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "LeftArm")
pub fn set_left_arm(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `LeftArmColor` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "LeftArmColor")
pub fn left_arm_color(self: Instance(HumanoidDescription)) -> Color3

/// Sets the `LeftArmColor` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "LeftArmColor")
pub fn set_left_arm_color(
  self: Instance(HumanoidDescription),
  value value: Color3,
) -> Nil

/// Reads the `LeftLeg` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "LeftLeg")
pub fn left_leg(self: Instance(HumanoidDescription)) -> Int

/// Sets the `LeftLeg` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "LeftLeg")
pub fn set_left_leg(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `LeftLegColor` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "LeftLegColor")
pub fn left_leg_color(self: Instance(HumanoidDescription)) -> Color3

/// Sets the `LeftLegColor` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "LeftLegColor")
pub fn set_left_leg_color(
  self: Instance(HumanoidDescription),
  value value: Color3,
) -> Nil

/// Reads the `MoodAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "MoodAnimation")
pub fn mood_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `MoodAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "MoodAnimation")
pub fn set_mood_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `NeckAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "NeckAccessory")
pub fn neck_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `NeckAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "NeckAccessory")
pub fn set_neck_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `Pants` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "Pants")
pub fn pants(self: Instance(HumanoidDescription)) -> Int

/// Sets the `Pants` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "Pants")
pub fn set_pants(self: Instance(HumanoidDescription), value value: Int) -> Nil

/// Reads the `ProportionScale` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "ProportionScale")
pub fn proportion_scale(self: Instance(HumanoidDescription)) -> Float

/// Sets the `ProportionScale` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "ProportionScale")
pub fn set_proportion_scale(
  self: Instance(HumanoidDescription),
  value value: Float,
) -> Nil

/// Reads the `RightArm` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "RightArm")
pub fn right_arm(self: Instance(HumanoidDescription)) -> Int

/// Sets the `RightArm` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "RightArm")
pub fn set_right_arm(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `RightArmColor` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "RightArmColor")
pub fn right_arm_color(self: Instance(HumanoidDescription)) -> Color3

/// Sets the `RightArmColor` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "RightArmColor")
pub fn set_right_arm_color(
  self: Instance(HumanoidDescription),
  value value: Color3,
) -> Nil

/// Reads the `RightLeg` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "RightLeg")
pub fn right_leg(self: Instance(HumanoidDescription)) -> Int

/// Sets the `RightLeg` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "RightLeg")
pub fn set_right_leg(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `RightLegColor` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "RightLegColor")
pub fn right_leg_color(self: Instance(HumanoidDescription)) -> Color3

/// Sets the `RightLegColor` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "RightLegColor")
pub fn set_right_leg_color(
  self: Instance(HumanoidDescription),
  value value: Color3,
) -> Nil

/// Reads the `RunAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "RunAnimation")
pub fn run_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `RunAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "RunAnimation")
pub fn set_run_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `Shirt` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "Shirt")
pub fn shirt(self: Instance(HumanoidDescription)) -> Int

/// Sets the `Shirt` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "Shirt")
pub fn set_shirt(self: Instance(HumanoidDescription), value value: Int) -> Nil

/// Reads the `ShouldersAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "ShouldersAccessory")
pub fn shoulders_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `ShouldersAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "ShouldersAccessory")
pub fn set_shoulders_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `StaticFacialAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "StaticFacialAnimation")
pub fn static_facial_animation(self: Instance(HumanoidDescription)) -> Bool

/// Sets the `StaticFacialAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "StaticFacialAnimation")
pub fn set_static_facial_animation(
  self: Instance(HumanoidDescription),
  value value: Bool,
) -> Nil

/// Reads the `SwimAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "SwimAnimation")
pub fn swim_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `SwimAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "SwimAnimation")
pub fn set_swim_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `Torso` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "Torso")
pub fn torso(self: Instance(HumanoidDescription)) -> Int

/// Sets the `Torso` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "Torso")
pub fn set_torso(self: Instance(HumanoidDescription), value value: Int) -> Nil

/// Reads the `TorsoColor` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "TorsoColor")
pub fn torso_color(self: Instance(HumanoidDescription)) -> Color3

/// Sets the `TorsoColor` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "TorsoColor")
pub fn set_torso_color(
  self: Instance(HumanoidDescription),
  value value: Color3,
) -> Nil

/// Reads the `UseAvatarSettings` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "UseAvatarSettings")
pub fn use_avatar_settings(self: Instance(HumanoidDescription)) -> Bool

/// Sets the `UseAvatarSettings` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "UseAvatarSettings")
pub fn set_use_avatar_settings(
  self: Instance(HumanoidDescription),
  value value: Bool,
) -> Nil

/// Reads the `WaistAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "WaistAccessory")
pub fn waist_accessory(self: Instance(HumanoidDescription)) -> String

/// Sets the `WaistAccessory` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "WaistAccessory")
pub fn set_waist_accessory(
  self: Instance(HumanoidDescription),
  value value: String,
) -> Nil

/// Reads the `WalkAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "WalkAnimation")
pub fn walk_animation(self: Instance(HumanoidDescription)) -> Int

/// Sets the `WalkAnimation` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "WalkAnimation")
pub fn set_walk_animation(
  self: Instance(HumanoidDescription),
  value value: Int,
) -> Nil

/// Reads the `WidthScale` property of `HumanoidDescription`.
@external(javascript, "roblox:get", "WidthScale")
pub fn width_scale(self: Instance(HumanoidDescription)) -> Float

/// Sets the `WidthScale` property of `HumanoidDescription`.
@external(javascript, "roblox:set", "WidthScale")
pub fn set_width_scale(
  self: Instance(HumanoidDescription),
  value value: Float,
) -> Nil

/// Calls `HumanoidDescription:AddEmote`.
@external(javascript, "roblox:method", "AddEmote")
pub fn add_emote(
  self: Instance(HumanoidDescription),
  name name: String,
  asset_id asset_id: Int,
) -> Nil

/// Calls `HumanoidDescription:GetAccessories`.
@external(javascript, "roblox:method_array", "GetAccessories")
pub fn get_accessories(
  self: Instance(HumanoidDescription),
  include_rigid_accessories include_rigid_accessories: Bool,
) -> Array(Variant)

/// Calls `HumanoidDescription:GetEmotes`.
@external(javascript, "roblox:method", "GetEmotes")
pub fn get_emotes(self: Instance(HumanoidDescription)) -> Variant

/// Calls `HumanoidDescription:GetEquippedEmotes`.
@external(javascript, "roblox:method_array", "GetEquippedEmotes")
pub fn get_equipped_emotes(
  self: Instance(HumanoidDescription),
) -> Array(Variant)

/// Calls `HumanoidDescription:RemoveEmote`.
@external(javascript, "roblox:method", "RemoveEmote")
pub fn remove_emote(
  self: Instance(HumanoidDescription),
  name name: String,
) -> Nil

/// Calls `HumanoidDescription:SetAccessories`.
@external(javascript, "roblox:method", "SetAccessories")
pub fn set_accessories(
  self: Instance(HumanoidDescription),
  accessories accessories: Array(Variant),
  include_rigid_accessories include_rigid_accessories: Bool,
) -> Nil

/// Calls `HumanoidDescription:SetEmotes`.
@external(javascript, "roblox:method", "SetEmotes")
pub fn set_emotes(
  self: Instance(HumanoidDescription),
  emotes emotes: Variant,
) -> Nil

/// Calls `HumanoidDescription:SetEquippedEmotes`.
@external(javascript, "roblox:method", "SetEquippedEmotes")
pub fn set_equipped_emotes(
  self: Instance(HumanoidDescription),
  equipped_emotes equipped_emotes: Array(Variant),
) -> Nil

/// Connects to the `HumanoidDescription.EmotesChanged` event.
@external(javascript, "roblox:event_connect", "EmotesChanged")
pub fn on_emotes_changed(
  self: Instance(HumanoidDescription),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Connects once to the `HumanoidDescription.EmotesChanged` event.
@external(javascript, "roblox:event_once", "EmotesChanged")
pub fn once_emotes_changed(
  self: Instance(HumanoidDescription),
  notify: fn(Variant) -> Nil,
) -> Connection

/// Yields until `HumanoidDescription.EmotesChanged` fires.
@external(javascript, "roblox:event_wait", "EmotesChanged")
pub fn wait_emotes_changed(
  self: Instance(HumanoidDescription),
  yield: Yield,
) -> Variant

/// Connects to the `HumanoidDescription.EquippedEmotesChanged` event.
@external(javascript, "roblox:event_connect", "EquippedEmotesChanged")
pub fn on_equipped_emotes_changed(
  self: Instance(HumanoidDescription),
  notify: fn(Array(Variant)) -> Nil,
) -> Connection

/// Connects once to the `HumanoidDescription.EquippedEmotesChanged` event.
@external(javascript, "roblox:event_once", "EquippedEmotesChanged")
pub fn once_equipped_emotes_changed(
  self: Instance(HumanoidDescription),
  notify: fn(Array(Variant)) -> Nil,
) -> Connection

/// Yields until `HumanoidDescription.EquippedEmotesChanged` fires.
@external(javascript, "roblox:event_wait", "EquippedEmotesChanged")
pub fn wait_equipped_emotes_changed(
  self: Instance(HumanoidDescription),
  yield: Yield,
) -> Array(Variant)
