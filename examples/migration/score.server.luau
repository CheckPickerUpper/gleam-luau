local storage = game:GetService("ReplicatedStorage")
local remote = storage.Round
local original = require(storage.Original.round)
local candidate = require(storage.Candidate.round)
local ready = {}
local finished = {}
local seats = {}
local turns = 16

local function hit(round, id, bonus)
    local events = {}
    local player = round.hit(id, bonus, function(event, owner, points)
        table.insert(events, event .. ":" .. owner .. ":" .. tostring(points))
    end)
    return player, table.concat(events, ",")
end

remote.OnServerEvent:Connect(function(player, action, index)
    if action == "ready" and not ready[player] and #seats < 2 then
        ready[player] = true
        table.insert(seats, player)
        original.join(player.UserId)
        candidate.join(player.UserId)
        if #seats == 2 then
            for turn = 1, turns do
                local id = seats[1 + turn % 2].UserId
                local bonus = turn % 3 == 0
                local a, before = hit(original, id, bonus)
                local b, after = hit(candidate, id, bonus)
                assert(a.score == b.score and a.streak == b.streak and before == after, "server divergence at " .. turn)
                remote:FireAllClients(turn, id, bonus, b.score, after)
            end
        end
    elseif action == "observed" and ready[player] and index == turns then
        finished[player] = true
        if #seats == 2 and finished[seats[1]] and finished[seats[2]] then
            print("Migration proof: server and two clients matched all 16 turns")
        end
    end
end)
