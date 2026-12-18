import gleam/option.{type Option}
import roblox/types.{
  type Array, type BasePart, type ClassToken, type GenerationService,
  type Instance, type LuauFunction, type MeshPart, type PVInstance, type Player,
  type TriangleMeshPart, type Unknown, type Variant, type Yield,
}

/// Class token for narrowing values to `GenerationService`.
pub fn class() -> ClassToken(Instance(GenerationService)) {
  types.class_token("GenerationService")
}

/// Returns the `GenerationService` singleton service.
@external(javascript, "roblox:service", "GenerationService")
pub fn service() -> Instance(GenerationService)

/// Calls `GenerationService:GetModelGenerationStatus`.
@external(javascript, "roblox:method", "GetModelGenerationStatus")
pub fn get_model_generation_status(
  self: Instance(GenerationService),
  job_id_or_key job_id_or_key: String,
) -> Variant

/// Calls `GenerationService:ConnectAsync`.
@external(javascript, "roblox:yield_method", "ConnectAsync")
pub fn connect_async(
  self: Instance(GenerationService),
  session_id session_id: String,
  sdp sdp: String,
  type_ type_: String,
  relay relay: String,
  yield yield: Yield,
) -> Variant

/// Calls `GenerationService:DisconnectAsync`.
@external(javascript, "roblox:yield_method", "DisconnectAsync")
pub fn disconnect_async(
  self: Instance(GenerationService),
  session_id session_id: String,
  yield yield: Yield,
) -> Bool

/// Calls `GenerationService:GenerateMeshAsync`.
@external(javascript, "roblox:yield_method", "GenerateMeshAsync")
pub fn generate_mesh_async(
  self: Instance(GenerationService),
  inputs inputs: Variant,
  player player: Instance(Player),
  options options: Variant,
  intermediate_result_callback intermediate_result_callback: Option(
    LuauFunction,
  ),
  yield yield: Yield,
) -> Variant

/// Calls `GenerationService:GenerateModelAsync`.
@external(javascript, "roblox:yield_method", "GenerateModelAsync")
pub fn generate_model_async(
  self: Instance(GenerationService),
  inputs inputs: Variant,
  schema schema: Variant,
  options options: Option(Variant),
  yield yield: Yield,
) -> Variant

/// Calls `GenerationService:GetGenerationBalanceAsync`.
@external(javascript, "roblox:yield_method", "GetGenerationBalanceAsync")
pub fn get_generation_balance_async(
  self: Instance(GenerationService),
  yield yield: Yield,
) -> String

/// Calls `GenerationService:GetGenerationDetailsAsync`.
@external(javascript, "roblox:yield_method", "GetGenerationDetailsAsync")
pub fn get_generation_details_async(
  self: Instance(GenerationService),
  model_ids model_ids: Array(Variant),
  input input: Variant,
  yield yield: Yield,
) -> String

/// Calls `GenerationService:GetGenerationModelSchemaAsync`.
@external(javascript, "roblox:yield_method", "GetGenerationModelSchemaAsync")
pub fn get_generation_model_schema_async(
  self: Instance(GenerationService),
  model_id model_id: String,
  yield yield: Yield,
) -> String

/// Calls `GenerationService:GetVideoGenSessionAsync`.
@external(javascript, "roblox:yield_method", "GetVideoGenSessionAsync")
pub fn get_video_gen_session_async(
  self: Instance(GenerationService),
  yield yield: Yield,
) -> Variant

/// Calls `GenerationService:GetVideoGenTriggersAsync`.
@external(javascript, "roblox:yield_method", "GetVideoGenTriggersAsync")
pub fn get_video_gen_triggers_async(
  self: Instance(GenerationService),
  session_id session_id: String,
  lookback_seconds lookback_seconds: Int,
  yield yield: Yield,
) -> Variant

/// Calls `GenerationService:ListGenerationModelsAsync`.
@external(javascript, "roblox:yield_method", "ListGenerationModelsAsync")
pub fn list_generation_models_async(
  self: Instance(GenerationService),
  query query: Variant,
  yield yield: Yield,
) -> String

/// Calls `GenerationService:LoadGeneratedMeshAsync`.
@external(javascript, "roblox:yield_method_option", "LoadGeneratedMeshAsync")
pub fn load_generated_mesh_async(
  self: Instance(GenerationService),
  generation_id generation_id: String,
  yield yield: Yield,
) -> Option(Instance(PVInstance(BasePart(TriangleMeshPart(MeshPart)))))

/// Calls `GenerationService:LoadModelGenerationResultAsync`.
@external(javascript, "roblox:yield_method_option", "LoadModelGenerationResultAsync")
pub fn load_model_generation_result_async(
  self: Instance(GenerationService),
  job_id_or_key job_id_or_key: String,
  yield yield: Yield,
) -> Option(Instance(Unknown))

/// Calls `GenerationService:SegmentMeshAsync`.
@external(javascript, "roblox:yield_method", "SegmentMeshAsync")
pub fn segment_mesh_async(
  self: Instance(GenerationService),
  mesh_part mesh_part: Instance(
    PVInstance(BasePart(TriangleMeshPart(MeshPart))),
  ),
  schema schema: Variant,
  options options: Option(Variant),
  yield yield: Yield,
) -> Variant

/// Calls `GenerationService:StartModelGenerationAsync`.
@external(javascript, "roblox:yield_method", "StartModelGenerationAsync")
pub fn start_model_generation_async(
  self: Instance(GenerationService),
  request request: Variant,
  yield yield: Yield,
) -> String

/// Calls `GenerationService:StartVideoGenSessionAsync`.
@external(javascript, "roblox:yield_method", "StartVideoGenSessionAsync")
pub fn start_video_gen_session_async(
  self: Instance(GenerationService),
  session_id session_id: String,
  prompt prompt: String,
  image_data image_data: String,
  image_s3_reference image_s3_reference: String,
  triggers triggers: Variant,
  yield yield: Yield,
) -> Bool

/// Calls `GenerationService:UpdateVideoGenSessionPromptAsync`.
@external(javascript, "roblox:yield_method", "UpdateVideoGenSessionPromptAsync")
pub fn update_video_gen_session_prompt_async(
  self: Instance(GenerationService),
  session_id session_id: String,
  prompt prompt: String,
  image_data image_data: String,
  image_s3_reference image_s3_reference: String,
  mode mode: String,
  yield yield: Yield,
) -> Bool

/// Calls `GenerationService:UpdateVideoGenSessionTriggersAsync`.
@external(javascript, "roblox:yield_method", "UpdateVideoGenSessionTriggersAsync")
pub fn update_video_gen_session_triggers_async(
  self: Instance(GenerationService),
  session_id session_id: String,
  triggers triggers: Variant,
  yield yield: Yield,
) -> Bool
