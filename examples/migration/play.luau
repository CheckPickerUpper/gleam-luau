local round = require("./round")
local first = round.join("one")
local second = round.join("two")
observe(first, second)
observe(pcall(round.hit, "unknown", false, observe))
for turn = 1, 16 do
    advance(0.25)
    local id = if turn % 2 == 1 then "one" else "two"
    observe(round.hit(id, math.random(2) == 1, observe))
    observe(first, second)
end
