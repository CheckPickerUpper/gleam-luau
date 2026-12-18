/// Root Roblox `Instance` handle parameterized by its phantom class chain.
pub type Instance(sub)

/// Concrete terminal phantom marker for non-leaf creatable and service classes.
pub type Exact

/// Unknown-subclass phantom marker for dynamically narrowed or returned instances.
pub type Unknown

/// Token representing a Roblox class for runtime `IsA` narrowing.
pub opaque type ClassToken(target) {
  ClassToken(class_name: String)
}

/// Builds a class token for generated Roblox class bindings.
@internal
pub fn class_token(class_name: String) -> ClassToken(target) {
  ClassToken(class_name:)
}

/// Capability token proving the current Luau coroutine may yield.
pub type Yield

/// Live Roblox `RBXScriptConnection` handle.
pub type Connection

/// Typed Roblox `RBXScriptSignal` carrying `payload`.
pub type Signal(payload)

/// Roblox coroutine handle returned by `task` scheduling functions.
pub type Thread

/// Untyped Luau value at dynamic Roblox boundaries.
pub type Variant

/// Native Luau `buffer` value.
pub type LuauBuffer

/// Native Luau function value.
pub type LuauFunction

/// A frozen Luau array of `element`, read and passed to Roblox in place without a copy.
/// Build and read one with `roblox/array`.
pub type Array(element)

/// Roblox `AdReward` data type.
pub type AdReward

/// Roblox `Axes` data type.
pub type Axes

/// Roblox `BinaryString` data type.
pub type BinaryString

/// Roblox `BrickColor` data type.
pub type BrickColor

/// Roblox `CFrame` data type.
pub type CFrame

/// Roblox `CatalogSearchParams` data type.
pub type CatalogSearchParams

/// Roblox `ClipEvaluator` data type.
pub type ClipEvaluator

/// Roblox `CollectionHandle` data type.
pub type CollectionHandle

/// Roblox `Color3` data type.
pub type Color3

/// Roblox `ColorSequence` data type.
pub type ColorSequence

/// Roblox `ColorSequenceKeypoint` data type.
pub type ColorSequenceKeypoint

/// Roblox `Content` data type.
pub type Content

/// Roblox `ContentId` data type.
pub type ContentId

/// Roblox `DateTime` data type.
pub type DateTime

/// Roblox `Faces` data type.
pub type Faces

/// Roblox `FloatCurveKey` data type.
pub type FloatCurveKey

/// Roblox `Font` data type.
pub type Font

/// Roblox `NumberRange` data type.
pub type NumberRange

/// Roblox `NumberSequence` data type.
pub type NumberSequence

/// Roblox `NumberSequenceKeypoint` data type.
pub type NumberSequenceKeypoint

/// Roblox `OptionalCoordinateFrame` data type.
pub type OptionalCoordinateFrame

/// Roblox `OverlapParams` data type.
pub type OverlapParams

/// Roblox `Path2DControlPoint` data type.
pub type Path2DControlPoint

/// Roblox `PhysicalProperties` data type.
pub type PhysicalProperties

/// Roblox `ProtectedString` data type.
pub type ProtectedString

/// Roblox `QDir` data type.
pub type QDir

/// Roblox `Random` data type.
pub type Random

/// Roblox `Ray` data type.
pub type Ray

/// Roblox `RaycastParams` data type.
pub type RaycastParams

/// Roblox `RaycastResult` data type.
pub type RaycastResult

/// Roblox `Rect` data type.
pub type Rect

/// Roblox `Region3` data type.
pub type Region3

/// Roblox `Region3int16` data type.
pub type Region3int16

/// Roblox `RotationCurveKey` data type.
pub type RotationCurveKey

/// Roblox `ScopedInstanceIdentity` data type.
pub type ScopedInstanceIdentity

/// Roblox `Secret` data type.
pub type Secret

/// Roblox `SecurityCapabilities` data type.
pub type SecurityCapabilities

/// Roblox `SharedTable` data type.
pub type SharedTable

/// Roblox `TweenInfo` data type.
pub type TweenInfo

/// Roblox `UDim` data type.
pub type UDim

/// Roblox `UDim2` data type.
pub type UDim2

/// Roblox `User` data type.
pub type User

/// Roblox `ValueCurveKey` data type.
pub type ValueCurveKey

/// Roblox `Vector2` data type.
pub type Vector2

/// Roblox `Vector3` data type.
pub type Vector3

/// Roblox `Vector3int16` data type.
pub type Vector3int16

/// Roblox `Capture` object.
pub type Capture

/// Roblox `ConfigSnapshot` object.
pub type ConfigSnapshot

/// Roblox `DataModelDiff` object.
pub type DataModelDiff

/// Roblox `EditableImage` object.
pub type EditableImage

/// Roblox `EditableMesh` object.
pub type EditableMesh

/// Roblox `FeatureMatchingSession` object.
pub type FeatureMatchingSession

/// Roblox `FeatureSearchParams` object.
pub type FeatureSearchParams

/// Roblox `Logger` object.
pub type Logger

/// Roblox `MLSession` object.
pub type MLSession

/// Roblox `Object` object.
pub type Object

/// Roblox `ParticipantHandle` object.
pub type ParticipantHandle

/// Roblox `TerrainIterateOperation` object.
pub type TerrainIterateOperation

/// Roblox `TerrainModifyOperation` object.
pub type TerrainModifyOperation

/// Roblox `TerrainReadOperation` object.
pub type TerrainReadOperation

/// Roblox `TerrainWriteOperation` object.
pub type TerrainWriteOperation

/// Roblox `TestCase` object.
pub type TestCase

/// Roblox `TestRunResult` object.
pub type TestRunResult

/// Roblox `TestSuite` object.
pub type TestSuite

/// Roblox `VideoSampler` object.
pub type VideoSampler

/// Roblox `WebStreamClient` object.
pub type WebStreamClient

/// Phantom type tag for `Accessory`.
pub type Accessory

/// Phantom type tag for `AccessoryDescription`.
pub type AccessoryDescription

/// Phantom type tag for `AccountService`.
pub type AccountService

/// Phantom type tag for `Accoutrement` and its subclasses.
pub type Accoutrement(sub)

/// Phantom type tag for `AchievementService`.
pub type AchievementService

/// Phantom type tag for `ActivityHistoryEventService`.
pub type ActivityHistoryEventService

/// Phantom type tag for `Actor`.
pub type Actor

/// Phantom type tag for `AdGui`.
pub type AdGui

/// Phantom type tag for `AdPlacement`.
pub type AdPlacement

/// Phantom type tag for `AdPortal`.
pub type AdPortal

/// Phantom type tag for `AdService`.
pub type AdService

/// Phantom type tag for `AdvancedDragger`.
pub type AdvancedDragger

/// Phantom type tag for `AirController`.
pub type AirController

/// Phantom type tag for `AlignOrientation`.
pub type AlignOrientation

/// Phantom type tag for `AlignPosition`.
pub type AlignPosition

/// Phantom type tag for `AnalyticsService`.
pub type AnalyticsService

/// Phantom type tag for `AngularVelocity`.
pub type AngularVelocity

/// Phantom type tag for `AnimatedImageService`.
pub type AnimatedImageService

/// Phantom type tag for `Animation`.
pub type Animation

/// Phantom type tag for `AnimationClip` and its subclasses.
pub type AnimationClip(sub)

/// Phantom type tag for `AnimationClipProvider`.
pub type AnimationClipProvider

/// Phantom type tag for `AnimationConstraint`.
pub type AnimationConstraint

/// Phantom type tag for `AnimationController`.
pub type AnimationController

/// Phantom type tag for `AnimationFromVideoCreatorService`.
pub type AnimationFromVideoCreatorService

/// Phantom type tag for `AnimationFromVideoCreatorStudioService`.
pub type AnimationFromVideoCreatorStudioService

/// Phantom type tag for `AnimationGraphDefinition`.
pub type AnimationGraphDefinition

/// Phantom type tag for `AnimationImportData`.
pub type AnimationImportData

/// Phantom type tag for `AnimationNodeDefinition`.
pub type AnimationNodeDefinition

/// Phantom type tag for `AnimationPlayer`.
pub type AnimationPlayer

/// Phantom type tag for `AnimationRigData`.
pub type AnimationRigData

/// Phantom type tag for `AnimationTrack`.
pub type AnimationTrack

/// Phantom type tag for `AnimationValueNodeDefinition`.
pub type AnimationValueNodeDefinition

/// Phantom type tag for `AnimationValueOutputDefinition`.
pub type AnimationValueOutputDefinition

/// Phantom type tag for `Animator`.
pub type Animator

/// Phantom type tag for `Annotation` and its subclasses.
pub type Annotation(sub)

/// Phantom type tag for `AnnotationsService`.
pub type AnnotationsService

/// Phantom type tag for `AppAgeSignalsService`.
pub type AppAgeSignalsService

/// Phantom type tag for `AppLifecycleObserverService`.
pub type AppLifecycleObserverService

/// Phantom type tag for `AppRatingPromptService`.
pub type AppRatingPromptService

/// Phantom type tag for `AppStorageService`.
pub type AppStorageService

/// Phantom type tag for `AppUpdateService`.
pub type AppUpdateService

/// Phantom type tag for `ArcHandles`.
pub type ArcHandles

/// Phantom type tag for `AssetCounterService`.
pub type AssetCounterService

/// Phantom type tag for `AssetDeliveryProxy`.
pub type AssetDeliveryProxy

/// Phantom type tag for `AssetImportService`.
pub type AssetImportService

/// Phantom type tag for `AssetManagerService`.
pub type AssetManagerService

/// Phantom type tag for `AssetPatchSettings`.
pub type AssetPatchSettings

/// Phantom type tag for `AssetQualityService`.
pub type AssetQualityService

/// Phantom type tag for `AssetService`.
pub type AssetService

/// Phantom type tag for `Atmosphere`.
pub type Atmosphere

/// Phantom type tag for `AtmosphereSensor`.
pub type AtmosphereSensor

/// Phantom type tag for `Attachment` and its subclasses.
pub type Attachment(sub)

/// Phantom type tag for `AudioAnalyzer`.
pub type AudioAnalyzer

/// Phantom type tag for `AudioChannelMixer`.
pub type AudioChannelMixer

/// Phantom type tag for `AudioChannelSplitter`.
pub type AudioChannelSplitter

/// Phantom type tag for `AudioChorus`.
pub type AudioChorus

/// Phantom type tag for `AudioCompressor`.
pub type AudioCompressor

/// Phantom type tag for `AudioDeviceInput`.
pub type AudioDeviceInput

/// Phantom type tag for `AudioDeviceOutput`.
pub type AudioDeviceOutput

/// Phantom type tag for `AudioDistortion`.
pub type AudioDistortion

/// Phantom type tag for `AudioEcho`.
pub type AudioEcho

/// Phantom type tag for `AudioEmitter`.
pub type AudioEmitter

/// Phantom type tag for `AudioEqualizer`.
pub type AudioEqualizer

/// Phantom type tag for `AudioFader`.
pub type AudioFader

/// Phantom type tag for `AudioFilter`.
pub type AudioFilter

/// Phantom type tag for `AudioFlanger`.
pub type AudioFlanger

/// Phantom type tag for `AudioFocusService`.
pub type AudioFocusService

/// Phantom type tag for `AudioGate`.
pub type AudioGate

/// Phantom type tag for `AudioLimiter`.
pub type AudioLimiter

/// Phantom type tag for `AudioListener`.
pub type AudioListener

/// Phantom type tag for `AudioPages`.
pub type AudioPages

/// Phantom type tag for `AudioPitchShifter`.
pub type AudioPitchShifter

/// Phantom type tag for `AudioPlayer`.
pub type AudioPlayer

/// Phantom type tag for `AudioRecorder`.
pub type AudioRecorder

/// Phantom type tag for `AudioReverb`.
pub type AudioReverb

/// Phantom type tag for `AudioSearchParams`.
pub type AudioSearchParams

/// Phantom type tag for `AudioSpeechToText`.
pub type AudioSpeechToText

/// Phantom type tag for `AudioStreamReader`.
pub type AudioStreamReader

/// Phantom type tag for `AudioStreamWriter`.
pub type AudioStreamWriter

/// Phantom type tag for `AudioTextToSpeech`.
pub type AudioTextToSpeech

/// Phantom type tag for `AudioTremolo`.
pub type AudioTremolo

/// Phantom type tag for `AudioWindSynthesizer`.
pub type AudioWindSynthesizer

/// Phantom type tag for `AvatarAbilityRules`.
pub type AvatarAbilityRules

/// Phantom type tag for `AvatarAccessoryRules`.
pub type AvatarAccessoryRules

/// Phantom type tag for `AvatarAnimationRules`.
pub type AvatarAnimationRules

/// Phantom type tag for `AvatarBodyRules`.
pub type AvatarBodyRules

/// Phantom type tag for `AvatarChatService`.
pub type AvatarChatService

/// Phantom type tag for `AvatarClothingRules`.
pub type AvatarClothingRules

/// Phantom type tag for `AvatarCollisionRules`.
pub type AvatarCollisionRules

/// Phantom type tag for `AvatarCreationService`.
pub type AvatarCreationService

/// Phantom type tag for `AvatarEditorService`.
pub type AvatarEditorService

/// Phantom type tag for `AvatarEffectDescription`.
pub type AvatarEffectDescription

/// Phantom type tag for `AvatarImportService`.
pub type AvatarImportService

/// Phantom type tag for `AvatarRules`.
pub type AvatarRules

/// Phantom type tag for `AvatarSettings`.
pub type AvatarSettings

/// Phantom type tag for `BackendReplicatedStorage`.
pub type BackendReplicatedStorage

/// Phantom type tag for `BackendServerScriptService`.
pub type BackendServerScriptService

/// Phantom type tag for `BackendServerStorage`.
pub type BackendServerStorage

/// Phantom type tag for `Backpack`.
pub type Backpack

/// Phantom type tag for `BackpackItem` and its subclasses.
pub type BackpackItem(sub)

/// Phantom type tag for `BadgeService`.
pub type BadgeService

/// Phantom type tag for `BallSocketConstraint`.
pub type BallSocketConstraint

/// Phantom type tag for `BanHistoryPages`.
pub type BanHistoryPages

/// Phantom type tag for `BaseCoreGuiConfiguration` and its subclasses.
pub type BaseCoreGuiConfiguration(sub)

/// Phantom type tag for `BaseImportData` and its subclasses.
pub type BaseImportData(sub)

/// Phantom type tag for `BasePart` and its subclasses.
pub type BasePart(sub)

/// Phantom type tag for `BasePlayerGui` and its subclasses.
pub type BasePlayerGui(sub)

/// Phantom type tag for `BaseScript` and its subclasses.
pub type BaseScript(sub)

/// Phantom type tag for `BaseWrap` and its subclasses.
pub type BaseWrap(sub)

/// Phantom type tag for `Beam`.
pub type Beam

/// Phantom type tag for `BillboardGui`.
pub type BillboardGui

/// Phantom type tag for `BinaryStringValue`.
pub type BinaryStringValue

/// Phantom type tag for `BindableEvent`.
pub type BindableEvent

/// Phantom type tag for `BindableFunction`.
pub type BindableFunction

/// Phantom type tag for `BlockMesh`.
pub type BlockMesh

/// Phantom type tag for `BloomEffect`.
pub type BloomEffect

/// Phantom type tag for `BlurEffect`.
pub type BlurEffect

/// Phantom type tag for `BodyColors`.
pub type BodyColors

/// Phantom type tag for `BodyPartDescription`.
pub type BodyPartDescription

/// Phantom type tag for `Bone`.
pub type Bone

/// Phantom type tag for `BoolValue`.
pub type BoolValue

/// Phantom type tag for `BoxHandleAdornment`.
pub type BoxHandleAdornment

/// Phantom type tag for `BranchService`.
pub type BranchService

/// Phantom type tag for `Breakpoint`.
pub type Breakpoint

/// Phantom type tag for `BrickColorValue`.
pub type BrickColorValue

/// Phantom type tag for `BrowserService`.
pub type BrowserService

/// Phantom type tag for `BubbleChatConfiguration`.
pub type BubbleChatConfiguration

/// Phantom type tag for `BubbleChatMessageProperties`.
pub type BubbleChatMessageProperties

/// Phantom type tag for `BugReporterService`.
pub type BugReporterService

/// Phantom type tag for `BuoyancySensor`.
pub type BuoyancySensor

/// Phantom type tag for `CFrameValue`.
pub type CFrameValue

/// Phantom type tag for `CSGDictionaryService`.
pub type CSGDictionaryService

/// Phantom type tag for `CacheableContentProvider` and its subclasses.
pub type CacheableContentProvider(sub)

/// Phantom type tag for `CallingService`.
pub type CallingService

/// Phantom type tag for `CalloutService`.
pub type CalloutService

/// Phantom type tag for `Camera` and its subclasses.
pub type Camera(sub)

/// Phantom type tag for `CanvasGroup`.
pub type CanvasGroup

/// Phantom type tag for `CaptureService`.
pub type CaptureService

/// Phantom type tag for `CapturesViewConfiguration`.
pub type CapturesViewConfiguration

/// Phantom type tag for `CatalogPages`.
pub type CatalogPages

/// Phantom type tag for `ChangeHistoryService`.
pub type ChangeHistoryService

/// Phantom type tag for `ChangeHistoryStreamingService`.
pub type ChangeHistoryStreamingService

/// Phantom type tag for `ChannelSelectorSoundEffect`.
pub type ChannelSelectorSoundEffect

/// Phantom type tag for `ChannelTabsConfiguration`.
pub type ChannelTabsConfiguration

/// Phantom type tag for `CharacterMesh`.
pub type CharacterMesh

/// Phantom type tag for `Chat`.
pub type Chat

/// Phantom type tag for `ChatInputBarConfiguration`.
pub type ChatInputBarConfiguration

/// Phantom type tag for `ChatWindowConfiguration`.
pub type ChatWindowConfiguration

/// Phantom type tag for `ChatWindowMessageProperties`.
pub type ChatWindowMessageProperties

/// Phantom type tag for `ChorusSoundEffect`.
pub type ChorusSoundEffect

/// Phantom type tag for `ClickDetector` and its subclasses.
pub type ClickDetector(sub)

/// Phantom type tag for `ClientStorageService`.
pub type ClientStorageService

/// Phantom type tag for `ClimbController`.
pub type ClimbController

/// Phantom type tag for `Clothing` and its subclasses.
pub type Clothing(sub)

/// Phantom type tag for `CloudCRUDService`.
pub type CloudCRUDService

/// Phantom type tag for `CloudClientService`.
pub type CloudClientService

/// Phantom type tag for `CloudExecutionService`.
pub type CloudExecutionService

/// Phantom type tag for `Clouds`.
pub type Clouds

/// Phantom type tag for `ClusterPacketCache`.
pub type ClusterPacketCache

/// Phantom type tag for `CollaboratorsService`.
pub type CollaboratorsService

/// Phantom type tag for `CollectionService`.
pub type CollectionService

/// Phantom type tag for `Color3Value`.
pub type Color3Value

/// Phantom type tag for `ColorCorrectionEffect`.
pub type ColorCorrectionEffect

/// Phantom type tag for `ColorGradingEffect`.
pub type ColorGradingEffect

/// Phantom type tag for `CommerceService`.
pub type CommerceService

/// Phantom type tag for `CompositeValueCurve`.
pub type CompositeValueCurve

/// Phantom type tag for `CompressorSoundEffect`.
pub type CompressorSoundEffect

/// Phantom type tag for `ComputeFunctionEditingService`.
pub type ComputeFunctionEditingService

/// Phantom type tag for `ComputeFunctionService`.
pub type ComputeFunctionService

/// Phantom type tag for `ConeHandleAdornment`.
pub type ConeHandleAdornment

/// Phantom type tag for `ConfigService`.
pub type ConfigService

/// Phantom type tag for `Configuration`.
pub type Configuration

/// Phantom type tag for `ConfigureServerService`.
pub type ConfigureServerService

/// Phantom type tag for `ConnectivityService`.
pub type ConnectivityService

/// Phantom type tag for `Constraint` and its subclasses.
pub type Constraint(sub)

/// Phantom type tag for `ContentProvider`.
pub type ContentProvider

/// Phantom type tag for `ContextActionService`.
pub type ContextActionService

/// Phantom type tag for `ControlState`.
pub type ControlState

/// Phantom type tag for `Controller` and its subclasses.
pub type Controller(sub)

/// Phantom type tag for `ControllerBase` and its subclasses.
pub type ControllerBase(sub)

/// Phantom type tag for `ControllerManager`.
pub type ControllerManager

/// Phantom type tag for `ControllerPartSensor`.
pub type ControllerPartSensor

/// Phantom type tag for `ControllerSensor` and its subclasses.
pub type ControllerSensor(sub)

/// Phantom type tag for `ControllerService`.
pub type ControllerService

/// Phantom type tag for `CookiesService`.
pub type CookiesService

/// Phantom type tag for `CoreGui`.
pub type CoreGui

/// Phantom type tag for `CoreGuiConfiguration`.
pub type CoreGuiConfiguration

/// Phantom type tag for `CorePackages`.
pub type CorePackages

/// Phantom type tag for `CoreScriptDebuggingManagerHelper`.
pub type CoreScriptDebuggingManagerHelper

/// Phantom type tag for `CoreScriptSyncService`.
pub type CoreScriptSyncService

/// Phantom type tag for `CornerWedgePart`.
pub type CornerWedgePart

/// Phantom type tag for `CreationDBService`.
pub type CreationDBService

/// Phantom type tag for `CreatorStoreService`.
pub type CreatorStoreService

/// Phantom type tag for `CrossDMCommandService`.
pub type CrossDMCommandService

/// Phantom type tag for `CrossDMScriptChangeListener`.
pub type CrossDMScriptChangeListener

/// Phantom type tag for `CurveAnimation`.
pub type CurveAnimation

/// Phantom type tag for `CustomFaceControls`.
pub type CustomFaceControls

/// Phantom type tag for `CustomLog`.
pub type CustomLog

/// Phantom type tag for `CylinderHandleAdornment`.
pub type CylinderHandleAdornment

/// Phantom type tag for `CylindricalConstraint`.
pub type CylindricalConstraint

/// Phantom type tag for `DataModel`.
pub type DataModel

/// Phantom type tag for `DataModelChangeLogService`.
pub type DataModelChangeLogService

/// Phantom type tag for `DataModelMesh` and its subclasses.
pub type DataModelMesh(sub)

/// Phantom type tag for `DataStore`.
pub type DataStore

/// Phantom type tag for `DataStoreGetOptions`.
pub type DataStoreGetOptions

/// Phantom type tag for `DataStoreIncrementOptions`.
pub type DataStoreIncrementOptions

/// Phantom type tag for `DataStoreInfo`.
pub type DataStoreInfo

/// Phantom type tag for `DataStoreKey`.
pub type DataStoreKey

/// Phantom type tag for `DataStoreKeyInfo`.
pub type DataStoreKeyInfo

/// Phantom type tag for `DataStoreKeyPages`.
pub type DataStoreKeyPages

/// Phantom type tag for `DataStoreListingPages`.
pub type DataStoreListingPages

/// Phantom type tag for `DataStoreObjectVersionInfo`.
pub type DataStoreObjectVersionInfo

/// Phantom type tag for `DataStoreOptions`.
pub type DataStoreOptions

/// Phantom type tag for `DataStorePages`.
pub type DataStorePages

/// Phantom type tag for `DataStoreService`.
pub type DataStoreService

/// Phantom type tag for `DataStoreSetOptions`.
pub type DataStoreSetOptions

/// Phantom type tag for `DataStoreVersionPages`.
pub type DataStoreVersionPages

/// Phantom type tag for `Debris`.
pub type Debris

/// Phantom type tag for `DebugSettings`.
pub type DebugSettings

/// Phantom type tag for `DebuggablePluginWatcher`.
pub type DebuggablePluginWatcher

/// Phantom type tag for `DebuggerBreakpoint`.
pub type DebuggerBreakpoint

/// Phantom type tag for `DebuggerConnectionManager`.
pub type DebuggerConnectionManager

/// Phantom type tag for `DebuggerManager`.
pub type DebuggerManager

/// Phantom type tag for `DebuggerUIService`.
pub type DebuggerUIService

/// Phantom type tag for `DebuggerWatch`.
pub type DebuggerWatch

/// Phantom type tag for `Decal` and its subclasses.
pub type Decal(sub)

/// Phantom type tag for `DeferredAssetManagerService`.
pub type DeferredAssetManagerService

/// Phantom type tag for `DepthOfFieldEffect`.
pub type DepthOfFieldEffect

/// Phantom type tag for `DesignFoundationsService`.
pub type DesignFoundationsService

/// Phantom type tag for `DeviceDisplayService`.
pub type DeviceDisplayService

/// Phantom type tag for `DeviceIdService`.
pub type DeviceIdService

/// Phantom type tag for `Dialog`.
pub type Dialog

/// Phantom type tag for `DialogChoice`.
pub type DialogChoice

/// Phantom type tag for `DigitsRigDescription`.
pub type DigitsRigDescription

/// Phantom type tag for `DistortionSoundEffect`.
pub type DistortionSoundEffect

/// Phantom type tag for `DockWidgetPluginGui`.
pub type DockWidgetPluginGui

/// Phantom type tag for `DraftsService`.
pub type DraftsService

/// Phantom type tag for `DragDetector`.
pub type DragDetector

/// Phantom type tag for `Dragger`.
pub type Dragger

/// Phantom type tag for `DraggerService`.
pub type DraggerService

/// Phantom type tag for `DynamicRotate`.
pub type DynamicRotate

/// Phantom type tag for `EchoSoundEffect`.
pub type EchoSoundEffect

/// Phantom type tag for `EditableService`.
pub type EditableService

/// Phantom type tag for `EditorSourceService`.
pub type EditorSourceService

/// Phantom type tag for `EncodingService`.
pub type EncodingService

/// Phantom type tag for `EqualizerSoundEffect`.
pub type EqualizerSoundEffect

/// Phantom type tag for `EulerRotationCurve`.
pub type EulerRotationCurve

/// Phantom type tag for `EventIngestService`.
pub type EventIngestService

/// Phantom type tag for `ExampleV2Service`.
pub type ExampleV2Service

/// Phantom type tag for `ExperienceAuthService`.
pub type ExperienceAuthService

/// Phantom type tag for `ExperienceInviteOptions`.
pub type ExperienceInviteOptions

/// Phantom type tag for `ExperienceNotificationService`.
pub type ExperienceNotificationService

/// Phantom type tag for `ExperienceService`.
pub type ExperienceService

/// Phantom type tag for `ExperienceStateCaptureService`.
pub type ExperienceStateCaptureService

/// Phantom type tag for `ExperienceStateRecordingService`.
pub type ExperienceStateRecordingService

/// Phantom type tag for `ExplorerFilter`.
pub type ExplorerFilter

/// Phantom type tag for `ExplorerServiceVisibilityService`.
pub type ExplorerServiceVisibilityService

/// Phantom type tag for `Explosion`.
pub type Explosion

/// Phantom type tag for `ExternalIdentityService`.
pub type ExternalIdentityService

/// Phantom type tag for `FaceAnimatorService`.
pub type FaceAnimatorService

/// Phantom type tag for `FaceControls` and its subclasses.
pub type FaceControls(sub)

/// Phantom type tag for `FaceInstance` and its subclasses.
pub type FaceInstance(sub)

/// Phantom type tag for `FacialAgeEstimationService`.
pub type FacialAgeEstimationService

/// Phantom type tag for `FacialAnimationRecordingService`.
pub type FacialAnimationRecordingService

/// Phantom type tag for `FacialAnimationStreamingServiceV2`.
pub type FacialAnimationStreamingServiceV2

/// Phantom type tag for `Feature` and its subclasses.
pub type Feature(sub)

/// Phantom type tag for `FeatureMatchingService`.
pub type FeatureMatchingService

/// Phantom type tag for `FeatureMatchingTable`.
pub type FeatureMatchingTable

/// Phantom type tag for `FeatureRestrictionManager`.
pub type FeatureRestrictionManager

/// Phantom type tag for `FileManagerService`.
pub type FileManagerService

/// Phantom type tag for `FileMesh` and its subclasses.
pub type FileMesh(sub)

/// Phantom type tag for `FilePickerService`.
pub type FilePickerService

/// Phantom type tag for `FileSyncReplicationService`.
pub type FileSyncReplicationService

/// Phantom type tag for `Fire`.
pub type Fire

/// Phantom type tag for `FlagStandService`.
pub type FlagStandService

/// Phantom type tag for `FlangeSoundEffect`.
pub type FlangeSoundEffect

/// Phantom type tag for `FloatCurve`.
pub type FloatCurve

/// Phantom type tag for `FluidForceSensor`.
pub type FluidForceSensor

/// Phantom type tag for `FlyweightService` and its subclasses.
pub type FlyweightService(sub)

/// Phantom type tag for `Folder` and its subclasses.
pub type Folder(sub)

/// Phantom type tag for `FollowRotationBoneBehavior`.
pub type FollowRotationBoneBehavior

/// Phantom type tag for `FollowTwistBoneBehavior`.
pub type FollowTwistBoneBehavior

/// Phantom type tag for `ForceField`.
pub type ForceField

/// Phantom type tag for `Frame`.
pub type Frame

/// Phantom type tag for `FriendPages`.
pub type FriendPages

/// Phantom type tag for `FriendService`.
pub type FriendService

/// Phantom type tag for `FriendsCallingService`.
pub type FriendsCallingService

/// Phantom type tag for `GameDownloaderService`.
pub type GameDownloaderService

/// Phantom type tag for `GamePassService`.
pub type GamePassService

/// Phantom type tag for `GameSettings`.
pub type GameSettings

/// Phantom type tag for `GamepadService`.
pub type GamepadService

/// Phantom type tag for `GeneratedFolder`.
pub type GeneratedFolder

/// Phantom type tag for `GenerationService`.
pub type GenerationService

/// Phantom type tag for `GenericChallengeService`.
pub type GenericChallengeService

/// Phantom type tag for `Geometry`.
pub type Geometry

/// Phantom type tag for `GeometryService`.
pub type GeometryService

/// Phantom type tag for `GetTextBoundsParams`.
pub type GetTextBoundsParams

/// Phantom type tag for `GlobalDataStore` and its subclasses.
pub type GlobalDataStore(sub)

/// Phantom type tag for `GlobalSettings`.
pub type GlobalSettings

/// Phantom type tag for `GongService`.
pub type GongService

/// Phantom type tag for `GroundController`.
pub type GroundController

/// Phantom type tag for `GroupImportData`.
pub type GroupImportData

/// Phantom type tag for `GroupService`.
pub type GroupService

/// Phantom type tag for `GuiBase2d` and its subclasses.
pub type GuiBase2d(sub)

/// Phantom type tag for `GuiBase3d` and its subclasses.
pub type GuiBase3d(sub)

/// Phantom type tag for `GuiButton` and its subclasses.
pub type GuiButton(sub)

/// Phantom type tag for `GuiObject` and its subclasses.
pub type GuiObject(sub)

/// Phantom type tag for `GuiService`.
pub type GuiService

/// Phantom type tag for `GuidRegistryService`.
pub type GuidRegistryService

/// Phantom type tag for `HSRDataContentProvider`.
pub type HSRDataContentProvider

/// Phantom type tag for `HandleAdornment` and its subclasses.
pub type HandleAdornment(sub)

/// Phantom type tag for `Handles`.
pub type Handles

/// Phantom type tag for `HapticEffect`.
pub type HapticEffect

/// Phantom type tag for `HapticService`.
pub type HapticService

/// Phantom type tag for `HarmonyService`.
pub type HarmonyService

/// Phantom type tag for `HeapProfilerService`.
pub type HeapProfilerService

/// Phantom type tag for `HeatmapQueryService`.
pub type HeatmapQueryService

/// Phantom type tag for `HeatmapService`.
pub type HeatmapService

/// Phantom type tag for `HeightmapImporterService`.
pub type HeightmapImporterService

/// Phantom type tag for `HiddenPlayerService`.
pub type HiddenPlayerService

/// Phantom type tag for `HiddenSurfaceRemovalAsset`.
pub type HiddenSurfaceRemovalAsset

/// Phantom type tag for `Highlight`.
pub type Highlight

/// Phantom type tag for `HingeConstraint`.
pub type HingeConstraint

/// Phantom type tag for `Hole`.
pub type Hole

/// Phantom type tag for `HttpRbxApiService`.
pub type HttpRbxApiService

/// Phantom type tag for `HttpService`.
pub type HttpService

/// Phantom type tag for `Humanoid`.
pub type Humanoid

/// Phantom type tag for `HumanoidController`.
pub type HumanoidController

/// Phantom type tag for `HumanoidDescription`.
pub type HumanoidDescription

/// Phantom type tag for `HumanoidRigDescription`.
pub type HumanoidRigDescription

/// Phantom type tag for `IKControl`.
pub type IKControl

/// Phantom type tag for `ILegacyStudioBridge` and its subclasses.
pub type ILegacyStudioBridge(sub)

/// Phantom type tag for `IXPService`.
pub type IXPService

/// Phantom type tag for `ImageButton`.
pub type ImageButton

/// Phantom type tag for `ImageHandleAdornment`.
pub type ImageHandleAdornment

/// Phantom type tag for `ImageLabel`.
pub type ImageLabel

/// Phantom type tag for `ImageScreenCaptureService`.
pub type ImageScreenCaptureService

/// Phantom type tag for `ImportSession`.
pub type ImportSession

/// Phantom type tag for `IncrementalPatchBuilder`.
pub type IncrementalPatchBuilder

/// Phantom type tag for `InputAction`.
pub type InputAction

/// Phantom type tag for `InputActionLabel`.
pub type InputActionLabel

/// Phantom type tag for `InputBinding`.
pub type InputBinding

/// Phantom type tag for `InputContext`.
pub type InputContext

/// Phantom type tag for `InputDebugService`.
pub type InputDebugService

/// Phantom type tag for `InputObject`.
pub type InputObject

/// Phantom type tag for `InputReplayService`.
pub type InputReplayService

/// Phantom type tag for `InsertService`.
pub type InsertService

/// Phantom type tag for `InstanceAdornment` and its subclasses.
pub type InstanceAdornment(sub)

/// Phantom type tag for `InstanceExtensionsService`.
pub type InstanceExtensionsService

/// Phantom type tag for `InstanceFileSyncService`.
pub type InstanceFileSyncService

/// Phantom type tag for `InstanceRegistryService`.
pub type InstanceRegistryService

/// Phantom type tag for `IntValue`.
pub type IntValue

/// Phantom type tag for `IntegrityService`.
pub type IntegrityService

/// Phantom type tag for `IntentService`.
pub type IntentService

/// Phantom type tag for `InternalMessagingService`.
pub type InternalMessagingService

/// Phantom type tag for `InternalMessagingServiceVerifier`.
pub type InternalMessagingServiceVerifier

/// Phantom type tag for `InternalSyncItem`.
pub type InternalSyncItem

/// Phantom type tag for `InternalSyncService`.
pub type InternalSyncService

/// Phantom type tag for `IntersectOperation`.
pub type IntersectOperation

/// Phantom type tag for `InventoryPages`.
pub type InventoryPages

/// Phantom type tag for `JointInstance` and its subclasses.
pub type JointInstance(sub)

/// Phantom type tag for `KeyboardService`.
pub type KeyboardService

/// Phantom type tag for `Keyframe`.
pub type Keyframe

/// Phantom type tag for `KeyframeMarker`.
pub type KeyframeMarker

/// Phantom type tag for `KeyframeSequence`.
pub type KeyframeSequence

/// Phantom type tag for `KeyframeSequenceProvider`.
pub type KeyframeSequenceProvider

/// Phantom type tag for `LanguageService`.
pub type LanguageService

/// Phantom type tag for `LayerCollector` and its subclasses.
pub type LayerCollector(sub)

/// Phantom type tag for `LegacyStudioBridge`.
pub type LegacyStudioBridge

/// Phantom type tag for `Light` and its subclasses.
pub type Light(sub)

/// Phantom type tag for `Lighting`.
pub type Lighting

/// Phantom type tag for `LineForce`.
pub type LineForce

/// Phantom type tag for `LineHandleAdornment`.
pub type LineHandleAdornment

/// Phantom type tag for `LinearVelocity`.
pub type LinearVelocity

/// Phantom type tag for `LinkedInstanceService`.
pub type LinkedInstanceService

/// Phantom type tag for `LinkingService`.
pub type LinkingService

/// Phantom type tag for `LiveScriptingService`.
pub type LiveScriptingService

/// Phantom type tag for `LiveSyncService`.
pub type LiveSyncService

/// Phantom type tag for `LoadedFileService`.
pub type LoadedFileService

/// Phantom type tag for `LocalScript`.
pub type LocalScript

/// Phantom type tag for `LocalStorageService` and its subclasses.
pub type LocalStorageService(sub)

/// Phantom type tag for `LocalizationService`.
pub type LocalizationService

/// Phantom type tag for `LocalizationTable`.
pub type LocalizationTable

/// Phantom type tag for `LodDataService`.
pub type LodDataService

/// Phantom type tag for `LogReporterService`.
pub type LogReporterService

/// Phantom type tag for `LogService`.
pub type LogService

/// Phantom type tag for `LoginService`.
pub type LoginService

/// Phantom type tag for `LuaSettings`.
pub type LuaSettings

/// Phantom type tag for `LuaWebService`.
pub type LuaWebService

/// Phantom type tag for `LuauExpressionService`.
pub type LuauExpressionService

/// Phantom type tag for `LuauScriptAnalyzerService`.
pub type LuauScriptAnalyzerService

/// Phantom type tag for `MLModelDeliveryService`.
pub type MLModelDeliveryService

/// Phantom type tag for `MLService`.
pub type MLService

/// Phantom type tag for `MakeupDescription`.
pub type MakeupDescription

/// Phantom type tag for `MarkerCurve`.
pub type MarkerCurve

/// Phantom type tag for `MarketplaceService`.
pub type MarketplaceService

/// Phantom type tag for `MatchmakingService`.
pub type MatchmakingService

/// Phantom type tag for `MaterialGenerationService`.
pub type MaterialGenerationService

/// Phantom type tag for `MaterialImportData`.
pub type MaterialImportData

/// Phantom type tag for `MaterialService`.
pub type MaterialService

/// Phantom type tag for `MaterialVariant`.
pub type MaterialVariant

/// Phantom type tag for `MemStorageService`.
pub type MemStorageService

/// Phantom type tag for `MemoryStoreDistributedCounter`.
pub type MemoryStoreDistributedCounter

/// Phantom type tag for `MemoryStoreHashMap`.
pub type MemoryStoreHashMap

/// Phantom type tag for `MemoryStoreHashMapPages`.
pub type MemoryStoreHashMapPages

/// Phantom type tag for `MemoryStoreQueue`.
pub type MemoryStoreQueue

/// Phantom type tag for `MemoryStoreService`.
pub type MemoryStoreService

/// Phantom type tag for `MemoryStoreSortedMap`.
pub type MemoryStoreSortedMap

/// Phantom type tag for `MeshContentProvider`.
pub type MeshContentProvider

/// Phantom type tag for `MeshImportData`.
pub type MeshImportData

/// Phantom type tag for `MeshPart`.
pub type MeshPart

/// Phantom type tag for `MessageBusService`.
pub type MessageBusService

/// Phantom type tag for `MessagingService`.
pub type MessagingService

/// Phantom type tag for `MetaBreakpointManager`.
pub type MetaBreakpointManager

/// Phantom type tag for `MicroProfilerService`.
pub type MicroProfilerService

/// Phantom type tag for `Model` and its subclasses.
pub type Model(sub)

/// Phantom type tag for `ModelInfoService`.
pub type ModelInfoService

/// Phantom type tag for `ModerationService`.
pub type ModerationService

/// Phantom type tag for `ModuleScript`.
pub type ModuleScript

/// Phantom type tag for `MomentsService`.
pub type MomentsService

/// Phantom type tag for `Motor` and its subclasses.
pub type Motor(sub)

/// Phantom type tag for `Motor6D`.
pub type Motor6D

/// Phantom type tag for `Mouse`.
pub type Mouse

/// Phantom type tag for `MouseService`.
pub type MouseService

/// Phantom type tag for `NavigationGenerator`.
pub type NavigationGenerator

/// Phantom type tag for `NavigationLink`.
pub type NavigationLink

/// Phantom type tag for `NavigationModifier`.
pub type NavigationModifier

/// Phantom type tag for `NavigationService`.
pub type NavigationService

/// Phantom type tag for `NegateOperation`.
pub type NegateOperation

/// Phantom type tag for `NetworkClient`.
pub type NetworkClient

/// Phantom type tag for `NetworkMarker`.
pub type NetworkMarker

/// Phantom type tag for `NetworkReplicator`.
pub type NetworkReplicator

/// Phantom type tag for `NetworkServer`.
pub type NetworkServer

/// Phantom type tag for `NetworkSettings`.
pub type NetworkSettings

/// Phantom type tag for `NoCollisionConstraint`.
pub type NoCollisionConstraint

/// Phantom type tag for `Noise`.
pub type Noise

/// Phantom type tag for `NonReplicatedCSGDictionaryService`.
pub type NonReplicatedCSGDictionaryService

/// Phantom type tag for `NotificationService`.
pub type NotificationService

/// Phantom type tag for `NumberPose`.
pub type NumberPose

/// Phantom type tag for `NumberValue`.
pub type NumberValue

/// Phantom type tag for `ObjectValue`.
pub type ObjectValue

/// Phantom type tag for `OmniRecommendationsService`.
pub type OmniRecommendationsService

/// Phantom type tag for `OperationGraph`.
pub type OperationGraph

/// Phantom type tag for `OrderedDataStore`.
pub type OrderedDataStore

/// Phantom type tag for `OutfitPages`.
pub type OutfitPages

/// Phantom type tag for `PVAdornment` and its subclasses.
pub type PVAdornment(sub)

/// Phantom type tag for `PVInstance` and its subclasses.
pub type PVInstance(sub)

/// Phantom type tag for `PackageLink`.
pub type PackageLink

/// Phantom type tag for `PackageService`.
pub type PackageService

/// Phantom type tag for `PackageUIService`.
pub type PackageUIService

/// Phantom type tag for `Packages`.
pub type Packages

/// Phantom type tag for `Pages` and its subclasses.
pub type Pages(sub)

/// Phantom type tag for `Pants`.
pub type Pants

/// Phantom type tag for `ParabolaAdornment`.
pub type ParabolaAdornment

/// Phantom type tag for `Part` and its subclasses.
pub type Part(sub)

/// Phantom type tag for `PartAdornment` and its subclasses.
pub type PartAdornment(sub)

/// Phantom type tag for `PartOperation` and its subclasses.
pub type PartOperation(sub)

/// Phantom type tag for `PartOperationAsset`.
pub type PartOperationAsset

/// Phantom type tag for `ParticleEmitter`.
pub type ParticleEmitter

/// Phantom type tag for `ParticleEmitter2D`.
pub type ParticleEmitter2D

/// Phantom type tag for `PartyEmulatorService`.
pub type PartyEmulatorService

/// Phantom type tag for `PatchBundlerFileWatch`.
pub type PatchBundlerFileWatch

/// Phantom type tag for `PatchMapping`.
pub type PatchMapping

/// Phantom type tag for `Path`.
pub type Path

/// Phantom type tag for `Path2D`.
pub type Path2D

/// Phantom type tag for `Path3D`.
pub type Path3D

/// Phantom type tag for `PathfindingLink`.
pub type PathfindingLink

/// Phantom type tag for `PathfindingModifier`.
pub type PathfindingModifier

/// Phantom type tag for `PathfindingService`.
pub type PathfindingService

/// Phantom type tag for `PerformanceControlService`.
pub type PerformanceControlService

/// Phantom type tag for `PermissionsService`.
pub type PermissionsService

/// Phantom type tag for `PhysicsActivitySensor`.
pub type PhysicsActivitySensor

/// Phantom type tag for `PhysicsService`.
pub type PhysicsService

/// Phantom type tag for `PhysicsSettings`.
pub type PhysicsSettings

/// Phantom type tag for `PinShortcutService`.
pub type PinShortcutService

/// Phantom type tag for `PitchShiftSoundEffect`.
pub type PitchShiftSoundEffect

/// Phantom type tag for `PlaceAssetIdsService`.
pub type PlaceAssetIdsService

/// Phantom type tag for `PlaceSettings`.
pub type PlaceSettings

/// Phantom type tag for `PlaceStatsService`.
pub type PlaceStatsService

/// Phantom type tag for `PlacesService`.
pub type PlacesService

/// Phantom type tag for `PlaneConstraint`.
pub type PlaneConstraint

/// Phantom type tag for `PlatformCloudStorageService`.
pub type PlatformCloudStorageService

/// Phantom type tag for `PlatformFriendsService`.
pub type PlatformFriendsService

/// Phantom type tag for `PlatformLibraries`.
pub type PlatformLibraries

/// Phantom type tag for `Player`.
pub type Player

/// Phantom type tag for `PlayerDataService`.
pub type PlayerDataService

/// Phantom type tag for `PlayerEmulatorService`.
pub type PlayerEmulatorService

/// Phantom type tag for `PlayerGui`.
pub type PlayerGui

/// Phantom type tag for `PlayerHydrationService`.
pub type PlayerHydrationService

/// Phantom type tag for `PlayerListConfiguration`.
pub type PlayerListConfiguration

/// Phantom type tag for `PlayerScripts`.
pub type PlayerScripts

/// Phantom type tag for `PlayerViewService`.
pub type PlayerViewService

/// Phantom type tag for `Players`.
pub type Players

/// Phantom type tag for `Plugin`.
pub type Plugin

/// Phantom type tag for `PluginAction`.
pub type PluginAction

/// Phantom type tag for `PluginCapabilities`.
pub type PluginCapabilities

/// Phantom type tag for `PluginConnectionService`.
pub type PluginConnectionService

/// Phantom type tag for `PluginDebugService`.
pub type PluginDebugService

/// Phantom type tag for `PluginDragEvent`.
pub type PluginDragEvent

/// Phantom type tag for `PluginGui` and its subclasses.
pub type PluginGui(sub)

/// Phantom type tag for `PluginGuiService`.
pub type PluginGuiService

/// Phantom type tag for `PluginManagementService`.
pub type PluginManagementService

/// Phantom type tag for `PluginMenu`.
pub type PluginMenu

/// Phantom type tag for `PluginPolicyService`.
pub type PluginPolicyService

/// Phantom type tag for `PluginToolbarButton`.
pub type PluginToolbarButton

/// Phantom type tag for `PointLight`.
pub type PointLight

/// Phantom type tag for `PolicyService`.
pub type PolicyService

/// Phantom type tag for `PopLatencyService`.
pub type PopLatencyService

/// Phantom type tag for `Pose`.
pub type Pose

/// Phantom type tag for `PoseBase` and its subclasses.
pub type PoseBase(sub)

/// Phantom type tag for `PostEffect` and its subclasses.
pub type PostEffect(sub)

/// Phantom type tag for `Preloaded`.
pub type Preloaded

/// Phantom type tag for `PrismaticConstraint`.
pub type PrismaticConstraint

/// Phantom type tag for `ProceduralBehaviorSchedulerService`.
pub type ProceduralBehaviorSchedulerService

/// Phantom type tag for `ProceduralModel`.
pub type ProceduralModel

/// Phantom type tag for `ProcessInstancePhysicsService`.
pub type ProcessInstancePhysicsService

/// Phantom type tag for `ProjectService`.
pub type ProjectService

/// Phantom type tag for `ProximityPrompt`.
pub type ProximityPrompt

/// Phantom type tag for `ProximityPromptService`.
pub type ProximityPromptService

/// Phantom type tag for `PublishService`.
pub type PublishService

/// Phantom type tag for `PyramidHandleAdornment`.
pub type PyramidHandleAdornment

/// Phantom type tag for `QueueMessage`.
pub type QueueMessage

/// Phantom type tag for `QueueService`.
pub type QueueService

/// Phantom type tag for `RTAnimationTracker`.
pub type RTAnimationTracker

/// Phantom type tag for `RayValue`.
pub type RayValue

/// Phantom type tag for `RbxAnalyticsService`.
pub type RbxAnalyticsService

/// Phantom type tag for `RealtimeMedia`.
pub type RealtimeMedia

/// Phantom type tag for `RecommendationPages`.
pub type RecommendationPages

/// Phantom type tag for `RecommendationService`.
pub type RecommendationService

/// Phantom type tag for `ReflectionMetadata`.
pub type ReflectionMetadata

/// Phantom type tag for `ReflectionMetadataCallbacks`.
pub type ReflectionMetadataCallbacks

/// Phantom type tag for `ReflectionMetadataClass`.
pub type ReflectionMetadataClass

/// Phantom type tag for `ReflectionMetadataClasses`.
pub type ReflectionMetadataClasses

/// Phantom type tag for `ReflectionMetadataEnum`.
pub type ReflectionMetadataEnum

/// Phantom type tag for `ReflectionMetadataEnumItem`.
pub type ReflectionMetadataEnumItem

/// Phantom type tag for `ReflectionMetadataEnums`.
pub type ReflectionMetadataEnums

/// Phantom type tag for `ReflectionMetadataEvents`.
pub type ReflectionMetadataEvents

/// Phantom type tag for `ReflectionMetadataFunctions`.
pub type ReflectionMetadataFunctions

/// Phantom type tag for `ReflectionMetadataItem` and its subclasses.
pub type ReflectionMetadataItem(sub)

/// Phantom type tag for `ReflectionMetadataMember`.
pub type ReflectionMetadataMember

/// Phantom type tag for `ReflectionMetadataProperties`.
pub type ReflectionMetadataProperties

/// Phantom type tag for `ReflectionMetadataYieldFunctions`.
pub type ReflectionMetadataYieldFunctions

/// Phantom type tag for `ReflectionService`.
pub type ReflectionService

/// Phantom type tag for `RelativeGui`.
pub type RelativeGui

/// Phantom type tag for `RemoteCommandService`.
pub type RemoteCommandService

/// Phantom type tag for `RemoteCursorService`.
pub type RemoteCursorService

/// Phantom type tag for `RemoteDebuggerServer`.
pub type RemoteDebuggerServer

/// Phantom type tag for `RemoteEvent`.
pub type RemoteEvent

/// Phantom type tag for `RemoteFunction`.
pub type RemoteFunction

/// Phantom type tag for `RenderSettings`.
pub type RenderSettings

/// Phantom type tag for `RenderingTest`.
pub type RenderingTest

/// Phantom type tag for `ReplicatedFirst`.
pub type ReplicatedFirst

/// Phantom type tag for `ReplicatedStorage`.
pub type ReplicatedStorage

/// Phantom type tag for `RequestOrchestratorService`.
pub type RequestOrchestratorService

/// Phantom type tag for `ReverbSoundEffect`.
pub type ReverbSoundEffect

/// Phantom type tag for `RibbonNotificationService`.
pub type RibbonNotificationService

/// Phantom type tag for `RigidConstraint`.
pub type RigidConstraint

/// Phantom type tag for `RobloxPluginGuiService`.
pub type RobloxPluginGuiService

/// Phantom type tag for `RobloxReplicatedStorage`.
pub type RobloxReplicatedStorage

/// Phantom type tag for `RobloxServerStorage`.
pub type RobloxServerStorage

/// Phantom type tag for `RodConstraint`.
pub type RodConstraint

/// Phantom type tag for `RolloutValidationService`.
pub type RolloutValidationService

/// Phantom type tag for `RomarkRbxAnalyticsService`.
pub type RomarkRbxAnalyticsService

/// Phantom type tag for `RomarkService`.
pub type RomarkService

/// Phantom type tag for `RootImportData`.
pub type RootImportData

/// Phantom type tag for `RopeConstraint`.
pub type RopeConstraint

/// Phantom type tag for `RotationCurve`.
pub type RotationCurve

/// Phantom type tag for `RtMessagingService`.
pub type RtMessagingService

/// Phantom type tag for `RunService`.
pub type RunService

/// Phantom type tag for `RuntimeContentService`.
pub type RuntimeContentService

/// Phantom type tag for `RuntimeScriptService`.
pub type RuntimeScriptService

/// Phantom type tag for `SafetyService`.
pub type SafetyService

/// Phantom type tag for `SceneAnalysisService`.
pub type SceneAnalysisService

/// Phantom type tag for `ScreenGui`.
pub type ScreenGui

/// Phantom type tag for `ScreenshotHud`.
pub type ScreenshotHud

/// Phantom type tag for `Script` and its subclasses.
pub type Script(sub)

/// Phantom type tag for `ScriptChangeService`.
pub type ScriptChangeService

/// Phantom type tag for `ScriptCloneWatcher`.
pub type ScriptCloneWatcher

/// Phantom type tag for `ScriptCloneWatcherHelper`.
pub type ScriptCloneWatcherHelper

/// Phantom type tag for `ScriptCommitService`.
pub type ScriptCommitService

/// Phantom type tag for `ScriptContext`.
pub type ScriptContext

/// Phantom type tag for `ScriptDebugger`.
pub type ScriptDebugger

/// Phantom type tag for `ScriptDebuggerService`.
pub type ScriptDebuggerService

/// Phantom type tag for `ScriptDiagnosticsService`.
pub type ScriptDiagnosticsService

/// Phantom type tag for `ScriptEditorService`.
pub type ScriptEditorService

/// Phantom type tag for `ScriptProfilerService`.
pub type ScriptProfilerService

/// Phantom type tag for `ScriptRegistrationService`.
pub type ScriptRegistrationService

/// Phantom type tag for `ScriptScannerService`.
pub type ScriptScannerService

/// Phantom type tag for `ScriptService`.
pub type ScriptService

/// Phantom type tag for `ScrollingFrame`.
pub type ScrollingFrame

/// Phantom type tag for `Seat`.
pub type Seat

/// Phantom type tag for `Selection`.
pub type Selection

/// Phantom type tag for `SelectionBox`.
pub type SelectionBox

/// Phantom type tag for `SelectionHighlightManager`.
pub type SelectionHighlightManager

/// Phantom type tag for `SelectionLasso`.
pub type SelectionLasso

/// Phantom type tag for `SelectionSphere`.
pub type SelectionSphere

/// Phantom type tag for `SelfViewConfiguration`.
pub type SelfViewConfiguration

/// Phantom type tag for `SensorBase` and its subclasses.
pub type SensorBase(sub)

/// Phantom type tag for `SerializationService`.
pub type SerializationService

/// Phantom type tag for `ServerScriptService`.
pub type ServerScriptService

/// Phantom type tag for `ServerStorage`.
pub type ServerStorage

/// Phantom type tag for `ServiceProvider` and its subclasses.
pub type ServiceProvider(sub)

/// Phantom type tag for `ServiceVisibilityService`.
pub type ServiceVisibilityService

/// Phantom type tag for `SessionCheckService`.
pub type SessionCheckService

/// Phantom type tag for `SessionService`.
pub type SessionService

/// Phantom type tag for `SessionStorage`.
pub type SessionStorage

/// Phantom type tag for `SharedTableRegistry`.
pub type SharedTableRegistry

/// Phantom type tag for `Shirt`.
pub type Shirt

/// Phantom type tag for `ShirtGraphic`.
pub type ShirtGraphic

/// Phantom type tag for `SkateboardController`.
pub type SkateboardController

/// Phantom type tag for `Sky`.
pub type Sky

/// Phantom type tag for `SlidingBallConstraint` and its subclasses.
pub type SlidingBallConstraint(sub)

/// Phantom type tag for `SlimAnimationReplicationService`.
pub type SlimAnimationReplicationService

/// Phantom type tag for `SlimContentProvider`.
pub type SlimContentProvider

/// Phantom type tag for `SlimDebugSettings`.
pub type SlimDebugSettings

/// Phantom type tag for `SlimReplicationService`.
pub type SlimReplicationService

/// Phantom type tag for `SlimService`.
pub type SlimService

/// Phantom type tag for `Smoke`.
pub type Smoke

/// Phantom type tag for `SmoothVoxelsUpgraderService`.
pub type SmoothVoxelsUpgraderService

/// Phantom type tag for `SocialService`.
pub type SocialService

/// Phantom type tag for `SolidModelContentProvider`.
pub type SolidModelContentProvider

/// Phantom type tag for `Sound`.
pub type Sound

/// Phantom type tag for `SoundEffect` and its subclasses.
pub type SoundEffect(sub)

/// Phantom type tag for `SoundGroup`.
pub type SoundGroup

/// Phantom type tag for `SoundService`.
pub type SoundService

/// Phantom type tag for `SoundShimService`.
pub type SoundShimService

/// Phantom type tag for `Sparkles`.
pub type Sparkles

/// Phantom type tag for `SpawnLocation`.
pub type SpawnLocation

/// Phantom type tag for `SpawnerService`.
pub type SpawnerService

/// Phantom type tag for `SpecialMesh`.
pub type SpecialMesh

/// Phantom type tag for `SphereHandleAdornment`.
pub type SphereHandleAdornment

/// Phantom type tag for `SpotLight`.
pub type SpotLight

/// Phantom type tag for `SpringConstraint`.
pub type SpringConstraint

/// Phantom type tag for `StandalonePluginScripts`.
pub type StandalonePluginScripts

/// Phantom type tag for `StandardPages`.
pub type StandardPages

/// Phantom type tag for `StandardQueue`.
pub type StandardQueue

/// Phantom type tag for `StartPageService`.
pub type StartPageService

/// Phantom type tag for `StarterGear`.
pub type StarterGear

/// Phantom type tag for `StarterGui`.
pub type StarterGui

/// Phantom type tag for `StarterPack`.
pub type StarterPack

/// Phantom type tag for `StarterPlayer`.
pub type StarterPlayer

/// Phantom type tag for `StartupMessageService`.
pub type StartupMessageService

/// Phantom type tag for `StateMachineDefinition`.
pub type StateMachineDefinition

/// Phantom type tag for `StateMachineTransitionDefinition`.
pub type StateMachineTransitionDefinition

/// Phantom type tag for `Stats`.
pub type Stats

/// Phantom type tag for `StopWatchReporter`.
pub type StopWatchReporter

/// Phantom type tag for `StringValue`.
pub type StringValue

/// Phantom type tag for `Studio`.
pub type Studio

/// Phantom type tag for `StudioAssetService`.
pub type StudioAssetService

/// Phantom type tag for `StudioAttachment`.
pub type StudioAttachment

/// Phantom type tag for `StudioCallout`.
pub type StudioCallout

/// Phantom type tag for `StudioCameraService`.
pub type StudioCameraService

/// Phantom type tag for `StudioCaptureService`.
pub type StudioCaptureService

/// Phantom type tag for `StudioData`.
pub type StudioData

/// Phantom type tag for `StudioDeviceEmulatorService`.
pub type StudioDeviceEmulatorService

/// Phantom type tag for `StudioDeviceSimulatorService`.
pub type StudioDeviceSimulatorService

/// Phantom type tag for `StudioPublishService`.
pub type StudioPublishService

/// Phantom type tag for `StudioScriptDebugEventListener`.
pub type StudioScriptDebugEventListener

/// Phantom type tag for `StudioSdkService`.
pub type StudioSdkService

/// Phantom type tag for `StudioService`.
pub type StudioService

/// Phantom type tag for `StudioTestService`.
pub type StudioTestService

/// Phantom type tag for `StudioUserService`.
pub type StudioUserService

/// Phantom type tag for `StudioWidgetsService`.
pub type StudioWidgetsService

/// Phantom type tag for `StyleBase` and its subclasses.
pub type StyleBase(sub)

/// Phantom type tag for `StyleDerive`.
pub type StyleDerive

/// Phantom type tag for `StyleLink`.
pub type StyleLink

/// Phantom type tag for `StyleQuery`.
pub type StyleQuery

/// Phantom type tag for `StyleRule`.
pub type StyleRule

/// Phantom type tag for `StyleSheet`.
pub type StyleSheet

/// Phantom type tag for `StylingService`.
pub type StylingService

/// Phantom type tag for `SunRaysEffect`.
pub type SunRaysEffect

/// Phantom type tag for `SurfaceAppearance`.
pub type SurfaceAppearance

/// Phantom type tag for `SurfaceGui`.
pub type SurfaceGui

/// Phantom type tag for `SurfaceGuiBase` and its subclasses.
pub type SurfaceGuiBase(sub)

/// Phantom type tag for `SurfaceLight`.
pub type SurfaceLight

/// Phantom type tag for `SurfaceSelection`.
pub type SurfaceSelection

/// Phantom type tag for `SwimController`.
pub type SwimController

/// Phantom type tag for `SyncScriptBuilder`.
pub type SyncScriptBuilder

/// Phantom type tag for `SystemThemeService`.
pub type SystemThemeService

/// Phantom type tag for `TaskScheduler`.
pub type TaskScheduler

/// Phantom type tag for `Team`.
pub type Team

/// Phantom type tag for `TeamCreateData`.
pub type TeamCreateData

/// Phantom type tag for `TeamCreatePublishService`.
pub type TeamCreatePublishService

/// Phantom type tag for `TeamCreateService`.
pub type TeamCreateService

/// Phantom type tag for `Teams`.
pub type Teams

/// Phantom type tag for `TelemetryService`.
pub type TelemetryService

/// Phantom type tag for `TeleportAsyncResult`.
pub type TeleportAsyncResult

/// Phantom type tag for `TeleportOptions`.
pub type TeleportOptions

/// Phantom type tag for `TeleportService`.
pub type TeleportService

/// Phantom type tag for `TemporaryCageMeshProvider`.
pub type TemporaryCageMeshProvider

/// Phantom type tag for `TemporaryScriptService`.
pub type TemporaryScriptService

/// Phantom type tag for `Terrain`.
pub type Terrain

/// Phantom type tag for `TerrainDetail`.
pub type TerrainDetail

/// Phantom type tag for `TerrainRegion`.
pub type TerrainRegion

/// Phantom type tag for `TestCoordinatorService`.
pub type TestCoordinatorService

/// Phantom type tag for `TestService`.
pub type TestService

/// Phantom type tag for `TextBox`.
pub type TextBox

/// Phantom type tag for `TextBoxService`.
pub type TextBoxService

/// Phantom type tag for `TextButton`.
pub type TextButton

/// Phantom type tag for `TextChannel`.
pub type TextChannel

/// Phantom type tag for `TextChannelWindow`.
pub type TextChannelWindow

/// Phantom type tag for `TextChatCommand`.
pub type TextChatCommand

/// Phantom type tag for `TextChatMessage`.
pub type TextChatMessage

/// Phantom type tag for `TextChatMessageProperties` and its subclasses.
pub type TextChatMessageProperties(sub)

/// Phantom type tag for `TextChatService`.
pub type TextChatService

/// Phantom type tag for `TextDocument`.
pub type TextDocument

/// Phantom type tag for `TextFilterResult`.
pub type TextFilterResult

/// Phantom type tag for `TextFilterTranslatedResult`.
pub type TextFilterTranslatedResult

/// Phantom type tag for `TextGenerator`.
pub type TextGenerator

/// Phantom type tag for `TextLabel`.
pub type TextLabel

/// Phantom type tag for `TextService`.
pub type TextService

/// Phantom type tag for `TextSource`.
pub type TextSource

/// Phantom type tag for `Texture`.
pub type Texture

/// Phantom type tag for `TextureGenerationService`.
pub type TextureGenerationService

/// Phantom type tag for `ThirdPartyUserService`.
pub type ThirdPartyUserService

/// Phantom type tag for `TimerService`.
pub type TimerService

/// Phantom type tag for `ToastNotificationService`.
pub type ToastNotificationService

/// Phantom type tag for `Tool`.
pub type Tool

/// Phantom type tag for `Torque`.
pub type Torque

/// Phantom type tag for `TorsionSpringConstraint`.
pub type TorsionSpringConstraint

/// Phantom type tag for `TouchInputService`.
pub type TouchInputService

/// Phantom type tag for `TraceRouteService`.
pub type TraceRouteService

/// Phantom type tag for `TracerService`.
pub type TracerService

/// Phantom type tag for `TrackerLodController`.
pub type TrackerLodController

/// Phantom type tag for `TrackerStreamAnimation`.
pub type TrackerStreamAnimation

/// Phantom type tag for `Trail`.
pub type Trail

/// Phantom type tag for `Translator`.
pub type Translator

/// Phantom type tag for `TremoloSoundEffect`.
pub type TremoloSoundEffect

/// Phantom type tag for `TriangleMeshPart` and its subclasses.
pub type TriangleMeshPart(sub)

/// Phantom type tag for `TrussPart`.
pub type TrussPart

/// Phantom type tag for `TutorialService`.
pub type TutorialService

/// Phantom type tag for `Tween`.
pub type Tween

/// Phantom type tag for `TweenBase` and its subclasses.
pub type TweenBase(sub)

/// Phantom type tag for `TweenService`.
pub type TweenService

/// Phantom type tag for `UGCAvatarService`.
pub type UGCAvatarService

/// Phantom type tag for `UGCValidationService`.
pub type UGCValidationService

/// Phantom type tag for `UIAspectRatioConstraint`.
pub type UIAspectRatioConstraint

/// Phantom type tag for `UIBlur`.
pub type UIBlur

/// Phantom type tag for `UICorner`.
pub type UICorner

/// Phantom type tag for `UIDragDetector`.
pub type UIDragDetector

/// Phantom type tag for `UIDragDetectorService`.
pub type UIDragDetectorService

/// Phantom type tag for `UIFlexItem`.
pub type UIFlexItem

/// Phantom type tag for `UIGradient`.
pub type UIGradient

/// Phantom type tag for `UIGridLayout`.
pub type UIGridLayout

/// Phantom type tag for `UIGridStyleLayout` and its subclasses.
pub type UIGridStyleLayout(sub)

/// Phantom type tag for `UIListLayout`.
pub type UIListLayout

/// Phantom type tag for `UIPadding`.
pub type UIPadding

/// Phantom type tag for `UIPageLayout`.
pub type UIPageLayout

/// Phantom type tag for `UIScale`.
pub type UIScale

/// Phantom type tag for `UIShadow`.
pub type UIShadow

/// Phantom type tag for `UISizeConstraint`.
pub type UISizeConstraint

/// Phantom type tag for `UIStroke`.
pub type UIStroke

/// Phantom type tag for `UITableLayout`.
pub type UITableLayout

/// Phantom type tag for `UITextSizeConstraint`.
pub type UITextSizeConstraint

/// Phantom type tag for `UnionOperation`.
pub type UnionOperation

/// Phantom type tag for `UniqueIdLookupService`.
pub type UniqueIdLookupService

/// Phantom type tag for `UniversalConstraint`.
pub type UniversalConstraint

/// Phantom type tag for `UnreliableRemoteEvent`.
pub type UnreliableRemoteEvent

/// Phantom type tag for `UnvalidatedAssetService`.
pub type UnvalidatedAssetService

/// Phantom type tag for `UserGameSettings`.
pub type UserGameSettings

/// Phantom type tag for `UserInputService`.
pub type UserInputService

/// Phantom type tag for `UserService`.
pub type UserService

/// Phantom type tag for `UserSettings`.
pub type UserSettings

/// Phantom type tag for `UserStorageService`.
pub type UserStorageService

/// Phantom type tag for `VRService`.
pub type VRService

/// Phantom type tag for `VRStatusService`.
pub type VRStatusService

/// Phantom type tag for `ValueCurve`.
pub type ValueCurve

/// Phantom type tag for `Vector3Curve`.
pub type Vector3Curve

/// Phantom type tag for `Vector3Value`.
pub type Vector3Value

/// Phantom type tag for `VectorForce`.
pub type VectorForce

/// Phantom type tag for `VehicleController`.
pub type VehicleController

/// Phantom type tag for `VehicleSeat`.
pub type VehicleSeat

/// Phantom type tag for `VelocityMotor`.
pub type VelocityMotor

/// Phantom type tag for `VersionControlService`.
pub type VersionControlService

/// Phantom type tag for `VideoCaptureService`.
pub type VideoCaptureService

/// Phantom type tag for `VideoDeviceInput`.
pub type VideoDeviceInput

/// Phantom type tag for `VideoDisplay`.
pub type VideoDisplay

/// Phantom type tag for `VideoFrame`.
pub type VideoFrame

/// Phantom type tag for `VideoPlayer`.
pub type VideoPlayer

/// Phantom type tag for `VideoScreenCaptureService`.
pub type VideoScreenCaptureService

/// Phantom type tag for `VideoService`.
pub type VideoService

/// Phantom type tag for `ViewportCamera`.
pub type ViewportCamera

/// Phantom type tag for `ViewportFrame`.
pub type ViewportFrame

/// Phantom type tag for `VirtualFileSystem`.
pub type VirtualFileSystem

/// Phantom type tag for `VirtualInputManager`.
pub type VirtualInputManager

/// Phantom type tag for `VirtualUser`.
pub type VirtualUser

/// Phantom type tag for `VisibilityCheckDispatcher`.
pub type VisibilityCheckDispatcher

/// Phantom type tag for `Visit`.
pub type Visit

/// Phantom type tag for `VisualizationMode`.
pub type VisualizationMode

/// Phantom type tag for `VisualizationModeCategory`.
pub type VisualizationModeCategory

/// Phantom type tag for `VisualizationModeService`.
pub type VisualizationModeService

/// Phantom type tag for `VoiceChatInternal`.
pub type VoiceChatInternal

/// Phantom type tag for `VoiceChatService`.
pub type VoiceChatService

/// Phantom type tag for `WebSocketClient`.
pub type WebSocketClient

/// Phantom type tag for `WebSocketService`.
pub type WebSocketService

/// Phantom type tag for `WebViewService`.
pub type WebViewService

/// Phantom type tag for `WedgePart`.
pub type WedgePart

/// Phantom type tag for `Weld`.
pub type Weld

/// Phantom type tag for `WeldConstraint`.
pub type WeldConstraint

/// Phantom type tag for `WindowProtocolService`.
pub type WindowProtocolService

/// Phantom type tag for `Wire`.
pub type Wire

/// Phantom type tag for `WireframeHandleAdornment`.
pub type WireframeHandleAdornment

/// Phantom type tag for `Workspace`.
pub type Workspace

/// Phantom type tag for `WorkspaceAnnotation`.
pub type WorkspaceAnnotation

/// Phantom type tag for `WorldModel`.
pub type WorldModel

/// Phantom type tag for `WorldRoot` and its subclasses.
pub type WorldRoot(sub)

/// Phantom type tag for `WrapContentProvider`.
pub type WrapContentProvider

/// Phantom type tag for `WrapDeformer`.
pub type WrapDeformer

/// Phantom type tag for `WrapLayer`.
pub type WrapLayer

/// Phantom type tag for `WrapTarget`.
pub type WrapTarget

/// Phantom type tag for `WrapTextureTransfer`.
pub type WrapTextureTransfer
