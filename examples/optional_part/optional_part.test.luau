local example = require(game:GetService("ServerStorage").GleamOptionalPart.optional_part)

local parent = Instance.new("Part")
local existing = Instance.new("Part")
existing.Name = "Panel"
existing.Parent = parent
local folder = Instance.new("Folder")
folder.Name = "Assets"
folder.Parent = parent

local found = example.rename_child(parent, "Panel", "GleamPanel")
local missing = example.rename_child(parent, "Missing", "Unused")
local wrong_class = example.rename_child(parent, "Assets", "Unused")
local renamed = existing.Name
local folder_name = folder.Name
parent:Destroy()

assert(found == "Renamed GleamPanel" and renamed == "GleamPanel", "expected the Part to be renamed")
assert(missing == "No Part named Missing", "expected a missing child to reach the None branch")
assert(wrong_class == "No Part named Assets" and folder_name == "Assets", "expected the Folder to reach the None branch")

return {
    found = found,
    missing = missing,
    wrong_class = wrong_class,
}
