import roblox/types.{type ClassToken, type Instance, type MLModelDeliveryService}

/// Class token for narrowing values to `MLModelDeliveryService`.
pub fn class() -> ClassToken(Instance(MLModelDeliveryService)) {
  types.class_token("MLModelDeliveryService")
}

/// Returns the `MLModelDeliveryService` singleton service.
@external(javascript, "roblox:service", "MLModelDeliveryService")
pub fn service() -> Instance(MLModelDeliveryService)
