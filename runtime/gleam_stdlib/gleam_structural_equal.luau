--!strict

-- Shared structural equality and value-classification helpers for Gleam Luau runtimes.

type SeenPairs = { [any]: { [any]: boolean } }

local function readGleamKind(mt: any): any
	if type(mt) == "table" then
		return rawget(mt, "__gleam_kind")
	end
	return nil
end

local function isEmptyList(value: any): boolean
	if type(value) ~= "table" then
		return false
	end
	return readGleamKind(getmetatable(value)) == "empty_list"
end

local function isNonEmptyList(value: any): boolean
	return type(value) == "table" and not isEmptyList(value) and rawget(value, "rest") ~= nil
end

local function isConsCell(tbl: { [any]: any }): boolean
	if getmetatable(tbl :: any) ~= nil then
		return false
	end
	local rest: any = rawget(tbl, "rest")
	if type(rest) ~= "table" then
		return false
	end
	if getmetatable(rest) ~= nil and not isEmptyList(rest) then
		return false
	end
	for key in next, tbl do
		if key ~= "first" and key ~= "rest" then
			return false
		end
	end
	return true
end

local function isProperConsList(tbl: { [any]: any }): boolean
	local slow: any = tbl
	local fast: any = tbl
	while type(fast) == "table" and isConsCell(fast) do
		fast = rawget(fast, "rest")
		if isEmptyList(fast) then
			return true
		end
		if type(fast) ~= "table" or not isConsCell(fast) then
			return false
		end
		fast = rawget(fast, "rest")
		if isEmptyList(fast) then
			return true
		end
		slow = rawget(slow, "rest")
		if rawequal(slow, fast) then
			return false
		end
	end
	return false
end

local function isPlainDenseArray(tbl: { [any]: any }): (boolean, number)
	local n = rawlen(tbl)
	local count = 0
	for k in next, tbl do
		if type(k) ~= "number" or k < 1 or k > n or math.floor(k) ~= k then
			return false, 0
		end
		count += 1
	end
	return count == n, n
end

local function extractSequence(tbl: { [any]: any }, mt: any, gleamKind: any): (boolean, number, { [any]: any }?)
	if mt ~= nil then
		if gleamKind == "tuple" then
			local len = rawget(mt, "__gleam_len")
			if type(len) == "number" then
				return true, len, tbl
			end
			return false, 0, nil
		end
		if gleamKind == "array" then
			local len = rawget(tbl, "__gleam_len")
			local items = rawget(tbl, "__gleam_items")
			if type(len) == "number" and type(items) == "table" then
				return true, len, items
			end
			return false, 0, nil
		end
		return false, 0, nil
	end
	if rawget(tbl, "first") == nil and rawget(tbl, "rest") == nil then
		local isDense, len = isPlainDenseArray(tbl)
		if isDense then
			return true, len, tbl
		end
	end
	return false, 0, nil
end

local function structuralEqual(left: any, right: any, seen: SeenPairs?): boolean
	local activeSeen: SeenPairs? = seen
	local anchorLeft: any = left
	local anchorRight: any = right
	local step = 0
	local limit = 1
	while not rawequal(left, right) do
		if type(left) ~= "table" or type(right) ~= "table" then
			return left == right
		end
		local mtLeft = getmetatable(left)
		local mtRight = getmetatable(right)
		local leftKind = readGleamKind(mtLeft)
		local rightKind = readGleamKind(mtRight)
		local leftSeq, leftLen, leftItems = extractSequence(left, mtLeft, leftKind)
		local rightSeq, rightLen, rightItems = extractSequence(right, mtRight, rightKind)
		if leftSeq or rightSeq then
			if leftSeq ~= rightSeq or leftLen ~= rightLen then
				return false
			end
			if activeSeen ~= nil then
				local seenLeft: { [any]: boolean }? = activeSeen[left]
				if seenLeft ~= nil then
					if seenLeft[right] then
						return true
					end
					seenLeft[right] = true
				else
					activeSeen[left] = { [right] = true }
				end
			end

			local nextLeft: any = nil
			local nextRight: any = nil
			if leftItems ~= nil and rightItems ~= nil then
				for i = 1, leftLen do
					local lv = rawget(leftItems, i)
					local rv = rawget(rightItems, i)
					if not rawequal(lv, rv) then
						if type(lv) == "table" and type(rv) == "table" then
							if nextLeft ~= nil then
								if activeSeen == nil then
									activeSeen = { [left] = { [right] = true } }
								end
								if not structuralEqual(nextLeft, nextRight, activeSeen) then
									return false
								end
							end
							nextLeft = lv
							nextRight = rv
						elseif lv ~= rv then
							return false
						end
					end
				end
			end
			if nextLeft == nil then
				return true
			end
			left = nextLeft
			right = nextRight
			if rawequal(left, anchorLeft) and rawequal(right, anchorRight) then
				return true
			end
			step += 1
			if step == limit then
				anchorLeft = left
				anchorRight = right
				step = 0
				limit *= 2
			end
			continue
		end

		if mtLeft ~= nil or mtRight ~= nil then
			if leftKind == "empty_list" or rightKind == "empty_list" then
				return leftKind == "empty_list" and rightKind == "empty_list"
			end
			if leftKind == "bit_array" or rightKind == "bit_array" then
				if leftKind ~= rightKind then
					return false
				end
				return rawget(mtLeft, "__eq")(left, right)
			end
			if leftKind == "dict" or rightKind == "dict" then
				if leftKind ~= rightKind then
					return false
				end
				return rawget(mtLeft, "__gleam_dict_eq")(left, right, activeSeen)
			end
			if leftKind == "variant" or rightKind == "variant" then
				if leftKind ~= rightKind or rawget(left, "Variant") ~= rawget(right, "Variant") then
					return false
				end
			else
				return left == right
			end
		end
		for key in next, right do
			if rawget(left, key) == nil then
				return false
			end
		end

		if activeSeen ~= nil then
			local seenLeft: { [any]: boolean }? = activeSeen[left]
			if seenLeft ~= nil then
				if seenLeft[right] then
					return true
				end
				seenLeft[right] = true
			else
				activeSeen[left] = { [right] = true }
			end
		end

		local nextLeft: any = nil
		local nextRight: any = nil
		for key, value in next, left do
			local other = rawget(right, key)
			if other == nil then
				return false
			end
			if not rawequal(value, other) then
				if type(value) == "table" and type(other) == "table" then
					if nextLeft == nil or key == "rest" then
						if nextLeft ~= nil then
							if activeSeen == nil then
								activeSeen = { [left] = { [right] = true } }
							end
							if not structuralEqual(nextLeft, nextRight, activeSeen) then
								return false
							end
						end
						nextLeft = value
						nextRight = other
					else
						if activeSeen == nil then
							activeSeen = { [left] = { [right] = true } }
						end
						if not structuralEqual(value, other, activeSeen) then
							return false
						end
					end
				elseif value ~= other then
					return false
				end
			end
		end
		if nextLeft == nil then
			return true
		end
		left = nextLeft
		right = nextRight
		if rawequal(left, anchorLeft) and rawequal(right, anchorRight) then
			return true
		end
		step += 1
		if step == limit then
			anchorLeft = left
			anchorRight = right
			step = 0
			limit *= 2
		end
	end
	return true
end

return {
	readGleamKind = readGleamKind,
	isEmptyList = isEmptyList,
	isNonEmptyList = isNonEmptyList,
	isConsCell = isConsCell,
	isProperConsList = isProperConsList,
	isPlainDenseArray = isPlainDenseArray,
	extractSequence = extractSequence,
	structuralEqual = structuralEqual,
}
