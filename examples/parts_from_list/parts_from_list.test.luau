local example = require(game:GetService("ServerStorage").GleamPartsFromList.parts_from_list)

local expected = {
    "GleamFloor",
    "GleamWestWall",
    "GleamEastWall",
    "GleamNorthWall",
    "GleamSouthWall",
    "GleamDoor",
    "GleamWindow",
    "GleamPillarA",
    "GleamPillarB",
    "GleamLanding",
    "GleamCeiling",
    "GleamRoof",
}
local parts = Instance.new("Folder")
local names = {}
example.create_sample_parts(function(part)
    assert(part:IsA("Part"), "expected a Roblox Part")
    part.Parent = parts
    table.insert(names, part.Name)
    return nil
end)
local part_count = #parts:GetChildren()
parts:Destroy()

assert(part_count == #expected, ("expected %d Parts, got %d"):format(#expected, part_count))
assert(#names == #expected, ("expected %d callbacks, got %d"):format(#expected, #names))
for index, name in ipairs(expected) do
    assert(names[index] == name, ("Part %d should be named %s, got %s"):format(index, name, tostring(names[index])))
end

return {
    count = part_count,
    names = names,
}
