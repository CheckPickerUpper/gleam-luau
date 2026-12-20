local function prepare(round)
    local turn, checksum = 0, 0
    local function notify(event, id, points)
        checksum += id + (if event == "won" then 1 else points)
    end
    return function()
        turn = turn % 16 + 1
        checksum = 0
        for id = 1, 32 do
            if turn == 1 then round.join(id) end
            local player = round.hit(id, (turn + id) % 3 == 0, notify)
            checksum += player.score * id + player.streak
        end
        return checksum
    end
end

if script then return prepare end
local run = prepare(require("./round"))
for _ = 1, 16 do observe(run()) end
return run
