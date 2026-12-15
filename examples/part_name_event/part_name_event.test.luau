local example = require(game:GetService("ServerStorage").GleamPartExample.part_name_event)

local part = example.create_part()
local received = Instance.new("BindableEvent")
local report
local listener = example.watch_and_rename(part, "GleamPart", function(message)
    report = message
    received:Fire()
    return nil
end)
if report == nil then
    received.Event:Wait()
end

example.stop_watching(listener)
local part_class = part.ClassName
local part_name = part.Name
local disconnected = not listener.Connected
part:Destroy()
received:Destroy()

assert(part_class == "Part", "expected a Roblox Part")
assert(part_name == "GleamPart", "expected Gleam to rename the Part")
assert(report == "Part renamed to GleamPart", "expected the Gleam name-change listener to run")
assert(disconnected, "expected Gleam to disconnect the name-change listener")
return {
    part_class = part_class,
    part_name = part_name,
    report = report,
    disconnected = disconnected,
}
