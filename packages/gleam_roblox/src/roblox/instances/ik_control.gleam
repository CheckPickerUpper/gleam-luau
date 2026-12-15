import gleam/option.{type Option}
import roblox/enums/ik_control_type
import roblox/types.{
  type CFrame, type ClassToken, type IKControl, type Instance, type Unknown,
}

/// Class token for narrowing values to `IKControl`.
pub fn class() -> ClassToken(Instance(IKControl)) {
  types.class_token("IKControl")
}

/// Creates a new `IKControl` instance.
@external(javascript, "roblox:new", "IKControl")
pub fn new() -> Instance(IKControl)

/// Reads the `ChainRoot` property of `IKControl`.
@external(javascript, "roblox:get_option", "ChainRoot")
pub fn chain_root(self: Instance(IKControl)) -> Option(Instance(Unknown))

/// Sets the `ChainRoot` property of `IKControl`.
@external(javascript, "roblox:set_option", "ChainRoot")
pub fn set_chain_root(
  self: Instance(IKControl),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Enabled` property of `IKControl`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(IKControl)) -> Bool

/// Sets the `Enabled` property of `IKControl`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(self: Instance(IKControl), value value: Bool) -> Nil

/// Reads the `EndEffector` property of `IKControl`.
@external(javascript, "roblox:get_option", "EndEffector")
pub fn end_effector(self: Instance(IKControl)) -> Option(Instance(Unknown))

/// Sets the `EndEffector` property of `IKControl`.
@external(javascript, "roblox:set_option", "EndEffector")
pub fn set_end_effector(
  self: Instance(IKControl),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `EndEffectorOffset` property of `IKControl`.
@external(javascript, "roblox:get", "EndEffectorOffset")
pub fn end_effector_offset(self: Instance(IKControl)) -> CFrame

/// Sets the `EndEffectorOffset` property of `IKControl`.
@external(javascript, "roblox:set", "EndEffectorOffset")
pub fn set_end_effector_offset(
  self: Instance(IKControl),
  value value: CFrame,
) -> Nil

/// Reads the `Offset` property of `IKControl`.
@external(javascript, "roblox:get", "Offset")
pub fn offset(self: Instance(IKControl)) -> CFrame

/// Sets the `Offset` property of `IKControl`.
@external(javascript, "roblox:set", "Offset")
pub fn set_offset(self: Instance(IKControl), value value: CFrame) -> Nil

/// Reads the `Pole` property of `IKControl`.
@external(javascript, "roblox:get_option", "Pole")
pub fn pole(self: Instance(IKControl)) -> Option(Instance(Unknown))

/// Sets the `Pole` property of `IKControl`.
@external(javascript, "roblox:set_option", "Pole")
pub fn set_pole(
  self: Instance(IKControl),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Priority` property of `IKControl`.
@external(javascript, "roblox:get", "Priority")
pub fn priority(self: Instance(IKControl)) -> Int

/// Sets the `Priority` property of `IKControl`.
@external(javascript, "roblox:set", "Priority")
pub fn set_priority(self: Instance(IKControl), value value: Int) -> Nil

/// Reads the `SmoothTime` property of `IKControl`.
@external(javascript, "roblox:get", "SmoothTime")
pub fn smooth_time(self: Instance(IKControl)) -> Float

/// Sets the `SmoothTime` property of `IKControl`.
@external(javascript, "roblox:set", "SmoothTime")
pub fn set_smooth_time(self: Instance(IKControl), value value: Float) -> Nil

/// Reads the `Target` property of `IKControl`.
@external(javascript, "roblox:get_option", "Target")
pub fn target(self: Instance(IKControl)) -> Option(Instance(Unknown))

/// Sets the `Target` property of `IKControl`.
@external(javascript, "roblox:set_option", "Target")
pub fn set_target(
  self: Instance(IKControl),
  value value: Option(Instance(sub_1)),
) -> Nil

/// Reads the `Type` property of `IKControl`.
@external(javascript, "roblox:get", "Type")
pub fn type_(self: Instance(IKControl)) -> ik_control_type.IKControlType

/// Sets the `Type` property of `IKControl`.
@external(javascript, "roblox:set", "Type")
pub fn set_type(
  self: Instance(IKControl),
  value value: ik_control_type.IKControlType,
) -> Nil

/// Reads the `Weight` property of `IKControl`.
@external(javascript, "roblox:get", "Weight")
pub fn weight(self: Instance(IKControl)) -> Float

/// Sets the `Weight` property of `IKControl`.
@external(javascript, "roblox:set", "Weight")
pub fn set_weight(self: Instance(IKControl), value value: Float) -> Nil

/// Calls `IKControl:GetChainCount`.
@external(javascript, "roblox:method", "GetChainCount")
pub fn get_chain_count(self: Instance(IKControl)) -> Int

/// Calls `IKControl:GetChainLength`.
@external(javascript, "roblox:method", "GetChainLength")
pub fn get_chain_length(self: Instance(IKControl)) -> Float

/// Calls `IKControl:GetNodeLocalCFrame`.
@external(javascript, "roblox:method", "GetNodeLocalCFrame")
pub fn get_node_local_cframe(
  self: Instance(IKControl),
  index index: Int,
) -> CFrame

/// Calls `IKControl:GetNodeWorldCFrame`.
@external(javascript, "roblox:method", "GetNodeWorldCFrame")
pub fn get_node_world_cframe(
  self: Instance(IKControl),
  index index: Int,
) -> CFrame

/// Calls `IKControl:GetRawFinalTarget`.
@external(javascript, "roblox:method", "GetRawFinalTarget")
pub fn get_raw_final_target(self: Instance(IKControl)) -> CFrame

/// Calls `IKControl:GetSmoothedFinalTarget`.
@external(javascript, "roblox:method", "GetSmoothedFinalTarget")
pub fn get_smoothed_final_target(self: Instance(IKControl)) -> CFrame
