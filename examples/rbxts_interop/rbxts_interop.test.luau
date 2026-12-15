--!strict

type InteropProofResult = {
	banner: string,
	statusSummary: string,
	bonusValue: number,
	validatedName: string,
	scoresSum: number,
	pairScore: number,
	packetId: number,
	packetLevel: number,
	partPosition: Vector3,
	colorHex: string,
	udim2OffsetX: number,
	vec2X: number,
	udimOffset: number,
}

type ConsumerModule = {
	runInteropProof: (part: Part) -> InteropProofResult,
}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

if ReplicatedStorage:FindFirstChild("rbxts_include") == nil then
	local staged_include = ServerStorage:WaitForChild("rbxts_include")
	staged_include.Parent = ReplicatedStorage
end

local consumer_module = ServerStorage
	:WaitForChild("GleamRbxtsInterop")
	:WaitForChild("consumer") :: ModuleScript
local consumer = require(consumer_module) :: ConsumerModule

local part = Instance.new("Part")
part.Name = "GleamRbxtsInteropProofPart"
part.Anchored = true
part.Position = Vector3.new(0, 0, 0)
part.Color = Color3.fromRGB(0, 0, 0)
part.Parent = workspace

local result = consumer.runInteropProof(part)
local mutated_position = part.Position
local mutated_cframe = part.CFrame
local mutated_color = part.Color
local mutated_color_hex = mutated_color:ToHex()

part:Destroy()

local expected_position = Vector3.new(10, 5, 0)
local expected_look = Vector3.new(-1, 0, 0)
local expected_color = Color3.fromRGB(100, 150, 150)

assert(result.banner == "Gleam+TS", "expected banner Gleam+TS, got " .. tostring(result.banner))
assert(
	result.statusSummary == "ready:42",
	"expected statusSummary ready:42, got " .. tostring(result.statusSummary)
)
assert(result.bonusValue == 300, "expected bonusValue 300, got " .. tostring(result.bonusValue))
assert(
	result.validatedName == "Builder",
	"expected validatedName Builder, got " .. tostring(result.validatedName)
)
assert(result.scoresSum == 60, "expected scoresSum 60, got " .. tostring(result.scoresSum))
assert(result.pairScore == 99, "expected pairScore 99, got " .. tostring(result.pairScore))
assert(result.packetId == 513, "expected packetId 513, got " .. tostring(result.packetId))
assert(result.packetLevel == 7, "expected packetLevel 7, got " .. tostring(result.packetLevel))
assert(
	(result.partPosition - expected_position).Magnitude < 0.001,
	"expected returned partPosition near (10, 5, 0), got " .. tostring(result.partPosition)
)
assert(result.colorHex == "649696", "expected colorHex 649696, got " .. tostring(result.colorHex))
assert(
	result.udim2OffsetX == 144,
	"expected udim2OffsetX 144, got " .. tostring(result.udim2OffsetX)
)
assert(result.vec2X == 2, "expected vec2X 2, got " .. tostring(result.vec2X))
assert(result.udimOffset == 20, "expected udimOffset 20, got " .. tostring(result.udimOffset))

assert(
	(mutated_position - expected_position).Magnitude < 0.001,
	"expected part.Position mutated to (10, 5, 0), got " .. tostring(mutated_position)
)
assert(
	(mutated_cframe.LookVector - expected_look).Magnitude < 0.001,
	"expected part.CFrame.LookVector near (-1, 0, 0), got " .. tostring(mutated_cframe.LookVector)
)
assert(
	math.abs(mutated_color.R - expected_color.R) < 0.005
		and math.abs(mutated_color.G - expected_color.G) < 0.005
		and math.abs(mutated_color.B - expected_color.B) < 0.005,
	"expected part.Color mutated to RGB(100, 150, 150), got " .. tostring(mutated_color)
)
assert(
	mutated_color_hex == "649696",
	"expected mutated part color hex 649696, got " .. mutated_color_hex
)

return {
	banner = result.banner,
	statusSummary = result.statusSummary,
	bonusValue = result.bonusValue,
	validatedName = result.validatedName,
	scoresSum = result.scoresSum,
	pairScore = result.pairScore,
	packetId = result.packetId,
	packetLevel = result.packetLevel,
	partPosition = {
		x = mutated_position.X,
		y = mutated_position.Y,
		z = mutated_position.Z,
	},
	colorHex = mutated_color_hex,
	udim2OffsetX = result.udim2OffsetX,
	vec2X = result.vec2X,
	udimOffset = result.udimOffset,
}
