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

table.clear(observed)
local original = { first = { "clue" } }
assert(module.echo_value(function()
    table.insert(observed, "value")
    return original
end, message) == original)
assert(table.concat(observed, ",") == "value,message")
assert(messages[1] == path .. ':21 from the caller\n[#("clue", Nil)]', messages[1])

table.clear(observed)
assert(module.echo_pipeline(function()
    table.insert(observed, "value")
    return nil
end, message) == nil)
assert(table.concat(observed, ",") == "value,message")
assert(messages[2] == path .. ":26 from the caller\n[]", messages[2])
assert(messages[3] == path .. ":27\n[]", messages[3])
module.echo_known()
assert(messages[4] == path .. ":36\nWrap([], Nil)", messages[4])
module.echo_unknown(module.sparse())
assert(messages[5] == path .. ":40\nVariant tag 1 {2 = 8}", messages[5])
module.echo_unknown(nil)
assert(messages[6] == path .. ":40\n//luau(nil)", messages[6])
assert(#messages == 6)
