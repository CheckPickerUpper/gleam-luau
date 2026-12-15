--!strict

type FoundationsProofModule = {
	run_phantom_inheritance_proof: (container: Folder) -> { string },
	run_narrowing_proof: (container: Folder) -> { string },
	run_store_and_events_proof: (container: Folder) -> { any },
	run_yielding_proof: (container: Folder, on_complete: (string) -> nil) -> nil,
}

local proof_module = game:GetService("ServerStorage")
	:WaitForChild("GleamFoundationsProof")
	:WaitForChild("roblox_foundations_proof") :: ModuleScript
local proof = require(proof_module) :: FoundationsProofModule

local root = Instance.new("Folder")
root.Name = "GleamFoundationsProofRoot"
root.Parent = workspace

local expected_size = Vector3.new(4, 1, 4)
local expected_color = Color3.fromRGB(255, 120, 40)

local function assert_configured_surface(surface: BasePart, label: string)
	assert(surface.Anchored == true, label .. " should be anchored")
	assert(surface.Size == expected_size, label .. " should have size (4, 1, 4)")
	assert(surface.Material == Enum.Material.Neon, label .. " should use Neon material")
	assert(surface.Color == expected_color, label .. " should have color RGB(255, 120, 40)")
end

-- 1. Phantom inheritance proof
local inheritance_folder = Instance.new("Folder")
inheritance_folder.Name = "Inheritance"
inheritance_folder.Parent = root

local inheritance_names = proof.run_phantom_inheritance_proof(inheritance_folder)
local proof_part = inheritance_folder:FindFirstChild("ProofPart")
local proof_spawn = inheritance_folder:FindFirstChild("ProofSpawn")
local proof_mesh = inheritance_folder:FindFirstChild("ProofMesh")

assert(inheritance_names[1] == "ProofPart", "expected returned part name ProofPart")
assert(inheritance_names[2] == "ProofSpawn", "expected returned spawn name ProofSpawn")
assert(inheritance_names[3] == "ProofMesh", "expected returned mesh name ProofMesh")

assert(proof_part ~= nil and proof_part:IsA("Part"), "expected ProofPart to be a Part")
assert_configured_surface(proof_part, "ProofPart")
assert(proof_part.Shape == Enum.PartType.Block, "expected ProofPart to have Block shape")

assert(
	proof_spawn ~= nil and proof_spawn:IsA("SpawnLocation"),
	"expected ProofSpawn to be a SpawnLocation"
)
assert_configured_surface(proof_spawn, "ProofSpawn")
assert(proof_spawn.Shape == Enum.PartType.Block, "expected ProofSpawn to have Block shape")

assert(proof_mesh ~= nil and proof_mesh:IsA("MeshPart"), "expected ProofMesh to be a MeshPart")
assert_configured_surface(proof_mesh, "ProofMesh")

-- 2. Runtime IsA narrowing proof
local narrowing_folder = Instance.new("Folder")
narrowing_folder.Name = "Narrowing"
narrowing_folder.Parent = root

local found_part_instance = Instance.new("Part")
found_part_instance.Name = "FoundPart"
found_part_instance.Parent = narrowing_folder

local found_spawn_instance = Instance.new("SpawnLocation")
found_spawn_instance.Name = "FoundSpawn"
found_spawn_instance.Parent = narrowing_folder

local sub_folder_instance = Instance.new("Folder")
sub_folder_instance.Name = "SubFolder"
sub_folder_instance.Parent = narrowing_folder

local narrowing_results = proof.run_narrowing_proof(narrowing_folder)
assert(
	narrowing_results[1] == "part:FoundPart",
	"expected Part narrowing to return part:FoundPart, got " .. tostring(narrowing_results[1])
)
assert(
	narrowing_results[2] == "spawn_as_part:FoundSpawn",
	"expected SpawnLocation narrowing as Part to return spawn_as_part:FoundSpawn, got "
		.. tostring(narrowing_results[2])
)
assert(
	narrowing_results[3] == "rejected_folder",
	"expected Folder narrowing as Part to return rejected_folder, got "
		.. tostring(narrowing_results[3])
)

-- 3. Store + Dict + ChildAdded + Connection disconnect proof
local store_folder = Instance.new("Folder")
store_folder.Name = "Store"
store_folder.Parent = root

local store_results = proof.run_store_and_events_proof(store_folder)
local part_count = store_results[1]
local folder_count = store_results[2]
local still_connected = store_results[3]
local store_child_count = #store_folder:GetChildren()

assert(part_count == 2, "expected 2 Parts counted before disconnect, got " .. tostring(part_count))
assert(folder_count == 1, "expected 1 Folder counted before disconnect, got " .. tostring(folder_count))
assert(still_connected == false, "expected Connection.Connected to be false after disconnect")
assert(store_child_count == 4, "expected 4 total children added to Store folder, got " .. tostring(store_child_count))

-- 4. Yield capability + task.spawn / task.delay / task.wait / WaitForChild narrowing proof
local yielding_folder = Instance.new("Folder")
yielding_folder.Name = "Yielding"
yielding_folder.Parent = root

local completed = Instance.new("BindableEvent")
local yield_result: string? = nil

proof.run_yielding_proof(yielding_folder, function(result: string)
	yield_result = result
	completed:Fire()
	return nil
end)

if yield_result == nil then
	local timed_out = false
	local timeout_thread = task.delay(5, function()
		timed_out = true
		completed:Fire()
	end)
	completed.Event:Wait()
	if not timed_out then
		task.cancel(timeout_thread)
	end
end

completed:Destroy()
root:Destroy()

assert(
	yield_result == "waited:DelayedPad",
	"expected yielding proof to return waited:DelayedPad, got " .. tostring(yield_result)
)

return {
	inheritance = {
		part_name = inheritance_names[1],
		spawn_name = inheritance_names[2],
		mesh_name = inheritance_names[3],
	},
	narrowing = {
		found_part = narrowing_results[1],
		found_spawn = narrowing_results[2],
		rejected_folder = narrowing_results[3],
	},
	store = {
		part_count = part_count,
		folder_count = folder_count,
		still_connected = still_connected,
		total_children = store_child_count,
	},
	yielding = {
		result = yield_result,
	},
}
