import gleam/option.{type Option}
import roblox/types.{
  type ClassToken, type Instance, type Model, type ModuleScript, type PVInstance,
  type ProceduralModel, type Vector3, type Yield,
}

/// Class token for narrowing values to `ProceduralModel`.
pub fn class() -> ClassToken(Instance(PVInstance(Model(ProceduralModel)))) {
  types.class_token("ProceduralModel")
}

/// Creates a new `ProceduralModel` instance.
@external(javascript, "roblox:new", "ProceduralModel")
pub fn new() -> Instance(PVInstance(Model(ProceduralModel)))

/// Reads the `GenerationError` property of `ProceduralModel`.
@external(javascript, "roblox:get", "GenerationError")
pub fn generation_error(
  self: Instance(PVInstance(Model(ProceduralModel))),
) -> String

/// Reads the `Generator` property of `ProceduralModel`.
@external(javascript, "roblox:get_option", "Generator")
pub fn generator(
  self: Instance(PVInstance(Model(ProceduralModel))),
) -> Option(Instance(ModuleScript))

/// Sets the `Generator` property of `ProceduralModel`.
@external(javascript, "roblox:set_option", "Generator")
pub fn set_generator(
  self: Instance(PVInstance(Model(ProceduralModel))),
  value value: Option(Instance(ModuleScript)),
) -> Nil

/// Reads the `Size` property of `ProceduralModel`.
@external(javascript, "roblox:get", "Size")
pub fn size(self: Instance(PVInstance(Model(ProceduralModel)))) -> Vector3

/// Sets the `Size` property of `ProceduralModel`.
@external(javascript, "roblox:set", "Size")
pub fn set_size(
  self: Instance(PVInstance(Model(ProceduralModel))),
  value value: Vector3,
) -> Nil

/// Calls `ProceduralModel:ForceGeneration`.
@external(javascript, "roblox:method", "ForceGeneration")
pub fn force_generation(
  self: Instance(PVInstance(Model(ProceduralModel))),
) -> Bool

/// Calls `ProceduralModel:WaitForGenerationAsync`.
@external(javascript, "roblox:yield_method", "WaitForGenerationAsync")
pub fn wait_for_generation_async(
  self: Instance(PVInstance(Model(ProceduralModel))),
  yield yield: Yield,
) -> Bool
