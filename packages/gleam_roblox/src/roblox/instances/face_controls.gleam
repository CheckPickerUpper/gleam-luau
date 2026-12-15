import roblox/types.{
  type ClassToken, type Exact, type FaceControls, type Instance, type Unknown,
}

/// Class token for narrowing values to `FaceControls`.
pub fn class() -> ClassToken(Instance(FaceControls(Unknown))) {
  types.class_token("FaceControls")
}

/// Creates a new `FaceControls` instance.
@external(javascript, "roblox:new", "FaceControls")
pub fn new() -> Instance(FaceControls(Exact))

/// Reads the `ChinRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "ChinRaiser")
pub fn chin_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `ChinRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "ChinRaiser")
pub fn set_chin_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `ChinRaiserUpperLip` property of `FaceControls`.
@external(javascript, "roblox:get", "ChinRaiserUpperLip")
pub fn chin_raiser_upper_lip(self: Instance(FaceControls(sub))) -> Float

/// Sets the `ChinRaiserUpperLip` property of `FaceControls`.
@external(javascript, "roblox:set", "ChinRaiserUpperLip")
pub fn set_chin_raiser_upper_lip(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `Corrugator` property of `FaceControls`.
@external(javascript, "roblox:get", "Corrugator")
pub fn corrugator(self: Instance(FaceControls(sub))) -> Float

/// Sets the `Corrugator` property of `FaceControls`.
@external(javascript, "roblox:set", "Corrugator")
pub fn set_corrugator(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `EyesLookDown` property of `FaceControls`.
@external(javascript, "roblox:get", "EyesLookDown")
pub fn eyes_look_down(self: Instance(FaceControls(sub))) -> Float

/// Sets the `EyesLookDown` property of `FaceControls`.
@external(javascript, "roblox:set", "EyesLookDown")
pub fn set_eyes_look_down(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `EyesLookLeft` property of `FaceControls`.
@external(javascript, "roblox:get", "EyesLookLeft")
pub fn eyes_look_left(self: Instance(FaceControls(sub))) -> Float

/// Sets the `EyesLookLeft` property of `FaceControls`.
@external(javascript, "roblox:set", "EyesLookLeft")
pub fn set_eyes_look_left(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `EyesLookRight` property of `FaceControls`.
@external(javascript, "roblox:get", "EyesLookRight")
pub fn eyes_look_right(self: Instance(FaceControls(sub))) -> Float

/// Sets the `EyesLookRight` property of `FaceControls`.
@external(javascript, "roblox:set", "EyesLookRight")
pub fn set_eyes_look_right(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `EyesLookUp` property of `FaceControls`.
@external(javascript, "roblox:get", "EyesLookUp")
pub fn eyes_look_up(self: Instance(FaceControls(sub))) -> Float

/// Sets the `EyesLookUp` property of `FaceControls`.
@external(javascript, "roblox:set", "EyesLookUp")
pub fn set_eyes_look_up(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `FlatPucker` property of `FaceControls`.
@external(javascript, "roblox:get", "FlatPucker")
pub fn flat_pucker(self: Instance(FaceControls(sub))) -> Float

/// Sets the `FlatPucker` property of `FaceControls`.
@external(javascript, "roblox:set", "FlatPucker")
pub fn set_flat_pucker(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `Funneler` property of `FaceControls`.
@external(javascript, "roblox:get", "Funneler")
pub fn funneler(self: Instance(FaceControls(sub))) -> Float

/// Sets the `Funneler` property of `FaceControls`.
@external(javascript, "roblox:set", "Funneler")
pub fn set_funneler(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `JawDrop` property of `FaceControls`.
@external(javascript, "roblox:get", "JawDrop")
pub fn jaw_drop(self: Instance(FaceControls(sub))) -> Float

/// Sets the `JawDrop` property of `FaceControls`.
@external(javascript, "roblox:set", "JawDrop")
pub fn set_jaw_drop(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `JawLeft` property of `FaceControls`.
@external(javascript, "roblox:get", "JawLeft")
pub fn jaw_left(self: Instance(FaceControls(sub))) -> Float

/// Sets the `JawLeft` property of `FaceControls`.
@external(javascript, "roblox:set", "JawLeft")
pub fn set_jaw_left(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `JawRight` property of `FaceControls`.
@external(javascript, "roblox:get", "JawRight")
pub fn jaw_right(self: Instance(FaceControls(sub))) -> Float

/// Sets the `JawRight` property of `FaceControls`.
@external(javascript, "roblox:set", "JawRight")
pub fn set_jaw_right(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftBrowLowerer` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftBrowLowerer")
pub fn left_brow_lowerer(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftBrowLowerer` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftBrowLowerer")
pub fn set_left_brow_lowerer(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftCheekPuff` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftCheekPuff")
pub fn left_cheek_puff(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftCheekPuff` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftCheekPuff")
pub fn set_left_cheek_puff(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftCheekRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftCheekRaiser")
pub fn left_cheek_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftCheekRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftCheekRaiser")
pub fn set_left_cheek_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftDimpler` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftDimpler")
pub fn left_dimpler(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftDimpler` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftDimpler")
pub fn set_left_dimpler(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftEyeClosed` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftEyeClosed")
pub fn left_eye_closed(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftEyeClosed` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftEyeClosed")
pub fn set_left_eye_closed(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftEyeUpperLidRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftEyeUpperLidRaiser")
pub fn left_eye_upper_lid_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftEyeUpperLidRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftEyeUpperLidRaiser")
pub fn set_left_eye_upper_lid_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftInnerBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftInnerBrowRaiser")
pub fn left_inner_brow_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftInnerBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftInnerBrowRaiser")
pub fn set_left_inner_brow_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftLipCornerDown` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftLipCornerDown")
pub fn left_lip_corner_down(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftLipCornerDown` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftLipCornerDown")
pub fn set_left_lip_corner_down(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftLipCornerPuller` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftLipCornerPuller")
pub fn left_lip_corner_puller(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftLipCornerPuller` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftLipCornerPuller")
pub fn set_left_lip_corner_puller(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftLipStretcher` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftLipStretcher")
pub fn left_lip_stretcher(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftLipStretcher` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftLipStretcher")
pub fn set_left_lip_stretcher(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftLowerLipDepressor` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftLowerLipDepressor")
pub fn left_lower_lip_depressor(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftLowerLipDepressor` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftLowerLipDepressor")
pub fn set_left_lower_lip_depressor(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftNoseWrinkler` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftNoseWrinkler")
pub fn left_nose_wrinkler(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftNoseWrinkler` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftNoseWrinkler")
pub fn set_left_nose_wrinkler(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftOuterBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftOuterBrowRaiser")
pub fn left_outer_brow_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftOuterBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftOuterBrowRaiser")
pub fn set_left_outer_brow_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LeftUpperLipRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "LeftUpperLipRaiser")
pub fn left_upper_lip_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LeftUpperLipRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "LeftUpperLipRaiser")
pub fn set_left_upper_lip_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LipPresser` property of `FaceControls`.
@external(javascript, "roblox:get", "LipPresser")
pub fn lip_presser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LipPresser` property of `FaceControls`.
@external(javascript, "roblox:set", "LipPresser")
pub fn set_lip_presser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LipsTogether` property of `FaceControls`.
@external(javascript, "roblox:get", "LipsTogether")
pub fn lips_together(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LipsTogether` property of `FaceControls`.
@external(javascript, "roblox:set", "LipsTogether")
pub fn set_lips_together(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `LowerLipSuck` property of `FaceControls`.
@external(javascript, "roblox:get", "LowerLipSuck")
pub fn lower_lip_suck(self: Instance(FaceControls(sub))) -> Float

/// Sets the `LowerLipSuck` property of `FaceControls`.
@external(javascript, "roblox:set", "LowerLipSuck")
pub fn set_lower_lip_suck(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `MouthLeft` property of `FaceControls`.
@external(javascript, "roblox:get", "MouthLeft")
pub fn mouth_left(self: Instance(FaceControls(sub))) -> Float

/// Sets the `MouthLeft` property of `FaceControls`.
@external(javascript, "roblox:set", "MouthLeft")
pub fn set_mouth_left(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `MouthRight` property of `FaceControls`.
@external(javascript, "roblox:get", "MouthRight")
pub fn mouth_right(self: Instance(FaceControls(sub))) -> Float

/// Sets the `MouthRight` property of `FaceControls`.
@external(javascript, "roblox:set", "MouthRight")
pub fn set_mouth_right(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `Pucker` property of `FaceControls`.
@external(javascript, "roblox:get", "Pucker")
pub fn pucker(self: Instance(FaceControls(sub))) -> Float

/// Sets the `Pucker` property of `FaceControls`.
@external(javascript, "roblox:set", "Pucker")
pub fn set_pucker(self: Instance(FaceControls(sub)), value value: Float) -> Nil

/// Reads the `RightBrowLowerer` property of `FaceControls`.
@external(javascript, "roblox:get", "RightBrowLowerer")
pub fn right_brow_lowerer(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightBrowLowerer` property of `FaceControls`.
@external(javascript, "roblox:set", "RightBrowLowerer")
pub fn set_right_brow_lowerer(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightCheekPuff` property of `FaceControls`.
@external(javascript, "roblox:get", "RightCheekPuff")
pub fn right_cheek_puff(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightCheekPuff` property of `FaceControls`.
@external(javascript, "roblox:set", "RightCheekPuff")
pub fn set_right_cheek_puff(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightCheekRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "RightCheekRaiser")
pub fn right_cheek_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightCheekRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "RightCheekRaiser")
pub fn set_right_cheek_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightDimpler` property of `FaceControls`.
@external(javascript, "roblox:get", "RightDimpler")
pub fn right_dimpler(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightDimpler` property of `FaceControls`.
@external(javascript, "roblox:set", "RightDimpler")
pub fn set_right_dimpler(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightEyeClosed` property of `FaceControls`.
@external(javascript, "roblox:get", "RightEyeClosed")
pub fn right_eye_closed(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightEyeClosed` property of `FaceControls`.
@external(javascript, "roblox:set", "RightEyeClosed")
pub fn set_right_eye_closed(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightEyeUpperLidRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "RightEyeUpperLidRaiser")
pub fn right_eye_upper_lid_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightEyeUpperLidRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "RightEyeUpperLidRaiser")
pub fn set_right_eye_upper_lid_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightInnerBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "RightInnerBrowRaiser")
pub fn right_inner_brow_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightInnerBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "RightInnerBrowRaiser")
pub fn set_right_inner_brow_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightLipCornerDown` property of `FaceControls`.
@external(javascript, "roblox:get", "RightLipCornerDown")
pub fn right_lip_corner_down(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightLipCornerDown` property of `FaceControls`.
@external(javascript, "roblox:set", "RightLipCornerDown")
pub fn set_right_lip_corner_down(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightLipCornerPuller` property of `FaceControls`.
@external(javascript, "roblox:get", "RightLipCornerPuller")
pub fn right_lip_corner_puller(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightLipCornerPuller` property of `FaceControls`.
@external(javascript, "roblox:set", "RightLipCornerPuller")
pub fn set_right_lip_corner_puller(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightLipStretcher` property of `FaceControls`.
@external(javascript, "roblox:get", "RightLipStretcher")
pub fn right_lip_stretcher(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightLipStretcher` property of `FaceControls`.
@external(javascript, "roblox:set", "RightLipStretcher")
pub fn set_right_lip_stretcher(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightLowerLipDepressor` property of `FaceControls`.
@external(javascript, "roblox:get", "RightLowerLipDepressor")
pub fn right_lower_lip_depressor(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightLowerLipDepressor` property of `FaceControls`.
@external(javascript, "roblox:set", "RightLowerLipDepressor")
pub fn set_right_lower_lip_depressor(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightNoseWrinkler` property of `FaceControls`.
@external(javascript, "roblox:get", "RightNoseWrinkler")
pub fn right_nose_wrinkler(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightNoseWrinkler` property of `FaceControls`.
@external(javascript, "roblox:set", "RightNoseWrinkler")
pub fn set_right_nose_wrinkler(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightOuterBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "RightOuterBrowRaiser")
pub fn right_outer_brow_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightOuterBrowRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "RightOuterBrowRaiser")
pub fn set_right_outer_brow_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `RightUpperLipRaiser` property of `FaceControls`.
@external(javascript, "roblox:get", "RightUpperLipRaiser")
pub fn right_upper_lip_raiser(self: Instance(FaceControls(sub))) -> Float

/// Sets the `RightUpperLipRaiser` property of `FaceControls`.
@external(javascript, "roblox:set", "RightUpperLipRaiser")
pub fn set_right_upper_lip_raiser(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `TongueDown` property of `FaceControls`.
@external(javascript, "roblox:get", "TongueDown")
pub fn tongue_down(self: Instance(FaceControls(sub))) -> Float

/// Sets the `TongueDown` property of `FaceControls`.
@external(javascript, "roblox:set", "TongueDown")
pub fn set_tongue_down(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `TongueOut` property of `FaceControls`.
@external(javascript, "roblox:get", "TongueOut")
pub fn tongue_out(self: Instance(FaceControls(sub))) -> Float

/// Sets the `TongueOut` property of `FaceControls`.
@external(javascript, "roblox:set", "TongueOut")
pub fn set_tongue_out(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `TongueUp` property of `FaceControls`.
@external(javascript, "roblox:get", "TongueUp")
pub fn tongue_up(self: Instance(FaceControls(sub))) -> Float

/// Sets the `TongueUp` property of `FaceControls`.
@external(javascript, "roblox:set", "TongueUp")
pub fn set_tongue_up(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil

/// Reads the `UpperLipSuck` property of `FaceControls`.
@external(javascript, "roblox:get", "UpperLipSuck")
pub fn upper_lip_suck(self: Instance(FaceControls(sub))) -> Float

/// Sets the `UpperLipSuck` property of `FaceControls`.
@external(javascript, "roblox:set", "UpperLipSuck")
pub fn set_upper_lip_suck(
  self: Instance(FaceControls(sub)),
  value value: Float,
) -> Nil
