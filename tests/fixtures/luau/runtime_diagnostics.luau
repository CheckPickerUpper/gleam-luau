local module, reporting = ...
local path = "src/diagnostics.gleam"
local observed = {}
local function message()
    table.insert(observed, "message")
    return "from the caller"
end
local failures = {
    { module.panic_default, ":2: panic: `panic` expression evaluated." },
    { module.todo_default, ":6: todo: `todo` expression evaluated. This code has not yet been implemented." },
    { module.panic_with, ":10: panic: from the caller" },
    { module.todo_with, ":14: todo: from the caller" },
}
for _, case in failures do
    local ok, failure = pcall(case[1], message)
    assert(not ok and failure == path .. case[2], tostring(failure))
end
assert(table.concat(observed, ",") == "message,message")
local ok, failure = pcall(reporting.stopped)
assert(not ok and failure == "../reports/src/reports.gleam:2: panic: from reports", tostring(failure))
assert(reporting.classify("ésecond", false) == "second")

local empty_list = table.freeze(setmetatable({}, { __gleam_kind = "empty_list" }))

table.clear(observed)
local original = { first = { "clue" }, rest = empty_list }
assert(module.echo_value(function()
    table.insert(observed, "value")
    return original
end, message) == original)
assert(table.concat(observed, ",") == "value,message")
assert(messages[1] == path .. ':21 from the caller\n[#("clue", Nil)]', messages[1])

table.clear(observed)
assert(module.echo_pipeline(function()
    table.insert(observed, "value")
    return empty_list
end, message) == empty_list)
assert(table.concat(observed, ",") == "value,message")
assert(messages[2] == path .. ":26 from the caller\n[]", messages[2])
assert(messages[3] == path .. ":27\n[]", messages[3])
module.echo_known()
assert(messages[4] == path .. ":36\nWrap([], Nil)", messages[4])
module.echo_unknown(module.sparse())
-- An echo of a value whose type is unknown at run time names its variant and shows its field.
assert(string.sub(messages[5], 1, #path + 4) == path .. ":40\n", messages[5])
assert(string.find(messages[5], "Sparse", 1, true), messages[5])
assert(string.find(messages[5], "8", #path + 4, true), messages[5])
module.echo_unknown(nil)
assert(messages[6] == path .. ":40\n//luau(nil)", messages[6])
assert(#messages == 6)
