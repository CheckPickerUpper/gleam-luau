--!strict
local scoring = {}

function scoring.award(score: number, streak: number, bonus: boolean): number
    local multiplier = 1
    while streak > 0 do
        multiplier += 1
        streak -= 1
    end
    if bonus then
        return score + multiplier * 2
    end
    return score + multiplier
end

function scoring.winner(score: number): boolean
    return score >= 30
end

return scoring
