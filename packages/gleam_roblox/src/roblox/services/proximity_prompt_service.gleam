import roblox/enums/proximity_prompt_input_type
import roblox/types.{
  type ClassToken, type Connection, type Instance, type Player,
  type ProximityPrompt, type ProximityPromptService, type Yield,
}

/// Class token for narrowing values to `ProximityPromptService`.
pub fn class() -> ClassToken(Instance(ProximityPromptService)) {
  types.class_token("ProximityPromptService")
}

/// Creates a new `ProximityPromptService` instance.
@external(javascript, "roblox:new", "ProximityPromptService")
pub fn new() -> Instance(ProximityPromptService)

/// Returns the `ProximityPromptService` singleton service.
@external(javascript, "roblox:service", "ProximityPromptService")
pub fn service() -> Instance(ProximityPromptService)

/// Reads the `Enabled` property of `ProximityPromptService`.
@external(javascript, "roblox:get", "Enabled")
pub fn enabled(self: Instance(ProximityPromptService)) -> Bool

/// Sets the `Enabled` property of `ProximityPromptService`.
@external(javascript, "roblox:set", "Enabled")
pub fn set_enabled(
  self: Instance(ProximityPromptService),
  value value: Bool,
) -> Nil

/// Reads the `MaxIndicatorsVisible` property of `ProximityPromptService`.
@external(javascript, "roblox:get", "MaxIndicatorsVisible")
pub fn max_indicators_visible(self: Instance(ProximityPromptService)) -> Int

/// Sets the `MaxIndicatorsVisible` property of `ProximityPromptService`.
@external(javascript, "roblox:set", "MaxIndicatorsVisible")
pub fn set_max_indicators_visible(
  self: Instance(ProximityPromptService),
  value value: Int,
) -> Nil

/// Reads the `MaxPromptsVisible` property of `ProximityPromptService`.
@external(javascript, "roblox:get", "MaxPromptsVisible")
pub fn max_prompts_visible(self: Instance(ProximityPromptService)) -> Int

/// Sets the `MaxPromptsVisible` property of `ProximityPromptService`.
@external(javascript, "roblox:set", "MaxPromptsVisible")
pub fn set_max_prompts_visible(
  self: Instance(ProximityPromptService),
  value value: Int,
) -> Nil

/// Connects to the `ProximityPromptService.IndicatorHidden` event.
@external(javascript, "roblox:event_connect", "IndicatorHidden")
pub fn on_indicator_hidden(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.IndicatorHidden` event.
@external(javascript, "roblox:event_once", "IndicatorHidden")
pub fn once_indicator_hidden(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.IndicatorHidden` fires.
@external(javascript, "roblox:event_wait", "IndicatorHidden")
pub fn wait_indicator_hidden(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> Instance(ProximityPrompt)

/// Connects to the `ProximityPromptService.IndicatorShown` event.
@external(javascript, "roblox:event_connect", "IndicatorShown")
pub fn on_indicator_shown(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.IndicatorShown` event.
@external(javascript, "roblox:event_once", "IndicatorShown")
pub fn once_indicator_shown(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.IndicatorShown` fires.
@external(javascript, "roblox:event_wait", "IndicatorShown")
pub fn wait_indicator_shown(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> Instance(ProximityPrompt)

/// Connects to the `ProximityPromptService.PromptButtonHoldBegan` event.
@external(javascript, "roblox:event_connect", "PromptButtonHoldBegan")
pub fn on_prompt_button_hold_began(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.PromptButtonHoldBegan` event.
@external(javascript, "roblox:event_once", "PromptButtonHoldBegan")
pub fn once_prompt_button_hold_began(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.PromptButtonHoldBegan` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptButtonHoldBegan")
pub fn wait_prompt_button_hold_began(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> #(Instance(ProximityPrompt), Instance(Player))

/// Connects to the `ProximityPromptService.PromptButtonHoldEnded` event.
@external(javascript, "roblox:event_connect", "PromptButtonHoldEnded")
pub fn on_prompt_button_hold_ended(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.PromptButtonHoldEnded` event.
@external(javascript, "roblox:event_once", "PromptButtonHoldEnded")
pub fn once_prompt_button_hold_ended(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.PromptButtonHoldEnded` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptButtonHoldEnded")
pub fn wait_prompt_button_hold_ended(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> #(Instance(ProximityPrompt), Instance(Player))

/// Connects to the `ProximityPromptService.PromptHidden` event.
@external(javascript, "roblox:event_connect", "PromptHidden")
pub fn on_prompt_hidden(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.PromptHidden` event.
@external(javascript, "roblox:event_once", "PromptHidden")
pub fn once_prompt_hidden(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.PromptHidden` fires.
@external(javascript, "roblox:event_wait", "PromptHidden")
pub fn wait_prompt_hidden(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> Instance(ProximityPrompt)

/// Connects to the `ProximityPromptService.PromptShown` event.
@external(javascript, "roblox:event_connect", "PromptShown")
pub fn on_prompt_shown(
  self: Instance(ProximityPromptService),
  notify: fn(
    Instance(ProximityPrompt),
    proximity_prompt_input_type.ProximityPromptInputType,
  ) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.PromptShown` event.
@external(javascript, "roblox:event_once", "PromptShown")
pub fn once_prompt_shown(
  self: Instance(ProximityPromptService),
  notify: fn(
    Instance(ProximityPrompt),
    proximity_prompt_input_type.ProximityPromptInputType,
  ) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.PromptShown` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptShown")
pub fn wait_prompt_shown(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> #(
  Instance(ProximityPrompt),
  proximity_prompt_input_type.ProximityPromptInputType,
)

/// Connects to the `ProximityPromptService.PromptTriggerEnded` event.
@external(javascript, "roblox:event_connect", "PromptTriggerEnded")
pub fn on_prompt_trigger_ended(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.PromptTriggerEnded` event.
@external(javascript, "roblox:event_once", "PromptTriggerEnded")
pub fn once_prompt_trigger_ended(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.PromptTriggerEnded` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptTriggerEnded")
pub fn wait_prompt_trigger_ended(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> #(Instance(ProximityPrompt), Instance(Player))

/// Connects to the `ProximityPromptService.PromptTriggered` event.
@external(javascript, "roblox:event_connect", "PromptTriggered")
pub fn on_prompt_triggered(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Connects once to the `ProximityPromptService.PromptTriggered` event.
@external(javascript, "roblox:event_once", "PromptTriggered")
pub fn once_prompt_triggered(
  self: Instance(ProximityPromptService),
  notify: fn(Instance(ProximityPrompt), Instance(Player)) -> Nil,
) -> Connection

/// Yields until `ProximityPromptService.PromptTriggered` fires.
@external(javascript, "roblox:event_wait_tuple", "PromptTriggered")
pub fn wait_prompt_triggered(
  self: Instance(ProximityPromptService),
  yield: Yield,
) -> #(Instance(ProximityPrompt), Instance(Player))
