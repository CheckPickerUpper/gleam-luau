import gleam/option.{type Option}
import roblox/enums/collision_fidelity
import roblox/enums/material
import roblox/enums/normal_id
import roblox/enums/render_fidelity
import roblox/enums/surface_type
import roblox/types.{
  type Array, type BasePart, type BrickColor, type CFrame, type ClassToken,
  type Color3, type Connection, type Faces, type Instance, type LuauFunction,
  type PVInstance, type PhysicalProperties, type Player, type Unknown,
  type Variant, type Vector3, type Yield,
}

/// Class token for narrowing values to `BasePart`.
pub fn class() -> ClassToken(Instance(PVInstance(BasePart(Unknown)))) {
  types.class_token("BasePart")
}

/// Reads the `Anchored` property of `BasePart`.
@external(javascript, "roblox:get", "Anchored")
pub fn anchored(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `Anchored` property of `BasePart`.
@external(javascript, "roblox:set", "Anchored")
pub fn set_anchored(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `AssemblyAngularVelocity` property of `BasePart`.
@external(javascript, "roblox:get", "AssemblyAngularVelocity")
pub fn assembly_angular_velocity(
  self: Instance(PVInstance(BasePart(sub))),
) -> Vector3

/// Sets the `AssemblyAngularVelocity` property of `BasePart`.
@external(javascript, "roblox:set", "AssemblyAngularVelocity")
pub fn set_assembly_angular_velocity(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Vector3,
) -> Nil

/// Reads the `AssemblyCenterOfMass` property of `BasePart`.
@external(javascript, "roblox:get", "AssemblyCenterOfMass")
pub fn assembly_center_of_mass(
  self: Instance(PVInstance(BasePart(sub))),
) -> Vector3

/// Reads the `AssemblyLinearVelocity` property of `BasePart`.
@external(javascript, "roblox:get", "AssemblyLinearVelocity")
pub fn assembly_linear_velocity(
  self: Instance(PVInstance(BasePart(sub))),
) -> Vector3

/// Sets the `AssemblyLinearVelocity` property of `BasePart`.
@external(javascript, "roblox:set", "AssemblyLinearVelocity")
pub fn set_assembly_linear_velocity(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Vector3,
) -> Nil

/// Reads the `AssemblyMass` property of `BasePart`.
@external(javascript, "roblox:get", "AssemblyMass")
pub fn assembly_mass(self: Instance(PVInstance(BasePart(sub)))) -> Float

/// Reads the `AssemblyRootPart` property of `BasePart`.
@external(javascript, "roblox:get_option", "AssemblyRootPart")
pub fn assembly_root_part(
  self: Instance(PVInstance(BasePart(sub))),
) -> Option(Instance(PVInstance(BasePart(Unknown))))

/// Reads the `AudioCanCollide` property of `BasePart`.
@external(javascript, "roblox:get", "AudioCanCollide")
pub fn audio_can_collide(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `AudioCanCollide` property of `BasePart`.
@external(javascript, "roblox:set", "AudioCanCollide")
pub fn set_audio_can_collide(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `BackSurface` property of `BasePart`.
@external(javascript, "roblox:get", "BackSurface")
pub fn back_surface(
  self: Instance(PVInstance(BasePart(sub))),
) -> surface_type.SurfaceType

/// Sets the `BackSurface` property of `BasePart`.
@external(javascript, "roblox:set", "BackSurface")
pub fn set_back_surface(
  self: Instance(PVInstance(BasePart(sub))),
  value value: surface_type.SurfaceType,
) -> Nil

/// Reads the `BottomSurface` property of `BasePart`.
@external(javascript, "roblox:get", "BottomSurface")
pub fn bottom_surface(
  self: Instance(PVInstance(BasePart(sub))),
) -> surface_type.SurfaceType

/// Sets the `BottomSurface` property of `BasePart`.
@external(javascript, "roblox:set", "BottomSurface")
pub fn set_bottom_surface(
  self: Instance(PVInstance(BasePart(sub))),
  value value: surface_type.SurfaceType,
) -> Nil

/// Reads the `BrickColor` property of `BasePart`.
@external(javascript, "roblox:get", "BrickColor")
pub fn brick_color(self: Instance(PVInstance(BasePart(sub)))) -> BrickColor

/// Sets the `BrickColor` property of `BasePart`.
@external(javascript, "roblox:set", "BrickColor")
pub fn set_brick_color(
  self: Instance(PVInstance(BasePart(sub))),
  value value: BrickColor,
) -> Nil

/// Reads the `CFrame` property of `BasePart`.
@external(javascript, "roblox:get", "CFrame")
pub fn cframe(self: Instance(PVInstance(BasePart(sub)))) -> CFrame

/// Sets the `CFrame` property of `BasePart`.
@external(javascript, "roblox:set", "CFrame")
pub fn set_cframe(
  self: Instance(PVInstance(BasePart(sub))),
  value value: CFrame,
) -> Nil

/// Reads the `CanCollide` property of `BasePart`.
@external(javascript, "roblox:get", "CanCollide")
pub fn can_collide(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `CanCollide` property of `BasePart`.
@external(javascript, "roblox:set", "CanCollide")
pub fn set_can_collide(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `CanQuery` property of `BasePart`.
@external(javascript, "roblox:get", "CanQuery")
pub fn can_query(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `CanQuery` property of `BasePart`.
@external(javascript, "roblox:set", "CanQuery")
pub fn set_can_query(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `CanTouch` property of `BasePart`.
@external(javascript, "roblox:get", "CanTouch")
pub fn can_touch(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `CanTouch` property of `BasePart`.
@external(javascript, "roblox:set", "CanTouch")
pub fn set_can_touch(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `CastShadow` property of `BasePart`.
@external(javascript, "roblox:get", "CastShadow")
pub fn cast_shadow(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `CastShadow` property of `BasePart`.
@external(javascript, "roblox:set", "CastShadow")
pub fn set_cast_shadow(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `CenterOfMass` property of `BasePart`.
@external(javascript, "roblox:get", "CenterOfMass")
pub fn center_of_mass(self: Instance(PVInstance(BasePart(sub)))) -> Vector3

/// Reads the `CollisionGroup` property of `BasePart`.
@external(javascript, "roblox:get", "CollisionGroup")
pub fn collision_group(self: Instance(PVInstance(BasePart(sub)))) -> String

/// Sets the `CollisionGroup` property of `BasePart`.
@external(javascript, "roblox:set", "CollisionGroup")
pub fn set_collision_group(
  self: Instance(PVInstance(BasePart(sub))),
  value value: String,
) -> Nil

/// Reads the `Color` property of `BasePart`.
@external(javascript, "roblox:get", "Color")
pub fn color(self: Instance(PVInstance(BasePart(sub)))) -> Color3

/// Sets the `Color` property of `BasePart`.
@external(javascript, "roblox:set", "Color")
pub fn set_color(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Color3,
) -> Nil

/// Reads the `CurrentPhysicalProperties` property of `BasePart`.
@external(javascript, "roblox:get", "CurrentPhysicalProperties")
pub fn current_physical_properties(
  self: Instance(PVInstance(BasePart(sub))),
) -> PhysicalProperties

/// Reads the `CustomPhysicalProperties` property of `BasePart`.
@external(javascript, "roblox:get_option", "CustomPhysicalProperties")
pub fn custom_physical_properties(
  self: Instance(PVInstance(BasePart(sub))),
) -> Option(PhysicalProperties)

/// Sets the `CustomPhysicalProperties` property of `BasePart`.
@external(javascript, "roblox:set_option", "CustomPhysicalProperties")
pub fn set_custom_physical_properties(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Option(PhysicalProperties),
) -> Nil

/// Reads the `EnableFluidForces` property of `BasePart`.
@external(javascript, "roblox:get", "EnableFluidForces")
pub fn enable_fluid_forces(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `EnableFluidForces` property of `BasePart`.
@external(javascript, "roblox:set", "EnableFluidForces")
pub fn set_enable_fluid_forces(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `ExtentsCFrame` property of `BasePart`.
@external(javascript, "roblox:get", "ExtentsCFrame")
pub fn extents_cframe(self: Instance(PVInstance(BasePart(sub)))) -> CFrame

/// Reads the `ExtentsSize` property of `BasePart`.
@external(javascript, "roblox:get", "ExtentsSize")
pub fn extents_size(self: Instance(PVInstance(BasePart(sub)))) -> Vector3

/// Reads the `FrontSurface` property of `BasePart`.
@external(javascript, "roblox:get", "FrontSurface")
pub fn front_surface(
  self: Instance(PVInstance(BasePart(sub))),
) -> surface_type.SurfaceType

/// Sets the `FrontSurface` property of `BasePart`.
@external(javascript, "roblox:set", "FrontSurface")
pub fn set_front_surface(
  self: Instance(PVInstance(BasePart(sub))),
  value value: surface_type.SurfaceType,
) -> Nil

/// Reads the `LeftSurface` property of `BasePart`.
@external(javascript, "roblox:get", "LeftSurface")
pub fn left_surface(
  self: Instance(PVInstance(BasePart(sub))),
) -> surface_type.SurfaceType

/// Sets the `LeftSurface` property of `BasePart`.
@external(javascript, "roblox:set", "LeftSurface")
pub fn set_left_surface(
  self: Instance(PVInstance(BasePart(sub))),
  value value: surface_type.SurfaceType,
) -> Nil

/// Reads the `Locked` property of `BasePart`.
@external(javascript, "roblox:get", "Locked")
pub fn locked(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `Locked` property of `BasePart`.
@external(javascript, "roblox:set", "Locked")
pub fn set_locked(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `Mass` property of `BasePart`.
@external(javascript, "roblox:get", "Mass")
pub fn mass(self: Instance(PVInstance(BasePart(sub)))) -> Float

/// Reads the `Massless` property of `BasePart`.
@external(javascript, "roblox:get", "Massless")
pub fn massless(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Sets the `Massless` property of `BasePart`.
@external(javascript, "roblox:set", "Massless")
pub fn set_massless(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Bool,
) -> Nil

/// Reads the `Material` property of `BasePart`.
@external(javascript, "roblox:get", "Material")
pub fn material(self: Instance(PVInstance(BasePart(sub)))) -> material.Material

/// Sets the `Material` property of `BasePart`.
@external(javascript, "roblox:set", "Material")
pub fn set_material(
  self: Instance(PVInstance(BasePart(sub))),
  value value: material.Material,
) -> Nil

/// Reads the `MaterialVariant` property of `BasePart`.
@external(javascript, "roblox:get", "MaterialVariant")
pub fn material_variant(self: Instance(PVInstance(BasePart(sub)))) -> String

/// Sets the `MaterialVariant` property of `BasePart`.
@external(javascript, "roblox:set", "MaterialVariant")
pub fn set_material_variant(
  self: Instance(PVInstance(BasePart(sub))),
  value value: String,
) -> Nil

/// Reads the `PivotOffset` property of `BasePart`.
@external(javascript, "roblox:get", "PivotOffset")
pub fn pivot_offset(self: Instance(PVInstance(BasePart(sub)))) -> CFrame

/// Sets the `PivotOffset` property of `BasePart`.
@external(javascript, "roblox:set", "PivotOffset")
pub fn set_pivot_offset(
  self: Instance(PVInstance(BasePart(sub))),
  value value: CFrame,
) -> Nil

/// Reads the `Reflectance` property of `BasePart`.
@external(javascript, "roblox:get", "Reflectance")
pub fn reflectance(self: Instance(PVInstance(BasePart(sub)))) -> Float

/// Sets the `Reflectance` property of `BasePart`.
@external(javascript, "roblox:set", "Reflectance")
pub fn set_reflectance(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Float,
) -> Nil

/// Reads the `ResizeIncrement` property of `BasePart`.
@external(javascript, "roblox:get", "ResizeIncrement")
pub fn resize_increment(self: Instance(PVInstance(BasePart(sub)))) -> Int

/// Reads the `ResizeableFaces` property of `BasePart`.
@external(javascript, "roblox:get", "ResizeableFaces")
pub fn resizeable_faces(self: Instance(PVInstance(BasePart(sub)))) -> Faces

/// Reads the `RightSurface` property of `BasePart`.
@external(javascript, "roblox:get", "RightSurface")
pub fn right_surface(
  self: Instance(PVInstance(BasePart(sub))),
) -> surface_type.SurfaceType

/// Sets the `RightSurface` property of `BasePart`.
@external(javascript, "roblox:set", "RightSurface")
pub fn set_right_surface(
  self: Instance(PVInstance(BasePart(sub))),
  value value: surface_type.SurfaceType,
) -> Nil

/// Reads the `RootPriority` property of `BasePart`.
@external(javascript, "roblox:get", "RootPriority")
pub fn root_priority(self: Instance(PVInstance(BasePart(sub)))) -> Int

/// Sets the `RootPriority` property of `BasePart`.
@external(javascript, "roblox:set", "RootPriority")
pub fn set_root_priority(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Int,
) -> Nil

/// Reads the `Rotation` property of `BasePart`.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(self: Instance(PVInstance(BasePart(sub)))) -> Vector3

/// Sets the `Rotation` property of `BasePart`.
@external(javascript, "roblox:set", "Rotation")
pub fn set_rotation(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Vector3,
) -> Nil

/// Reads the `Size` property of `BasePart`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(PVInstance(BasePart(sub)))) -> Vector3

/// Sets the `Size` property of `BasePart`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Vector3,
) -> Nil

/// Reads the `TopSurface` property of `BasePart`.
@external(javascript, "roblox:get", "TopSurface")
pub fn top_surface(
  self: Instance(PVInstance(BasePart(sub))),
) -> surface_type.SurfaceType

/// Sets the `TopSurface` property of `BasePart`.
@external(javascript, "roblox:set", "TopSurface")
pub fn set_top_surface(
  self: Instance(PVInstance(BasePart(sub))),
  value value: surface_type.SurfaceType,
) -> Nil

/// Reads the `Transparency` property of `BasePart`.
@external(javascript, "roblox:get", "Transparency")
pub fn transparency(self: Instance(PVInstance(BasePart(sub)))) -> Float

/// Sets the `Transparency` property of `BasePart`.
@external(javascript, "roblox:set", "Transparency")
pub fn set_transparency(
  self: Instance(PVInstance(BasePart(sub))),
  value value: Float,
) -> Nil

/// Calls `BasePart:AngularAccelerationToTorque`.
@external(javascript, "roblox:method", "AngularAccelerationToTorque")
pub fn angular_acceleration_to_torque(
  self: Instance(PVInstance(BasePart(sub))),
  ang_acceleration ang_acceleration: Vector3,
  ang_velocity ang_velocity: Vector3,
) -> Vector3

/// Calls `BasePart:ApplyAngularImpulse`.
@external(javascript, "roblox:method", "ApplyAngularImpulse")
pub fn apply_angular_impulse(
  self: Instance(PVInstance(BasePart(sub))),
  impulse impulse: Vector3,
) -> Nil

/// Calls `BasePart:ApplyImpulse`.
@external(javascript, "roblox:method", "ApplyImpulse")
pub fn apply_impulse(
  self: Instance(PVInstance(BasePart(sub))),
  impulse impulse: Vector3,
) -> Nil

/// Calls `BasePart:ApplyImpulseAtPosition`.
@external(javascript, "roblox:method", "ApplyImpulseAtPosition")
pub fn apply_impulse_at_position(
  self: Instance(PVInstance(BasePart(sub))),
  impulse impulse: Vector3,
  position position: Vector3,
) -> Nil

/// Calls `BasePart:BindToCollisionSummaries`.
@external(javascript, "roblox:method", "BindToCollisionSummaries")
pub fn bind_to_collision_summaries(
  self: Instance(PVInstance(BasePart(sub))),
  callback callback: LuauFunction,
) -> Connection

/// Calls `BasePart:CanCollideWith`.
@external(javascript, "roblox:method", "CanCollideWith")
pub fn can_collide_with(
  self: Instance(PVInstance(BasePart(sub))),
  part part: Instance(PVInstance(BasePart(sub_1))),
) -> Bool

/// Calls `BasePart:CanSetNetworkOwnership`.
@external(javascript, "roblox:method", "CanSetNetworkOwnership")
pub fn can_set_network_ownership(
  self: Instance(PVInstance(BasePart(sub))),
) -> Variant

/// Calls `BasePart:GetClosestPointOnSurface`.
@external(javascript, "roblox:method", "GetClosestPointOnSurface")
pub fn get_closest_point_on_surface(
  self: Instance(PVInstance(BasePart(sub))),
  position position: Vector3,
) -> Vector3

/// Calls `BasePart:GetConnectedParts`.
@external(javascript, "roblox:method_array", "GetConnectedParts")
pub fn get_connected_parts(
  self: Instance(PVInstance(BasePart(sub))),
  recursive recursive: Bool,
) -> Array(Instance(Unknown))

/// Calls `BasePart:GetJoints`.
@external(javascript, "roblox:method_array", "GetJoints")
pub fn get_joints(
  self: Instance(PVInstance(BasePart(sub))),
) -> Array(Instance(Unknown))

/// Calls `BasePart:GetMass`.
@external(javascript, "roblox:method", "GetMass")
pub fn get_mass(self: Instance(PVInstance(BasePart(sub)))) -> Float

/// Calls `BasePart:GetNetworkOwner`.
@external(javascript, "roblox:method_option", "GetNetworkOwner")
pub fn get_network_owner(
  self: Instance(PVInstance(BasePart(sub))),
) -> Option(Instance(Unknown))

/// Calls `BasePart:GetNetworkOwnershipAuto`.
@external(javascript, "roblox:method", "GetNetworkOwnershipAuto")
pub fn get_network_ownership_auto(
  self: Instance(PVInstance(BasePart(sub))),
) -> Bool

/// Calls `BasePart:GetNoCollisionConstraints`.
@external(javascript, "roblox:method_array", "GetNoCollisionConstraints")
pub fn get_no_collision_constraints(
  self: Instance(PVInstance(BasePart(sub))),
) -> Array(Instance(Unknown))

/// Calls `BasePart:GetTouchingParts`.
@external(javascript, "roblox:method_array", "GetTouchingParts")
pub fn get_touching_parts(
  self: Instance(PVInstance(BasePart(sub))),
) -> Array(Instance(Unknown))

/// Calls `BasePart:GetVelocityAtPosition`.
@external(javascript, "roblox:method", "GetVelocityAtPosition")
pub fn get_velocity_at_position(
  self: Instance(PVInstance(BasePart(sub))),
  position position: Vector3,
) -> Vector3

/// Calls `BasePart:IsGrounded`.
@external(javascript, "roblox:method", "IsGrounded")
pub fn is_grounded(self: Instance(PVInstance(BasePart(sub)))) -> Bool

/// Calls `BasePart:Resize`.
@external(javascript, "roblox:method", "Resize")
pub fn resize(
  self: Instance(PVInstance(BasePart(sub))),
  normal_id normal_id: normal_id.NormalId,
  delta_amount delta_amount: Int,
) -> Bool

/// Calls `BasePart:SetNetworkOwner`.
@external(javascript, "roblox:method", "SetNetworkOwner")
pub fn set_network_owner(
  self: Instance(PVInstance(BasePart(sub))),
  player_instance player_instance: Option(Instance(Player)),
) -> Nil

/// Calls `BasePart:SetNetworkOwnershipAuto`.
@external(javascript, "roblox:method", "SetNetworkOwnershipAuto")
pub fn set_network_ownership_auto(
  self: Instance(PVInstance(BasePart(sub))),
) -> Nil

/// Calls `BasePart:TorqueToAngularAcceleration`.
@external(javascript, "roblox:method", "TorqueToAngularAcceleration")
pub fn torque_to_angular_acceleration(
  self: Instance(PVInstance(BasePart(sub))),
  torque torque: Vector3,
  ang_velocity ang_velocity: Vector3,
) -> Vector3

/// Calls `BasePart:IntersectAsync`.
@external(javascript, "roblox:yield_method_option", "IntersectAsync")
pub fn intersect_async(
  self: Instance(PVInstance(BasePart(sub))),
  parts parts: Array(Instance(sub_1)),
  collisionfidelity collisionfidelity: collision_fidelity.CollisionFidelity,
  render_fidelity render_fidelity: render_fidelity.RenderFidelity,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `BasePart:SubtractAsync`.
@external(javascript, "roblox:yield_method_option", "SubtractAsync")
pub fn subtract_async(
  self: Instance(PVInstance(BasePart(sub))),
  parts parts: Array(Instance(sub_1)),
  collisionfidelity collisionfidelity: collision_fidelity.CollisionFidelity,
  render_fidelity render_fidelity: render_fidelity.RenderFidelity,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `BasePart:UnionAsync`.
@external(javascript, "roblox:yield_method_option", "UnionAsync")
pub fn union_async(
  self: Instance(PVInstance(BasePart(sub))),
  parts parts: Array(Instance(sub_1)),
  collisionfidelity collisionfidelity: collision_fidelity.CollisionFidelity,
  render_fidelity render_fidelity: render_fidelity.RenderFidelity,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Connects to the `BasePart.TouchEnded` event.
@external(javascript, "roblox:event_connect", "TouchEnded")
pub fn on_touch_ended(
  self: Instance(PVInstance(BasePart(sub))),
  notify: fn(Instance(PVInstance(BasePart(Unknown)))) -> Nil,
) -> Connection

/// Connects once to the `BasePart.TouchEnded` event.
@external(javascript, "roblox:event_once", "TouchEnded")
pub fn once_touch_ended(
  self: Instance(PVInstance(BasePart(sub))),
  notify: fn(Instance(PVInstance(BasePart(Unknown)))) -> Nil,
) -> Connection

/// Yields until `BasePart.TouchEnded` fires.
@external(javascript, "roblox:event_wait", "TouchEnded")
pub fn wait_touch_ended(
  self: Instance(PVInstance(BasePart(sub))),
  yield: Yield,
) -> Instance(PVInstance(BasePart(Unknown)))

/// Connects to the `BasePart.Touched` event.
@external(javascript, "roblox:event_connect", "Touched")
pub fn on_touched(
  self: Instance(PVInstance(BasePart(sub))),
  notify: fn(Instance(PVInstance(BasePart(Unknown)))) -> Nil,
) -> Connection

/// Connects once to the `BasePart.Touched` event.
@external(javascript, "roblox:event_once", "Touched")
pub fn once_touched(
  self: Instance(PVInstance(BasePart(sub))),
  notify: fn(Instance(PVInstance(BasePart(Unknown)))) -> Nil,
) -> Connection

/// Yields until `BasePart.Touched` fires.
@external(javascript, "roblox:event_wait", "Touched")
pub fn wait_touched(
  self: Instance(PVInstance(BasePart(sub))),
  yield: Yield,
) -> Instance(PVInstance(BasePart(Unknown)))
