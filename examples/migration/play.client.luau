local storage = game:GetService("ReplicatedStorage")
local remote = storage:WaitForChild("Round")
local original = require(storage:WaitForChild("Original"):WaitForChild("round"))
local candidate = require(storage:WaitForChild("Candidate"):WaitForChild("round"))
local prepare = require(storage:WaitForChild("Workload"))
local heartbeat = game:GetService("RunService").Heartbeat
local function measure()
    local runs = {prepare(original), prepare(candidate)}
    local timings = {{}, {}}
    local frames = {{}, {}}
    local expected = {}
    for _, run in ipairs(runs) do
        for _ = 1, 16 do run() end
    end
    heartbeat:Wait()
    for pair = 1, 4 do
        for _, side in ipairs(if pair % 2 == 1 then {1, 2} else {2, 1}) do
            for frame = 1, 32 do
                local before = os.clock()
                local result = runs[side]()
                local elapsed = os.clock() - before
                local interval = heartbeat:Wait()
                if expected[frame] then assert(result == expected[frame], "workload mismatch") end
                expected[frame] = result
                table.insert(timings[side], elapsed * 1000)
                table.insert(frames[side], interval * 1000)
            end
        end
    end
    for side, label in ipairs({"original", "converted"}) do
        local work, frame = timings[side], frames[side]
        table.sort(work)
        table.sort(frame)
        local middle, high = math.ceil(#work / 2), math.ceil(#work * 0.95)
        print(string.format("Migration load %s %d batches, work median/p95 %.3f/%.3f ms, heartbeat median/p95 %.3f/%.3f ms",
            label, #work, work[middle], work[high], frame[middle], frame[high]))
    end
end
local players = {}
local expected = 1
remote.OnClientEvent:Connect(function(turn, id, bonus, points, events)
    assert(turn == expected, "missing or repeated turn")
    if not players[id] then
        players[id] = {original.join(id), candidate.join(id)}
    end
    for index, round in ipairs({original, candidate}) do
        local observed = {}
        local current = round.hit(id, bonus, function(event, owner, score)
            table.insert(observed, event .. ":" .. owner .. ":" .. tostring(score))
        end)
        assert(current == players[id][index], "lost player identity")
        assert(current.score == points and table.concat(observed, ",") == events, "client divergence at " .. turn)
    end
    expected += 1
    if turn == 16 then
        print("Migration proof: client matched both players for 16 turns")
        remote:FireServer("observed", turn)
        measure()
    end
end)
remote:FireServer("ready")
