local scoring = require("./scoring")
local players = {}
local round = {}

function round.join(id)
    players[id] = {score = 0, streak = 0}
    return players[id]
end

function round.hit(id, bonus, notify)
    local player = players[id]
    if not player then error("unknown player", 0) end
    player.score = scoring.award(player.score, player.streak, bonus)
    player.streak += 1
    notify("scored", id, player.score)
    if scoring.winner(player.score) then notify("won", id) end
    return player, nil, os.clock()
end

return round
