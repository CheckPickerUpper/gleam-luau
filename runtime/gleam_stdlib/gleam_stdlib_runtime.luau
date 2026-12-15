--!strict

-- Bundled Luau runtime for gleam_stdlib externals.

local U32 = 4294967296
local I32_MIN = -2147483648
local I32_MAX = 2147483647
local MAX_SAFE_INT = 9007199254740991
local BASE_DIGITS = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"

local NIL_SENTINEL: any = {}
local ERROR_NIL = { gleam_tag = 1 }
local OPTION_NONE = { gleam_tag = 1 }

local function encodeNil(value: any): any
	if value == nil then
		return NIL_SENTINEL
	end
	return value
end

local function decodeNil(value: any): any
	if rawequal(value, NIL_SENTINEL) then
		return nil
	end
	return value
end

local function okResult(value: any): any
	return { gleam_tag = 0, value }
end

local function errorResult(value: any): any
	return { gleam_tag = 1, value }
end

local function optionSome(value: any): any
	return { gleam_tag = 0, value }
end

local function isFiniteInteger(value: number): boolean
	return value == value and value ~= math.huge and value ~= -math.huge and math.floor(value) == value
end

local function isSafeInteger(value: number): boolean
	return isFiniteInteger(value) and math.abs(value) <= MAX_SAFE_INT
end

local function arrayToList(items: { any }, count: number): any
	local list: any = nil
	for i = count, 1, -1 do
		list = { first = items[i], rest = list }
	end
	return list
end

local function encodedArrayToList(items: { any }, count: number): any
	local list: any = nil
	for i = count, 1, -1 do
		list = { first = decodeNil(items[i]), rest = list }
	end
	return list
end

local function isConsCell(tbl: { [any]: any }): boolean
	if getmetatable(tbl :: any) ~= nil then
		return false
	end
	local first = rawget(tbl, "first")
	local rest: any = rawget(tbl, "rest")
	if first == nil and rest == nil then
		return false
	end
	if rest ~= nil and (type(rest) ~= "table" or getmetatable(rest) ~= nil) then
		return false
	end
	for key in next, tbl do
		if key ~= "first" and key ~= "rest" then
			return false
		end
	end
	return true
end

local function structuralEqual(left: any, right: any): boolean
	while not rawequal(left, right) do
		if type(left) ~= "table" or type(right) ~= "table" then
			return left == right
		end
		local mtLeft = getmetatable(left)
		local mtRight = getmetatable(right)
		if mtLeft ~= nil or mtRight ~= nil then
			if
				mtLeft ~= nil
				and mtRight ~= nil
				and (mtLeft :: any).__gleam_kind == "bit_array"
				and (mtRight :: any).__gleam_kind == "bit_array"
			then
				return (mtLeft :: any).__eq(left, right)
			end
			return left == right
		end
		if rawget(left, "gleam_tag") ~= rawget(right, "gleam_tag") then
			return false
		end

		local nextLeft: any = nil
		local nextRight: any = nil
		for key, value in next, left do
			local other = rawget(right, key)
			if other == nil then
				return false
			end
			if not rawequal(value, other) then
				if
					type(value) == "table"
					and type(other) == "table"
					and (nextLeft == nil or key == "rest")
				then
					if nextLeft ~= nil and not structuralEqual(nextLeft, nextRight) then
						return false
					end
					nextLeft = value
					nextRight = other
				elseif not structuralEqual(value, other) then
					return false
				end
			end
		end
		for key in next, right do
			if rawget(left, key) == nil then
				return false
			end
		end
		left = nextLeft
		right = nextRight
	end
	return true
end

-- Identity

local function identity(value: any): any
	return value
end

-- Int

local function parseInt(value: string): any
	if string.match(value, "^[+-]?%d+$") == nil then
		return ERROR_NIL
	end
	local parsed = tonumber(value)
	if parsed == nil then
		return ERROR_NIL
	end
	if parsed == 0 then
		parsed = 0
	end
	return okResult(parsed)
end

local function digitValue(byte: number): number
	if byte >= 48 and byte <= 57 then
		return byte - 48
	elseif byte >= 65 and byte <= 90 then
		return byte - 55
	elseif byte >= 97 and byte <= 122 then
		return byte - 87
	end
	return -1
end

local function intFromBaseString(str: string, base: number): any
	if base < 2 or base > 36 or math.floor(base) ~= base then
		return ERROR_NIL
	end
	local len = #str
	if len == 0 then
		return ERROR_NIL
	end
	local startIdx = 1
	local negative = false
	local firstByte = string.byte(str, 1)
	if firstByte == 45 then
		negative = true
		startIdx = 2
	end
	if startIdx > len then
		return ERROR_NIL
	end
	local acc = 0
	for i = startIdx, len do
		local digit = digitValue(string.byte(str, i))
		if digit < 0 or digit >= base then
			return ERROR_NIL
		end
		acc = acc * base + digit
	end
	if negative then
		acc = -acc
	end
	if acc == 0 then
		acc = 0
	end
	return okResult(acc)
end

local function intToString(n: number): string
	if n == 0 then
		return "0"
	end
	if isSafeInteger(n) then
		return string.format("%.0f", n)
	end
	return tostring(n)
end

local function intToBaseString(n: number, base: number): string
	if n == 0 then
		return "0"
	end
	local negative = n < 0
	local remaining = n
	if negative then
		remaining = -n
	end
	local digits: { string } = {}
	local count = 0
	while remaining > 0 do
		local rem = remaining % base
		count += 1
		digits[count] = string.sub(BASE_DIGITS, rem + 1, rem + 1)
		remaining = math.floor(remaining / base)
	end
	local totalLen = count
	if negative then
		totalLen += 1
	end
	local out = table.create(totalLen)
	local writeIdx = 1
	if negative then
		out[writeIdx] = "-"
		writeIdx += 1
	end
	for i = count, 1, -1 do
		out[writeIdx] = digits[i]
		writeIdx += 1
	end
	return table.concat(out)
end

local function toSigned32(unsignedValue: number): number
	if unsignedValue >= 2147483648 then
		return unsignedValue - U32
	end
	return unsignedValue
end

local function toUnsigned32(signedValue: number): number
	if signedValue < 0 then
		return signedValue + U32
	end
	return signedValue
end

local function bitwiseBinary(x: number, y: number, op: (number, number) -> number): number
	if x >= I32_MIN and x <= I32_MAX and y >= I32_MIN and y <= I32_MAX then
		return toSigned32(op(toUnsigned32(x), toUnsigned32(y)))
	end
	local xHi = math.floor(x / U32)
	local xLo = x - xHi * U32
	local yHi = math.floor(y / U32)
	local yLo = y - yHi * U32
	local hi = toSigned32(op(toUnsigned32(xHi), toUnsigned32(yHi)))
	local lo = op(xLo, yLo)
	return hi * U32 + lo
end

local function bitwiseAnd(x: number, y: number): number
	return bitwiseBinary(x, y, bit32.band)
end

local function bitwiseOr(x: number, y: number): number
	return bitwiseBinary(x, y, bit32.bor)
end

local function bitwiseExclusiveOr(x: number, y: number): number
	return bitwiseBinary(x, y, bit32.bxor)
end

local function bitwiseNot(x: number): number
	if x >= I32_MIN and x <= I32_MAX then
		return toSigned32(bit32.bnot(toUnsigned32(x)))
	end
	local xHi = math.floor(x / U32)
	local xLo = x - xHi * U32
	local hi = toSigned32(bit32.bnot(toUnsigned32(xHi)))
	local lo = bit32.bnot(xLo)
	return hi * U32 + lo
end

local bitwiseShiftLeft: (x: number, y: number) -> number

local function bitwiseShiftRight(x: number, y: number): number
	if y == 0 then
		return x
	end
	if y < 0 then
		return bitwiseShiftLeft(x, -y)
	end
	if y >= 1024 then
		if x < 0 then
			return -1
		end
		return 0
	end
	local result = math.floor(x / (2 ^ y))
	if result == 0 then
		return 0
	end
	return result
end

bitwiseShiftLeft = function(x: number, y: number): number
	if y == 0 then
		return x
	end
	if y < 0 then
		return bitwiseShiftRight(x, -y)
	end
	local result = x * (2 ^ y)
	if result == 0 then
		return 0
	end
	return result
end

-- Float

local function parseFloat(value: string): any
	if
		string.match(value, "^[+-]?%d+%.%d+$") == nil
		and string.match(value, "^[+-]?%d+%.%d+[eE][+-]?%d+$") == nil
	then
		return ERROR_NIL
	end
	local parsed = tonumber(value)
	if parsed == nil then
		return ERROR_NIL
	end
	return okResult(parsed)
end

local function floatToString(value: number): string
	if value ~= value then
		return "//js(NaN)"
	end
	if value == math.huge then
		return "//js(Infinity)"
	end
	if value == -math.huge then
		return "//js(-Infinity)"
	end
	if value == 0 then
		return "0.0"
	end
	local raw = tostring(value)
	local mantissa, expSign, expDigits = string.match(raw, "^([^eE]+)[eE]([+-]?)(%d+)$")
	if mantissa ~= nil and expSign ~= nil and expDigits ~= nil then
		if string.find(mantissa, ".", 1, true) == nil then
			mantissa = mantissa .. ".0"
		end
		local signOut = ""
		if expSign == "-" then
			signOut = "-"
		end
		local expNumber = tonumber(expDigits) or 0
		return mantissa .. "e" .. signOut .. tostring(expNumber)
	end
	if string.find(raw, ".", 1, true) == nil then
		return raw .. ".0"
	end
	return raw
end

local function floatCeiling(value: number): number
	return math.ceil(value)
end

local function floatFloor(value: number): number
	return math.floor(value)
end

local function floatRound(value: number): number
	local intPart, fracPart = math.modf(value)
	if value >= 0 then
		if fracPart >= 0.5 then
			return intPart + 1
		end
		if intPart == 0 then
			return 0
		end
		return intPart
	end
	if fracPart < -0.5 then
		return intPart - 1
	end
	if intPart == 0 then
		return 0
	end
	return intPart
end

local function floatTruncate(value: number): number
	local intPart = math.modf(value)
	if intPart == 0 then
		return 0
	end
	return intPart
end

local function floatPower(base: number, exponent: number): number
	return base ^ exponent
end

local function randomUniform(): number
	local value = math.random()
	while value >= 1.0 do
		value = math.random()
	end
	return value
end

local function floatLog(x: number): number
	return math.log(x)
end

local function floatExp(x: number): number
	return math.exp(x)
end

-- Unicode UAX #29 Extended Grapheme Cluster Segmentation

local GBP_OTHER = 0
local GBP_CR = 1
local GBP_LF = 2
local GBP_CONTROL = 3
local GBP_EXTEND = 4
local GBP_ZWJ = 5
local GBP_RI = 6
local GBP_PREPEND = 7
local GBP_SPACING_MARK = 8
local GBP_L = 9
local GBP_V = 10
local GBP_T = 11
local GBP_LV = 12
local GBP_LVT = 13
local GBP_EXT_PICT = 14

local function inRanges(cp: number, ranges: { number }): boolean
	local lo = 1
	local hi = bit32.rshift(#ranges, 1)
	while lo <= hi do
		local mid = bit32.rshift(lo + hi, 1)
		local idx = mid * 2 - 1
		local startCp = ranges[idx]
		local endCp = ranges[idx + 1]
		if cp < startCp then
			hi = mid - 1
		elseif cp > endCp then
			lo = mid + 1
		else
			return true
		end
	end
	return false
end

local EXTEND_RANGES: { number } = {
	0x0300, 0x036F,
	0x0483, 0x0489,
	0x0591, 0x05BD,
	0x05BF, 0x05BF,
	0x05C1, 0x05C2,
	0x05C4, 0x05C5,
	0x05C7, 0x05C7,
	0x0610, 0x061A,
	0x064B, 0x065F,
	0x0670, 0x0670,
	0x06D6, 0x06DC,
	0x06DF, 0x06E4,
	0x06E7, 0x06E8,
	0x06EA, 0x06ED,
	0x0711, 0x0711,
	0x0730, 0x074A,
	0x07A6, 0x07B0,
	0x07EB, 0x07F3,
	0x07FD, 0x07FD,
	0x0816, 0x0819,
	0x081B, 0x0823,
	0x0825, 0x0827,
	0x0829, 0x082D,
	0x0859, 0x085B,
	0x0898, 0x089F,
	0x08CA, 0x08E1,
	0x08E3, 0x0902,
	0x093A, 0x093A,
	0x093C, 0x093C,
	0x0941, 0x0948,
	0x094D, 0x094D,
	0x0951, 0x0957,
	0x0962, 0x0963,
	0x0981, 0x0981,
	0x09BC, 0x09BC,
	0x09BE, 0x09BE,
	0x09C1, 0x09C4,
	0x09CD, 0x09CD,
	0x09D7, 0x09D7,
	0x09E2, 0x09E3,
	0x09FE, 0x09FE,
	0x0A01, 0x0A02,
	0x0A3C, 0x0A3C,
	0x0A41, 0x0A42,
	0x0A47, 0x0A48,
	0x0A4B, 0x0A4D,
	0x0A51, 0x0A51,
	0x0A70, 0x0A71,
	0x0A75, 0x0A75,
	0x0E31, 0x0E31,
	0x0E34, 0x0E3A,
	0x0E47, 0x0E4E,
	0x1AB0, 0x1AFF,
	0x1DC0, 0x1DFF,
	0x200C, 0x200C,
	0x20D0, 0x20FF,
	0x302A, 0x302F,
	0x3099, 0x309A,
	0xFE00, 0xFE0F,
	0xFE20, 0xFE2F,
	0xFF9E, 0xFF9F,
	0x1F3FB, 0x1F3FF,
	0xE0020, 0xE007F,
	0xE0100, 0xE01EF,
}

local SPACING_MARK_RANGES: { number } = {
	0x0903, 0x0903,
	0x093B, 0x093B,
	0x093E, 0x0940,
	0x0949, 0x094C,
	0x094E, 0x094F,
	0x0982, 0x0983,
	0x09BF, 0x09C0,
	0x09C7, 0x09C8,
	0x09CB, 0x09CC,
	0x0A03, 0x0A03,
	0x0A3E, 0x0A40,
	0x0E33, 0x0E33,
}

local CONTROL_RANGES: { number } = {
	0x0000, 0x0009,
	0x000B, 0x000C,
	0x000E, 0x001F,
	0x007F, 0x009F,
	0x00AD, 0x00AD,
	0x061C, 0x061C,
	0x180E, 0x180E,
	0x200B, 0x200B,
	0x200E, 0x200F,
	0x2028, 0x202E,
	0x2060, 0x206F,
	0xFEFF, 0xFEFF,
	0xFFF0, 0xFFFB,
}

local EXT_PICT_RANGES: { number } = {
	0x00A9, 0x00A9,
	0x00AE, 0x00AE,
	0x203C, 0x203C,
	0x2049, 0x2049,
	0x2122, 0x2122,
	0x2139, 0x2139,
	0x2194, 0x2199,
	0x21A9, 0x21AA,
	0x231A, 0x231B,
	0x2328, 0x2328,
	0x23CF, 0x23CF,
	0x23E9, 0x23F3,
	0x23F8, 0x23FA,
	0x24C2, 0x24C2,
	0x25AA, 0x25AB,
	0x25B6, 0x25B6,
	0x25C0, 0x25C0,
	0x25FB, 0x25FE,
	0x2600, 0x27BF,
	0x2934, 0x2935,
	0x2B05, 0x2B07,
	0x2B1B, 0x2B1C,
	0x2B50, 0x2B50,
	0x2B55, 0x2B55,
	0x3030, 0x3030,
	0x303D, 0x303D,
	0x3297, 0x3297,
	0x3299, 0x3299,
	0x1F000, 0x1FAFF,
}

local PREPEND_RANGES: { number } = {
	0x0600, 0x0605,
	0x06DD, 0x06DD,
	0x070F, 0x070F,
	0x0890, 0x0891,
	0x08E2, 0x08E2,
}

local function graphemeProperty(cp: number): number
	if cp == 0x000D then
		return GBP_CR
	end
	if cp == 0x000A then
		return GBP_LF
	end
	if cp == 0x200D then
		return GBP_ZWJ
	end
	if cp >= 0x1F1E6 and cp <= 0x1F1FF then
		return GBP_RI
	end
	if cp >= 0xAC00 and cp <= 0xD7A3 then
		if (cp - 0xAC00) % 28 == 0 then
			return GBP_LV
		end
		return GBP_LVT
	end
	if (cp >= 0x1100 and cp <= 0x115F) or (cp >= 0xA960 and cp <= 0xA97C) then
		return GBP_L
	end
	if (cp >= 0x1160 and cp <= 0x11A7) or (cp >= 0xD7B0 and cp <= 0xD7C6) then
		return GBP_V
	end
	if (cp >= 0x11A8 and cp <= 0x11FF) or (cp >= 0xD7CB and cp <= 0xD7FB) then
		return GBP_T
	end
	if inRanges(cp, EXTEND_RANGES) then
		return GBP_EXTEND
	end
	if inRanges(cp, CONTROL_RANGES) then
		return GBP_CONTROL
	end
	if inRanges(cp, EXT_PICT_RANGES) then
		return GBP_EXT_PICT
	end
	if inRanges(cp, SPACING_MARK_RANGES) then
		return GBP_SPACING_MARK
	end
	if inRanges(cp, PREPEND_RANGES) then
		return GBP_PREPEND
	end
	return GBP_OTHER
end

local function utf8ByteLen(leadByte: number): number
	if leadByte < 0x80 then
		return 1
	elseif leadByte < 0xE0 then
		return 2
	elseif leadByte < 0xF0 then
		return 3
	end
	return 4
end

local function nextGraphemeEnd(str: string, startPos: number, strLen: number): number
	local firstByte = string.byte(str, startPos)
	if firstByte >= 0x20 and firstByte < 0x7F then
		if startPos == strLen then
			return startPos
		end
		local secondByte = string.byte(str, startPos + 1)
		if secondByte < 0x80 then
			return startPos
		end
	end

	local len1 = utf8ByteLen(firstByte)
	local cp1 = utf8.codepoint(str, startPos)
	local prop = graphemeProperty(cp1)
	local endPos = startPos + len1 - 1
	local pos = startPos + len1

	local riCount = 0
	if prop == GBP_RI then
		riCount = 1
	end
	local extPictState = 0
	if prop == GBP_EXT_PICT then
		extPictState = 1
	end

	while pos <= strLen do
		local nextByte = string.byte(str, pos)
		local nextLen = utf8ByteLen(nextByte)
		local nextCp = utf8.codepoint(str, pos)
		local nextProp = graphemeProperty(nextCp)

		local shouldBreak: boolean
		if prop == GBP_CR and nextProp == GBP_LF then
			shouldBreak = false
		elseif prop == GBP_CR or prop == GBP_LF or prop == GBP_CONTROL then
			shouldBreak = true
		elseif nextProp == GBP_CR or nextProp == GBP_LF or nextProp == GBP_CONTROL then
			shouldBreak = true
		elseif prop == GBP_L and (nextProp == GBP_L or nextProp == GBP_V or nextProp == GBP_LV or nextProp == GBP_LVT) then
			shouldBreak = false
		elseif (prop == GBP_LV or prop == GBP_V) and (nextProp == GBP_V or nextProp == GBP_T) then
			shouldBreak = false
		elseif (prop == GBP_LVT or prop == GBP_T) and nextProp == GBP_T then
			shouldBreak = false
		elseif nextProp == GBP_EXTEND or nextProp == GBP_ZWJ then
			shouldBreak = false
		elseif nextProp == GBP_SPACING_MARK then
			shouldBreak = false
		elseif prop == GBP_PREPEND then
			shouldBreak = false
		elseif extPictState == 2 and nextProp == GBP_EXT_PICT then
			shouldBreak = false
		elseif prop == GBP_RI and nextProp == GBP_RI and (riCount % 2 == 1) then
			shouldBreak = false
		else
			shouldBreak = true
		end

		if shouldBreak then
			break
		end

		if nextProp == GBP_RI then
			riCount += 1
		else
			riCount = 0
		end
		if extPictState == 1 and nextProp == GBP_EXTEND then
			extPictState = 1
		elseif extPictState == 1 and nextProp == GBP_ZWJ then
			extPictState = 2
		elseif nextProp == GBP_EXT_PICT then
			extPictState = 1
		else
			extPictState = 0
		end

		prop = nextProp
		endPos = pos + nextLen - 1
		pos += nextLen
	end

	return endPos
end

-- String & UtfCodepoint

local function stringLength(str: string): number
	local strLen = #str
	if strLen == 0 then
		return 0
	end
	local count = 0
	local pos = 1
	while pos <= strLen do
		pos = nextGraphemeEnd(str, pos, strLen) + 1
		count += 1
	end
	return count
end

local function isAsciiOnly(str: string): boolean
	for i = 1, #str do
		if string.byte(str, i) >= 0x80 then
			return false
		end
	end
	return true
end

local function lowercase(str: string): string
	if isAsciiOnly(str) then
		return string.lower(str)
	end
	local parts: { string } = {}
	local count = 0
	for _, cp in utf8.codes(str) do
		local mapped = cp
		if cp >= 0x41 and cp <= 0x5A then
			mapped = cp + 32
		elseif (cp >= 0xC0 and cp <= 0xD6) or (cp >= 0xD8 and cp <= 0xDE) then
			mapped = cp + 32
		elseif cp >= 0x0100 and cp <= 0x0136 and cp % 2 == 0 then
			mapped = cp + 1
		elseif cp >= 0x0139 and cp <= 0x0147 and cp % 2 == 1 then
			mapped = cp + 1
		elseif cp >= 0x014A and cp <= 0x0176 and cp % 2 == 0 then
			mapped = cp + 1
		elseif cp == 0x0178 then
			mapped = 0x00FF
		elseif cp >= 0x0179 and cp <= 0x017D and cp % 2 == 1 then
			mapped = cp + 1
		elseif cp >= 0x0391 and cp <= 0x03AB and cp ~= 0x03A2 then
			mapped = cp + 32
		elseif cp >= 0x0410 and cp <= 0x042F then
			mapped = cp + 32
		elseif cp == 0x0401 then
			mapped = 0x0451
		end
		count += 1
		parts[count] = utf8.char(mapped)
	end
	return table.concat(parts)
end

local function uppercase(str: string): string
	if isAsciiOnly(str) then
		return string.upper(str)
	end
	local parts: { string } = {}
	local count = 0
	for _, cp in utf8.codes(str) do
		if cp == 0x00DF then
			count += 1
			parts[count] = "SS"
		else
			local mapped = cp
			if cp >= 0x61 and cp <= 0x7A then
				mapped = cp - 32
			elseif (cp >= 0xE0 and cp <= 0xF6) or (cp >= 0xF8 and cp <= 0xFE) then
				mapped = cp - 32
			elseif cp == 0x00FF then
				mapped = 0x0178
			elseif cp >= 0x0101 and cp <= 0x0137 and cp % 2 == 1 then
				mapped = cp - 1
			elseif cp >= 0x013A and cp <= 0x0148 and cp % 2 == 0 then
				mapped = cp - 1
			elseif cp >= 0x014B and cp <= 0x0177 and cp % 2 == 1 then
				mapped = cp - 1
			elseif cp >= 0x017A and cp <= 0x017E and cp % 2 == 0 then
				mapped = cp - 1
			elseif cp >= 0x03B1 and cp <= 0x03CB and cp ~= 0x03C2 then
				mapped = cp - 32
			elseif cp == 0x03C2 then
				mapped = 0x03A3
			elseif cp >= 0x0430 and cp <= 0x044F then
				mapped = cp - 32
			elseif cp == 0x0451 then
				mapped = 0x0401
			end
			count += 1
			parts[count] = utf8.char(mapped)
		end
	end
	return table.concat(parts)
end

local function lessThan(a: string, b: string): boolean
	return a < b
end

local function stringGraphemeSlice(str: string, idx: number, len: number): string
	local strLen = #str
	if len <= 0 or idx < 0 or strLen == 0 then
		return ""
	end
	local pos = 1
	local skipped = 0
	while skipped < idx and pos <= strLen do
		pos = nextGraphemeEnd(str, pos, strLen) + 1
		skipped += 1
	end
	if pos > strLen then
		return ""
	end
	local sliceStart = pos
	local taken = 0
	local sliceEnd = sliceStart - 1
	while taken < len and pos <= strLen do
		sliceEnd = nextGraphemeEnd(str, pos, strLen)
		pos = sliceEnd + 1
		taken += 1
	end
	return string.sub(str, sliceStart, sliceEnd)
end

local function stringByteSlice(str: string, index: number, len: number): string
	if len <= 0 then
		return ""
	end
	local strLen = #str
	local startIdx = index
	if startIdx < 0 then
		startIdx = strLen + startIdx
		if startIdx < 0 then
			startIdx = 0
		end
	end
	if startIdx >= strLen then
		return ""
	end
	return string.sub(str, startIdx + 1, startIdx + len)
end

local function cropString(str: string, substring: string): string
	if substring == "" then
		return str
	end
	local found = string.find(str, substring, 1, true)
	if found == nil then
		return str
	end
	return string.sub(str, found)
end

local function containsString(haystack: string, needle: string): boolean
	if needle == "" then
		return true
	end
	return string.find(haystack, needle, 1, true) ~= nil
end

local function startsWith(haystack: string, needle: string): boolean
	if needle == "" then
		return true
	end
	return string.sub(haystack, 1, #needle) == needle
end

local function endsWith(haystack: string, needle: string): boolean
	local needleLen = #needle
	if needleLen == 0 then
		return true
	end
	local haystackLen = #haystack
	if needleLen > haystackLen then
		return false
	end
	return string.sub(haystack, haystackLen - needleLen + 1) == needle
end

local function stringRemovePrefix(str: string, prefix: string): string
	if startsWith(str, prefix) then
		return string.sub(str, #prefix + 1)
	end
	return str
end

local function stringRemoveSuffix(str: string, suffix: string): string
	if endsWith(str, suffix) then
		return string.sub(str, 1, #str - #suffix)
	end
	return str
end

local function splitOnce(haystack: string, needle: string): any
	if needle == "" then
		return okResult({ "", haystack })
	end
	local startPos, endPos = string.find(haystack, needle, 1, true)
	if startPos == nil or endPos == nil then
		return ERROR_NIL
	end
	return okResult({ string.sub(haystack, 1, startPos - 1), string.sub(haystack, endPos + 1) })
end

-- Unicode Pattern_White_Space (UAX #31) matching gleam_stdlib.mjs.
local PATTERN_WHITESPACE: { [number]: boolean } = {
	[0x0009] = true,
	[0x000A] = true,
	[0x000B] = true,
	[0x000C] = true,
	[0x000D] = true,
	[0x0020] = true,
	[0x0085] = true,
	[0x200E] = true,
	[0x200F] = true,
	[0x2028] = true,
	[0x2029] = true,
}

local function trimStart(str: string): string
	local strLen = #str
	local pos = 1
	while pos <= strLen do
		local cp = utf8.codepoint(str, pos)
		if not PATTERN_WHITESPACE[cp] then
			return string.sub(str, pos)
		end
		pos += utf8ByteLen(string.byte(str, pos))
	end
	return ""
end

local function trimEnd(str: string): string
	local endPos = #str
	while endPos >= 1 do
		local startPos = endPos
		while startPos > 1 and bit32.band(string.byte(str, startPos), 0xC0) == 0x80 do
			startPos -= 1
		end
		local cp = utf8.codepoint(str, startPos)
		if not PATTERN_WHITESPACE[cp] then
			return string.sub(str, 1, endPos)
		end
		endPos = startPos - 1
	end
	return ""
end

local function popGrapheme(str: string): any
	local strLen = #str
	if strLen == 0 then
		return ERROR_NIL
	end
	local endPos = nextGraphemeEnd(str, 1, strLen)
	return okResult({ string.sub(str, 1, endPos), string.sub(str, endPos + 1) })
end

local function graphemes(str: string): any
	local strLen = #str
	if strLen == 0 then
		return nil
	end
	local parts: { string } = {}
	local count = 0
	local pos = 1
	while pos <= strLen do
		local endPos = nextGraphemeEnd(str, pos, strLen)
		count += 1
		parts[count] = string.sub(str, pos, endPos)
		pos = endPos + 1
	end
	return arrayToList(parts, count)
end

local CodepointMeta = {
	__gleam_kind = "utf_codepoint",
	__gleam_hash = function(cp: { value: number }): number
		return cp.value
	end,
	__eq = function(left: { value: number }, right: { value: number }): boolean
		return left.value == right.value
	end,
}

local function codepoint(intValue: number): any
	return setmetatable({ value = intValue }, CodepointMeta)
end

local function stringToCodepointIntegerList(str: string): any
	local items: { number } = {}
	local count = 0
	for _, cp in utf8.codes(str) do
		count += 1
		items[count] = cp
	end
	return arrayToList(items, count)
end

local function utfCodepointListToString(list: any): string
	local parts: { string } = {}
	local count = 0
	local current = list
	while current ~= nil do
		count += 1
		parts[count] = utf8.char(current.first.value)
		current = current.rest
	end
	return table.concat(parts)
end

local function utfCodepointToInt(cp: { value: number }): number
	return cp.value
end

local function byteSize(str: string): number
	return #str
end

-- StringTree (represented directly as Luau strings)

local function stringAdd(a: string, b: string): string
	return a .. b
end

local function stringConcat(list: any): string
	local parts: { string } = {}
	local count = 0
	local current = list
	while current ~= nil do
		count += 1
		parts[count] = current.first
		current = current.rest
	end
	return table.concat(parts)
end

local function stringSplit(str: string, pattern: string): any
	if pattern == "" then
		return graphemes(str)
	end
	local parts: { string } = {}
	local count = 0
	local pos = 1
	local strLen = #str
	while true do
		local startPos, endPos = string.find(str, pattern, pos, true)
		if startPos == nil or endPos == nil then
			count += 1
			parts[count] = string.sub(str, pos, strLen)
			break
		end
		count += 1
		parts[count] = string.sub(str, pos, startPos - 1)
		pos = endPos + 1
	end
	return arrayToList(parts, count)
end

local function stringReplace(str: string, target: string, substitute: string): string
	if target == "" then
		local parts: { string } = { substitute }
		local count = 1
		for _, cp in utf8.codes(str) do
			count += 1
			parts[count] = utf8.char(cp)
			count += 1
			parts[count] = substitute
		end
		return table.concat(parts)
	end
	local parts: { string } = {}
	local count = 0
	local pos = 1
	local strLen = #str
	while true do
		local startPos, endPos = string.find(str, target, pos, true)
		if startPos == nil or endPos == nil then
			count += 1
			parts[count] = string.sub(str, pos, strLen)
			break
		end
		count += 1
		parts[count] = string.sub(str, pos, startPos - 1)
		count += 1
		parts[count] = substitute
		pos = endPos + 1
	end
	return table.concat(parts)
end

-- URI

local function popCodeunit(str: string): { any }
	return { string.byte(str, 1) or 0, string.sub(str, 2) }
end

local function stringCodeunitSlice(str: string, from: number, len: number): string
	if len <= 0 then
		return ""
	end
	return string.sub(str, from + 1, from + len)
end

local function isUnencodedUriByte(byte: number): boolean
	-- Matches JS encodeURIComponent(s).replaceAll("%2B", "+").
	return (byte >= 65 and byte <= 90)
		or (byte >= 97 and byte <= 122)
		or (byte >= 48 and byte <= 57)
		or byte == 45 -- -
		or byte == 95 -- _
		or byte == 46 -- .
		or byte == 33 -- !
		or byte == 126 -- ~
		or byte == 42 -- *
		or byte == 39 -- '
		or byte == 40 -- (
		or byte == 41 -- )
		or byte == 43 -- +
end

local function percentEncode(str: string): string
	local len = #str
	local parts: { string } = {}
	local count = 0
	for i = 1, len do
		local byte = string.byte(str, i)
		count += 1
		if isUnencodedUriByte(byte) then
			parts[count] = string.char(byte)
		else
			parts[count] = string.format("%%%02X", byte)
		end
	end
	return table.concat(parts)
end

local function decodePercentBytes(str: string): string?
	local len = #str
	local parts: { string } = {}
	local count = 0
	local i = 1
	while i <= len do
		local byte = string.byte(str, i)
		if byte == 37 then -- %
			if i + 2 > len then
				return nil
			end
			local hi = digitValue(string.byte(str, i + 1))
			local lo = digitValue(string.byte(str, i + 2))
			if hi < 0 or hi > 15 or lo < 0 or lo > 15 then
				return nil
			end
			count += 1
			parts[count] = string.char(hi * 16 + lo)
			i += 3
		else
			count += 1
			parts[count] = string.char(byte)
			i += 1
		end
	end
	local decoded = table.concat(parts)
	if utf8.len(decoded) == nil then
		return nil
	end
	return decoded
end

local function percentDecode(str: string): any
	local decoded = decodePercentBytes(str)
	if decoded == nil then
		return ERROR_NIL
	end
	return okResult(decoded)
end

local function parseQuery(query: string): any
	if query == "" then
		return okResult(nil)
	end
	local pairsList: { any } = {}
	local pairCount = 0
	local pos = 1
	local queryLen = #query
	while true do
		local ampPos = string.find(query, "&", pos, true)
		local section: string
		if ampPos == nil then
			section = string.sub(query, pos, queryLen)
		else
			section = string.sub(query, pos, ampPos - 1)
		end

		local eqPos = string.find(section, "=", 1, true)
		local rawKey: string
		local rawValue: string
		if eqPos == nil then
			rawKey = section
			rawValue = ""
		else
			rawKey = string.sub(section, 1, eqPos - 1)
			rawValue = string.sub(section, eqPos + 1)
		end

		if rawKey ~= "" then
			local decodedKey = decodePercentBytes(stringReplace(rawKey, "+", " "))
			if decodedKey == nil then
				return ERROR_NIL
			end
			local decodedValue = decodePercentBytes(stringReplace(rawValue, "+", " "))
			if decodedValue == nil then
				return ERROR_NIL
			end
			pairCount += 1
			pairsList[pairCount] = { decodedKey, decodedValue }
		end

		if ampPos == nil then
			break
		end
		pos = ampPos + 1
	end
	return okResult(arrayToList(pairsList, pairCount))
end

-- BitArray

type BitArray = {
	buf: buffer,
	bit_size: number,
	bit_offset: number,
}

local function bitArrayByteAt(bits: BitArray, index: number): number
	local absBit = bits.bit_offset + index * 8
	local byteIdx = math.floor(absBit / 8)
	local bitOff = absBit % 8
	local buf = bits.buf
	local bufLen = buffer.len(buf)
	if byteIdx >= bufLen then
		return 0
	end
	if bitOff == 0 then
		return buffer.readu8(buf, byteIdx)
	end
	local hi = bit32.band(bit32.lshift(buffer.readu8(buf, byteIdx), bitOff), 0xFF)
	local lo = 0
	if byteIdx + 1 < bufLen then
		lo = bit32.rshift(buffer.readu8(buf, byteIdx + 1), 8 - bitOff)
	end
	return bit32.bor(hi, lo)
end

local function bitArraysEqual(left: any, right: any): boolean
	if rawequal(left, right) then
		return true
	end
	if type(left) ~= "table" or type(right) ~= "table" then
		return false
	end
	local bitSize = left.bit_size
	if bitSize ~= right.bit_size then
		return false
	end
	if bitSize == 0 then
		return true
	end
	local wholeBytes = math.floor(bitSize / 8)
	local trailing = bitSize % 8
	if left.bit_offset % 8 == 0 and right.bit_offset % 8 == 0 then
		local leftOff = left.bit_offset / 8
		local rightOff = right.bit_offset / 8
		local leftBuf = left.buf
		local rightBuf = right.buf
		for i = 0, wholeBytes - 1 do
			if buffer.readu8(leftBuf, leftOff + i) ~= buffer.readu8(rightBuf, rightOff + i) then
				return false
			end
		end
		if trailing ~= 0 then
			local unused = 8 - trailing
			if
				bit32.rshift(buffer.readu8(leftBuf, leftOff + wholeBytes), unused)
				~= bit32.rshift(buffer.readu8(rightBuf, rightOff + wholeBytes), unused)
			then
				return false
			end
		end
		return true
	end
	for i = 0, wholeBytes - 1 do
		if bitArrayByteAt(left, i) ~= bitArrayByteAt(right, i) then
			return false
		end
	end
	if trailing ~= 0 then
		local unused = 8 - trailing
		if
			bit32.rshift(bitArrayByteAt(left, wholeBytes), unused)
			~= bit32.rshift(bitArrayByteAt(right, wholeBytes), unused)
		then
			return false
		end
	end
	return true
end

local BitArrayMeta = {
	__gleam_kind = "bit_array",
	__eq = bitArraysEqual,
}

local EMPTY_BIT_ARRAY: BitArray = setmetatable({
	buf = buffer.create(0),
	bit_size = 0,
	bit_offset = 0,
}, BitArrayMeta) :: any

local function bitArrayFromString(str: string): BitArray
	local len = #str
	if len == 0 then
		return EMPTY_BIT_ARRAY
	end
	return setmetatable({
		buf = buffer.fromstring(str),
		bit_size = len * 8,
		bit_offset = 0,
	}, BitArrayMeta) :: any
end

local function bitArrayBitSize(bits: BitArray): number
	return bits.bit_size
end

local function bitArrayByteSize(bits: BitArray): number
	return math.floor((bits.bit_size + 7) / 8)
end

local function bitArraySlice(bits: BitArray, position: number, length: number): any
	local startByte = math.min(position, position + length)
	local stopByte = math.max(position, position + length)
	if startByte < 0 or stopByte * 8 > bits.bit_size then
		return ERROR_NIL
	end
	if startByte == stopByte then
		return okResult(EMPTY_BIT_ARRAY)
	end
	local startBit = startByte * 8
	local endBit = stopByte * 8
	if startBit == 0 and endBit == bits.bit_size then
		return okResult(bits)
	end
	return okResult(setmetatable({
		buf = bits.buf,
		bit_size = endBit - startBit,
		bit_offset = bits.bit_offset + startBit,
	}, BitArrayMeta))
end

local function isValidUtf8Buffer(buf: buffer, byteStart: number, byteLen: number): boolean
	local i = byteStart
	local stop = byteStart + byteLen
	while i < stop do
		local b0 = buffer.readu8(buf, i)
		if b0 < 0x80 then
			i += 1
		elseif b0 >= 0xC2 and b0 <= 0xDF then
			if i + 1 >= stop then
				return false
			end
			local b1 = buffer.readu8(buf, i + 1)
			if b1 < 0x80 or b1 > 0xBF then
				return false
			end
			i += 2
		elseif b0 >= 0xE0 and b0 <= 0xEF then
			if i + 2 >= stop then
				return false
			end
			local b1 = buffer.readu8(buf, i + 1)
			local b2 = buffer.readu8(buf, i + 2)
			if b2 < 0x80 or b2 > 0xBF then
				return false
			end
			if b0 == 0xE0 then
				if b1 < 0xA0 or b1 > 0xBF then
					return false
				end
			elseif b0 == 0xED then
				if b1 < 0x80 or b1 > 0x9F then
					return false
				end
			elseif b1 < 0x80 or b1 > 0xBF then
				return false
			end
			i += 3
		elseif b0 >= 0xF0 and b0 <= 0xF4 then
			if i + 3 >= stop then
				return false
			end
			local b1 = buffer.readu8(buf, i + 1)
			local b2 = buffer.readu8(buf, i + 2)
			local b3 = buffer.readu8(buf, i + 3)
			if b2 < 0x80 or b2 > 0xBF or b3 < 0x80 or b3 > 0xBF then
				return false
			end
			if b0 == 0xF0 then
				if b1 < 0x90 or b1 > 0xBF then
					return false
				end
			elseif b0 == 0xF4 then
				if b1 < 0x80 or b1 > 0x8F then
					return false
				end
			elseif b1 < 0x80 or b1 > 0xBF then
				return false
			end
			i += 4
		else
			return false
		end
	end
	return true
end

local function bitArrayToString(bits: BitArray): any
	if bits.bit_size % 8 ~= 0 then
		return ERROR_NIL
	end
	local byteLen = bits.bit_size / 8
	if byteLen == 0 then
		return okResult("")
	end
	if bits.bit_offset % 8 == 0 then
		local byteStart = bits.bit_offset / 8
		if not isValidUtf8Buffer(bits.buf, byteStart, byteLen) then
			return ERROR_NIL
		end
		return okResult(buffer.readstring(bits.buf, byteStart, byteLen))
	end
	local aligned = buffer.create(byteLen)
	for i = 0, byteLen - 1 do
		buffer.writeu8(aligned, i, bitArrayByteAt(bits, i))
	end
	if not isValidUtf8Buffer(aligned, 0, byteLen) then
		return ERROR_NIL
	end
	return okResult(buffer.tostring(aligned))
end

local function bitArrayAppendBits(
	out: buffer,
	cursor: number,
	srcBuf: buffer,
	srcBitOffset: number,
	srcBitSize: number
): number
	if srcBitSize <= 0 then
		return cursor
	end
	local cursorBitOff = cursor % 8
	local srcBitOff = srcBitOffset % 8
	if cursorBitOff == 0 and srcBitOff == 0 then
		local wholeBytes = math.floor(srcBitSize / 8)
		local dstByte = cursor / 8
		local srcByte = srcBitOffset / 8
		if wholeBytes > 0 then
			buffer.copy(out, dstByte, srcBuf, srcByte, wholeBytes)
		end
		local trailing = srcBitSize % 8
		if trailing ~= 0 then
			local unused = 8 - trailing
			local b = buffer.readu8(srcBuf, srcByte + wholeBytes)
			b = bit32.band(bit32.lshift(bit32.rshift(b, unused), unused), 0xFF)
			buffer.writeu8(out, dstByte + wholeBytes, b)
		end
		return cursor + srcBitSize
	end

	local remaining = srcBitSize
	local srcByteStart = math.floor(srcBitOffset / 8)
	local srcBufLen = buffer.len(srcBuf)
	local byteCount = math.floor((srcBitSize + 7) / 8)
	local outByte = math.floor(cursor / 8)
	local highBits = cursor % 8
	local lowBits = 8 - highBits

	for i = 0, byteCount - 1 do
		local byte: number
		if srcBitOff == 0 then
			byte = buffer.readu8(srcBuf, srcByteStart + i)
		else
			local idx = srcByteStart + i
			local hi = bit32.band(bit32.lshift(buffer.readu8(srcBuf, idx), srcBitOff), 0xFF)
			local lo = 0
			if idx + 1 < srcBufLen then
				lo = bit32.rshift(buffer.readu8(srcBuf, idx + 1), 8 - srcBitOff)
			end
			byte = bit32.bor(hi, lo)
		end

		if remaining < 8 then
			local unused = 8 - remaining
			byte = bit32.band(bit32.lshift(bit32.rshift(byte, unused), unused), 0xFF)
		end

		local curVal = buffer.readu8(out, outByte)
		buffer.writeu8(out, outByte, bit32.bor(curVal, bit32.rshift(byte, highBits)))

		local writtenHi = if remaining < lowBits then remaining else lowBits
		remaining -= writtenHi
		cursor += writtenHi
		if remaining == 0 then
			break
		end

		outByte += 1
		buffer.writeu8(out, outByte, bit32.band(bit32.lshift(byte, lowBits), 0xFF))
		local writtenLo = if remaining < highBits then remaining else highBits
		remaining -= writtenLo
		cursor += writtenLo
	end
	return cursor
end

local function bitArrayConcat(list: any): BitArray
	local items: { BitArray } = {}
	local count = 0
	local totalBits = 0
	local current = list
	while current ~= nil do
		local item: BitArray = current.first
		count += 1
		items[count] = item
		totalBits += item.bit_size
		current = current.rest
	end
	if count == 0 or totalBits == 0 then
		return EMPTY_BIT_ARRAY
	end
	if count == 1 then
		return items[1]
	end
	local out = buffer.create(math.floor((totalBits + 7) / 8))
	local cursor = 0
	for i = 1, count do
		local item = items[i]
		cursor = bitArrayAppendBits(out, cursor, item.buf, item.bit_offset, item.bit_size)
	end
	return setmetatable({
		buf = out,
		bit_size = totalBits,
		bit_offset = 0,
	}, BitArrayMeta) :: any
end

local B64_ALPHABET = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_ENCODE: { [number]: number } = {}
local B64_DECODE: { [number]: number } = {}
for idx = 0, 63 do
	local code = string.byte(B64_ALPHABET, idx + 1)
	B64_ENCODE[idx] = code
	B64_DECODE[code] = idx
end

local function paddedLogicalByte(bits: BitArray, index: number, byteSize: number, trailing: number): number
	if index >= byteSize then
		return 0
	end
	local b = bitArrayByteAt(bits, index)
	if index == byteSize - 1 and trailing ~= 0 then
		local unused = 8 - trailing
		b = bit32.band(bit32.lshift(bit32.rshift(b, unused), unused), 0xFF)
	end
	return b
end

local function base64Encode(bits: BitArray, padding: boolean): string
	local byteSize = math.floor((bits.bit_size + 7) / 8)
	if byteSize == 0 then
		return ""
	end
	local trailing = bits.bit_size % 8
	local rem = byteSize % 3
	local unpaddedLen = math.floor(byteSize / 3) * 4 + (if rem == 0 then 0 else rem + 1)
	local paddedLen = math.ceil(byteSize / 3) * 4
	local outLen = if padding then paddedLen else unpaddedLen
	local out = buffer.create(outLen)

	local outIdx = 0
	for j = 0, byteSize - 1, 3 do
		local b0 = paddedLogicalByte(bits, j, byteSize, trailing)
		local b1 = paddedLogicalByte(bits, j + 1, byteSize, trailing)
		local b2 = paddedLogicalByte(bits, j + 2, byteSize, trailing)
		local triple = b0 * 65536 + b1 * 256 + b2

		buffer.writeu8(out, outIdx, B64_ENCODE[bit32.rshift(triple, 18)])
		buffer.writeu8(out, outIdx + 1, B64_ENCODE[bit32.band(bit32.rshift(triple, 12), 0x3F)])
		if outIdx + 2 < unpaddedLen then
			buffer.writeu8(out, outIdx + 2, B64_ENCODE[bit32.band(bit32.rshift(triple, 6), 0x3F)])
		elseif padding then
			buffer.writeu8(out, outIdx + 2, 61)
		end
		if outIdx + 3 < unpaddedLen then
			buffer.writeu8(out, outIdx + 3, B64_ENCODE[bit32.band(triple, 0x3F)])
		elseif padding then
			buffer.writeu8(out, outIdx + 3, 61)
		end
		outIdx += 4
	end
	return buffer.tostring(out)
end

local function base64Decode(encoded: string): any
	local rawLen = #encoded
	local chars: { number } = table.create(rawLen)
	local count = 0
	for i = 1, rawLen do
		local byte = string.byte(encoded, i)
		if byte ~= 32 and byte ~= 9 and byte ~= 10 and byte ~= 12 and byte ~= 13 then
			count += 1
			chars[count] = byte
		end
	end
	if count == 0 then
		return okResult(EMPTY_BIT_ARRAY)
	end
	if count % 4 == 1 then
		return ERROR_NIL
	end

	local dataLen = count
	if count % 4 == 0 and chars[dataLen] == 61 then
		dataLen -= 1
		if dataLen > 0 and chars[dataLen] == 61 then
			dataLen -= 1
		end
	end
	if dataLen % 4 == 1 then
		return ERROR_NIL
	end

	local rem = dataLen % 4
	local fullGroups = math.floor(dataLen / 4)
	local outLen = fullGroups * 3 + (if rem == 2 then 1 elseif rem == 3 then 2 else 0)
	local out = buffer.create(outLen)
	local outIdx = 0

	for g = 0, fullGroups - 1 do
		local base = g * 4
		local a = B64_DECODE[chars[base + 1]]
		local b = B64_DECODE[chars[base + 2]]
		local c = B64_DECODE[chars[base + 3]]
		local d = B64_DECODE[chars[base + 4]]
		if a == nil or b == nil or c == nil or d == nil then
			return ERROR_NIL
		end
		local triple = a * 262144 + b * 4096 + c * 64 + d
		buffer.writeu8(out, outIdx, bit32.rshift(triple, 16))
		buffer.writeu8(out, outIdx + 1, bit32.band(bit32.rshift(triple, 8), 0xFF))
		buffer.writeu8(out, outIdx + 2, bit32.band(triple, 0xFF))
		outIdx += 3
	end

	if rem == 2 then
		local base = fullGroups * 4
		local a = B64_DECODE[chars[base + 1]]
		local b = B64_DECODE[chars[base + 2]]
		if a == nil or b == nil then
			return ERROR_NIL
		end
		buffer.writeu8(out, outIdx, bit32.bor(bit32.lshift(a, 2), bit32.rshift(b, 4)))
	elseif rem == 3 then
		local base = fullGroups * 4
		local a = B64_DECODE[chars[base + 1]]
		local b = B64_DECODE[chars[base + 2]]
		local c = B64_DECODE[chars[base + 3]]
		if a == nil or b == nil or c == nil then
			return ERROR_NIL
		end
		buffer.writeu8(out, outIdx, bit32.bor(bit32.lshift(a, 2), bit32.rshift(b, 4)))
		buffer.writeu8(out, outIdx + 1, bit32.bor(bit32.lshift(bit32.band(b, 0x0F), 4), bit32.rshift(c, 2)))
	end

	return okResult(setmetatable({
		buf = out,
		bit_size = outLen * 8,
		bit_offset = 0,
	}, BitArrayMeta))
end

local HEX_ENCODE: { [number]: number } = {}
for idx = 0, 15 do
	HEX_ENCODE[idx] = string.byte(BASE_DIGITS, idx + 1)
end

local function base16Encode(bits: BitArray): string
	local byteSize = math.floor((bits.bit_size + 7) / 8)
	if byteSize == 0 then
		return ""
	end
	local trailing = bits.bit_size % 8
	local out = buffer.create(byteSize * 2)
	for i = 0, byteSize - 1 do
		local b = paddedLogicalByte(bits, i, byteSize, trailing)
		buffer.writeu8(out, i * 2, HEX_ENCODE[bit32.rshift(b, 4)])
		buffer.writeu8(out, i * 2 + 1, HEX_ENCODE[bit32.band(b, 0x0F)])
	end
	return buffer.tostring(out)
end

local function base16Decode(encoded: string): any
	local len = #encoded
	if len % 2 ~= 0 then
		return ERROR_NIL
	end
	if len == 0 then
		return okResult(EMPTY_BIT_ARRAY)
	end
	local byteLen = len / 2
	local out = buffer.create(byteLen)
	for i = 0, byteLen - 1 do
		local hi = digitValue(string.byte(encoded, i * 2 + 1))
		local lo = digitValue(string.byte(encoded, i * 2 + 2))
		if hi < 0 or hi > 15 or lo < 0 or lo > 15 then
			return ERROR_NIL
		end
		buffer.writeu8(out, i, hi * 16 + lo)
	end
	return okResult(setmetatable({
		buf = out,
		bit_size = byteLen * 8,
		bit_offset = 0,
	}, BitArrayMeta))
end

local function bitArrayToIntAndSize(bits: BitArray): { number }
	local trailing = bits.bit_size % 8
	local unused = if trailing == 0 then 0 else 8 - trailing
	return { bit32.rshift(bitArrayByteAt(bits, 0), unused), bits.bit_size }
end

local function bitArrayStartsWith(bits: BitArray, prefix: BitArray): boolean
	if prefix.bit_size > bits.bit_size then
		return false
	end
	local wholeBytes = math.floor(prefix.bit_size / 8)
	for i = 0, wholeBytes - 1 do
		if bitArrayByteAt(bits, i) ~= bitArrayByteAt(prefix, i) then
			return false
		end
	end
	local trailing = prefix.bit_size % 8
	if trailing ~= 0 then
		local unused = 8 - trailing
		if
			bit32.rshift(bitArrayByteAt(bits, wholeBytes), unused)
			~= bit32.rshift(bitArrayByteAt(prefix, wholeBytes), unused)
		then
			return false
		end
	end
	return true
end

local function inspectBitArray(bits: BitArray): string
	local bitSize = bits.bit_size
	if bitSize == 0 then
		return "<<>>"
	end
	local byteSize = math.floor((bitSize + 7) / 8)
	local parts: { string } = table.create(byteSize)
	local trailing = bitSize % 8
	for i = 0, byteSize - 1 do
		local b = bitArrayByteAt(bits, i)
		if i == byteSize - 1 and trailing ~= 0 then
			parts[i + 1] = tostring(bit32.rshift(b, 8 - trailing)) .. ":size(" .. tostring(trailing) .. ")"
		else
			parts[i + 1] = tostring(b)
		end
	end
	return "<<" .. table.concat(parts, ", ") .. ">>"
end

-- IO

local function ioPrint(str: string): nil
	print(str)
	return nil
end

local function ioPrintError(str: string): nil
	if type(warn) == "function" then
		warn(str)
	else
		print(str)
	end
	return nil
end

-- Inspect

local function inspectString(str: string): string
	local parts: { string } = { '"' }
	local count = 1
	for _, cp in utf8.codes(str) do
		count += 1
		if cp == 0x0A then
			parts[count] = "\\n"
		elseif cp == 0x0D then
			parts[count] = "\\r"
		elseif cp == 0x09 then
			parts[count] = "\\t"
		elseif cp == 0x0C then
			parts[count] = "\\f"
		elseif cp == 0x5C then
			parts[count] = "\\\\"
		elseif cp == 0x22 then
			parts[count] = '\\"'
		elseif cp < 0x20 or (cp >= 0x7F and cp < 0xA0) then
			parts[count] = string.format("\\u{%04X}", cp)
		else
			parts[count] = utf8.char(cp)
		end
	end
	count += 1
	parts[count] = '"'
	return table.concat(parts)
end

local inspectValue: (value: any, shape: any, seen: { [any]: boolean }) -> string

local function maxPositiveIntegerKey(tbl: { [any]: any }): number
	local maxIdx = 0
	for k in next, tbl do
		if type(k) == "number" and k >= 1 and math.floor(k) == k and k > maxIdx then
			maxIdx = k
		end
	end
	return maxIdx
end

local function inspectList(list: any, elementShape: any, seen: { [any]: boolean }): string
	local listParts: { string } = {}
	local charParts: { string }? = {}
	local count = 0
	local cells: { any } = {}
	local cellCount = 0
	local current: any = list

	while current ~= nil do
		if type(current) ~= "table" or getmetatable(current) ~= nil then
			count += 1
			listParts[count] = inspectValue(current, nil, seen)
			charParts = nil
			break
		end
		if seen[current] then
			count += 1
			listParts[count] = "//js(circular reference)"
			charParts = nil
			break
		end
		seen[current] = true
		cellCount += 1
		cells[cellCount] = current

		local element = rawget(current, "first")
		count += 1
		listParts[count] = inspectValue(element, elementShape, seen)

		if charParts ~= nil then
			if type(element) == "number" and isFiniteInteger(element) and element >= 32 and element <= 126 then
				charParts[count] = string.char(element)
			else
				charParts = nil
			end
		end

		current = rawget(current, "rest")
	end

	for i = 1, cellCount do
		seen[cells[i]] = nil
	end

	if charParts ~= nil and count > 0 then
		return 'charlist.from_string("' .. table.concat(charParts) .. '")'
	end
	return "[" .. table.concat(listParts, ", ") .. "]"
end

inspectValue = function(value: any, shape: any, seen: { [any]: boolean }): string
	local head: any = nil
	if shape ~= nil then
		head = shape[1]
	end
	if value == true then
		return "True"
	end
	if value == false then
		return "False"
	end
	if value == nil then
		if head == "list" then
			return "[]"
		end
		return "Nil"
	end
	local kind = type(value)
	if kind == "string" then
		return inspectString(value)
	end
	if kind == "number" then
		if isSafeInteger(value) then
			return intToString(value)
		end
		return floatToString(value)
	end
	if kind == "function" then
		local args: { string } = {}
		if debug ~= nil and debug.info ~= nil then
			local arity = debug.info(value, "a")
			if type(arity) == "number" then
				for i = 1, arity do
					args[i] = string.char(96 + i)
				end
			end
		end
		return "//fn(" .. table.concat(args, ", ") .. ") { ... }"
	end
	if kind ~= "table" then
		return "//luau(" .. tostring(value) .. ")"
	end

	local mt = getmetatable(value)
	if mt ~= nil then
		local gleamKind = (mt :: any).__gleam_kind
		if gleamKind == "utf_codepoint" then
			return "//utfcodepoint(" .. utf8.char(value.value) .. ")"
		end
		if gleamKind == "bit_array" then
			return inspectBitArray(value)
		end
		if seen[value] then
			return "//js(circular reference)"
		end
		seen[value] = true
		local printed: string
		if gleamKind == "dict" then
			local entries: { string } = {}
			local entryCount = 0
			local foldDict = (mt :: any).__gleam_dict_fold
			foldDict(value, nil, function(_acc: any, k: any, v: any): any
				entryCount += 1
				entries[entryCount] = "#(" .. inspectValue(k, nil, seen) .. ", " .. inspectValue(v, nil, seen) .. ")"
				return nil
			end)
			printed = "dict.from_list([" .. table.concat(entries, ", ") .. "])"
		elseif gleamKind == "array" then
			local elems: { string } = {}
			for i = 1, value.__gleam_len do
				elems[i] = inspectValue(decodeNil(value.__gleam_items[i]), nil, seen)
			end
			printed = "#(" .. table.concat(elems, ", ") .. ")"
		else
			printed = "//luau(" .. tostring(value) .. ")"
		end
		seen[value] = nil
		return printed
	end

	if head == "list" or isConsCell(value) then
		local elementShape: any = nil
		if head == "list" then
			elementShape = shape[2]
		end
		return inspectList(value, elementShape, seen)
	end

	if seen[value] then
		return "//js(circular reference)"
	end
	seen[value] = true

	local printed: string
	local tag = rawget(value, "gleam_tag")
	if tag ~= nil then
		local variant: any = nil
		if head == "variants" then
			variant = shape[tag + 2]
		end
		if variant ~= nil then
			local variantName: string = variant[1]
			local arity: number = variant[2]
			if arity == 0 then
				printed = variantName
			else
				local fields: { string } = {}
				for i = 1, arity do
					fields[i] = inspectValue(rawget(value, i), variant[i + 2], seen)
				end
				printed = variantName .. "(" .. table.concat(fields, ", ") .. ")"
			end
		else
			local maxIdx = maxPositiveIntegerKey(value)
			if maxIdx == 0 then
				printed = "Variant(" .. tostring(tag) .. ")"
			else
				local fields: { string } = {}
				for i = 1, maxIdx do
					fields[i] = inspectValue(rawget(value, i), nil, seen)
				end
				printed = "Variant(" .. tostring(tag) .. ", " .. table.concat(fields, ", ") .. ")"
			end
		end
	else
		local count: number
		if type(head) == "number" then
			count = head
		else
			count = maxPositiveIntegerKey(value)
		end
		local elems: { string } = {}
		for i = 1, count do
			local elementShape: any = nil
			if type(head) == "number" then
				elementShape = shape[i + 1]
			end
			elems[i] = inspectValue(rawget(value, i), elementShape, seen)
		end
		printed = "#(" .. table.concat(elems, ", ") .. ")"
	end

	seen[value] = nil
	return printed
end

local function inspect(value: any, shape: any): string
	return inspectValue(value, shape, {})
end

-- Dynamic & Decode

local ArrayMeta = {
	__gleam_kind = "array",
	__eq = function(left: any, right: any): boolean
		if rawequal(left, right) then
			return true
		end
		if left.__gleam_len ~= right.__gleam_len then
			return false
		end
		for i = 1, left.__gleam_len do
			if not structuralEqual(decodeNil(left.__gleam_items[i]), decodeNil(right.__gleam_items[i])) then
				return false
			end
		end
		return true
	end,
}

local function listToArray(list: any): any
	local items: { any } = {}
	local count = 0
	local current = list
	while current ~= nil do
		count += 1
		items[count] = encodeNil(rawget(current, "first"))
		current = rawget(current, "rest")
	end
	return setmetatable({ __gleam_items = items, __gleam_len = count }, ArrayMeta)
end

local function classifyDynamic(data: any): string
	if data == nil then
		return "Nil"
	end
	local kind = type(data)
	if kind == "string" then
		return "String"
	end
	if kind == "boolean" then
		return "Bool"
	end
	if kind == "number" then
		if isFiniteInteger(data) then
			return "Int"
		end
		return "Float"
	end
	if kind == "table" then
		local mt = getmetatable(data)
		if mt ~= nil then
			local gleamKind = (mt :: any).__gleam_kind
			if gleamKind == "dict" then
				return "Dict"
			elseif gleamKind == "bit_array" then
				return "BitArray"
			elseif gleamKind == "array" then
				return "Array"
			elseif gleamKind == "utf_codepoint" then
				return "UtfCodepoint"
			end
			return "Table"
		end
		if isConsCell(data) then
			return "List"
		end
		return "Table"
	end
	return string.upper(string.sub(kind, 1, 1)) .. string.sub(kind, 2)
end

local function isNull(data: any): boolean
	return data == nil
end

local function decodeString(data: any): any
	if type(data) == "string" then
		return okResult(data)
	end
	return errorResult("")
end

local function decodeInt(data: any): any
	if type(data) == "number" and isFiniteInteger(data) then
		return okResult(data)
	end
	return errorResult(0)
end

local function decodeFloat(data: any): any
	if type(data) == "number" then
		return okResult(data)
	end
	return errorResult(0.0)
end

local function indexErrorKind(keyIsInt: boolean): string
	if keyIsInt then
		return "Indexable"
	end
	return "Dict"
end

local function decodeIndex(data: any, key: any): any
	local keyIsInt = type(key) == "number" and isFiniteInteger(key)
	if type(data) == "table" then
		local mt = getmetatable(data)
		if mt ~= nil then
			local gleamKind = (mt :: any).__gleam_kind
			if gleamKind == "dict" then
				local res = (mt :: any).__gleam_dict_get(data, key)
				if res.gleam_tag == 0 then
					return okResult(optionSome(res[1]))
				end
				return okResult(OPTION_NONE)
			end
			if gleamKind == "array" then
				if keyIsInt then
					if key >= 0 and key < data.__gleam_len then
						return okResult(optionSome(decodeNil(data.__gleam_items[key + 1])))
					end
					return okResult(OPTION_NONE)
				end
				return errorResult("Dict")
			end
			return errorResult(indexErrorKind(keyIsInt))
		end

		if isConsCell(data) then
			if keyIsInt and key >= 0 and key < 8 then
				local i = 0
				local current: any = data
				while current ~= nil do
					if type(current) ~= "table" or getmetatable(current) ~= nil then
						return errorResult("Indexable")
					end
					if i == key then
						return okResult(optionSome(rawget(current, "first")))
					end
					current = rawget(current, "rest")
					i += 1
				end
				return errorResult("Indexable")
			end
			return errorResult(indexErrorKind(keyIsInt))
		end

		if key ~= nil then
			if keyIsInt and key >= 0 and rawget(data, 0) == nil and rawlen(data) > 0 then
				local shifted = rawget(data, key + 1)
				if shifted ~= nil then
					return okResult(optionSome(shifted))
				end
				return okResult(OPTION_NONE)
			end
			local direct = rawget(data, key)
			if direct ~= nil then
				return okResult(optionSome(direct))
			end
		end
		return okResult(OPTION_NONE)
	end

	return errorResult(indexErrorKind(keyIsInt))
end

local function listDecodeError(data: any, emptyList: any): { any }
	local err = { gleam_tag = 0, "List", classifyDynamic(data), emptyList }
	return { emptyList, { first = err, rest = nil } }
end

local function decodeList(
	data: any,
	decodeItem: (any) -> { any },
	pushPath: ({ any }, string) -> { any },
	startIndex: number,
	emptyList: any
): { any }
	if data == nil then
		return { emptyList, emptyList }
	end
	if type(data) ~= "table" then
		return listDecodeError(data, emptyList)
	end

	local mt = getmetatable(data)
	local idx = startIndex
	if mt ~= nil then
		if (mt :: any).__gleam_kind == "array" then
			local len = data.__gleam_len
			local decoded = table.create(len)
			for i = 1, len do
				local element = decodeNil(data.__gleam_items[i])
				local layer = decodeItem(element)
				local out = layer[1]
				local errors = layer[2]
				if errors ~= nil then
					local pushed = pushPath(layer, intToString(idx))
					return { emptyList, pushed[2] }
				end
				decoded[i] = encodeNil(out)
				idx += 1
			end
			return { encodedArrayToList(decoded, len), emptyList }
		end
		return listDecodeError(data, emptyList)
	end

	if not isConsCell(data) then
		return listDecodeError(data, emptyList)
	end

	local decoded: { any } = {}
	local count = 0
	local current: any = data
	while current ~= nil do
		if type(current) ~= "table" or getmetatable(current) ~= nil then
			return listDecodeError(data, emptyList)
		end
		local element = rawget(current, "first")
		local layer = decodeItem(element)
		local out = layer[1]
		local errors = layer[2]
		if errors ~= nil then
			local pushed = pushPath(layer, intToString(idx))
			return { emptyList, pushed[2] }
		end
		count += 1
		decoded[count] = encodeNil(out)
		idx += 1
		current = rawget(current, "rest")
	end
	return { encodedArrayToList(decoded, count), emptyList }
end

local function decodeBitArray(data: any): any
	if type(data) == "table" then
		local mt = getmetatable(data)
		if mt ~= nil and (mt :: any).__gleam_kind == "bit_array" then
			return okResult(data)
		end
	elseif type(data) == "buffer" then
		return okResult(setmetatable({
			buf = data,
			bit_size = buffer.len(data) * 8,
			bit_offset = 0,
		}, BitArrayMeta))
	end
	return errorResult(EMPTY_BIT_ARRAY)
end

local function decodeDict(data: any): any
	if type(data) ~= "table" then
		return ERROR_NIL
	end
	local mt = getmetatable(data)
	if mt ~= nil then
		if (mt :: any).__gleam_kind == "dict" then
			return okResult(data)
		end
		return ERROR_NIL
	end
	if rawget(data, "gleam_tag") ~= nil or isConsCell(data) then
		return ERROR_NIL
	end
	local entries: { { key: any, value: any } } = {}
	local count = 0
	for k, v in next, data do
		count += 1
		entries[count] = { key = k, value = v }
	end
	return okResult({ __gleam_plain_dict_entries = entries })
end

return {
	identity = identity,
	-- Int
	parse_int = parseInt,
	int_from_base_string = intFromBaseString,
	to_string = intToString,
	int_to_base_string = intToBaseString,
	bitwise_and = bitwiseAnd,
	bitwise_not = bitwiseNot,
	bitwise_or = bitwiseOr,
	bitwise_exclusive_or = bitwiseExclusiveOr,
	bitwise_shift_left = bitwiseShiftLeft,
	bitwise_shift_right = bitwiseShiftRight,
	-- Float
	parse_float = parseFloat,
	float_to_string = floatToString,
	ceiling = floatCeiling,
	floor = floatFloor,
	round = floatRound,
	truncate = floatTruncate,
	power = floatPower,
	random_uniform = randomUniform,
	log = floatLog,
	exp = floatExp,
	-- String & UtfCodepoint
	string_length = stringLength,
	lowercase = lowercase,
	uppercase = uppercase,
	less_than = lessThan,
	string_grapheme_slice = stringGraphemeSlice,
	string_byte_slice = stringByteSlice,
	crop_string = cropString,
	contains_string = containsString,
	starts_with = startsWith,
	ends_with = endsWith,
	split_once = splitOnce,
	trim_start = trimStart,
	trim_end = trimEnd,
	pop_grapheme = popGrapheme,
	graphemes = graphemes,
	codepoint = codepoint,
	string_to_codepoint_integer_list = stringToCodepointIntegerList,
	utf_codepoint_list_to_string = utfCodepointListToString,
	utf_codepoint_to_int = utfCodepointToInt,
	inspect = inspect,
	byte_size = byteSize,
	string_remove_prefix = stringRemovePrefix,
	string_remove_suffix = stringRemoveSuffix,
	-- StringTree
	add = stringAdd,
	concat = stringConcat,
	length = byteSize,
	split = stringSplit,
	string_replace = stringReplace,
	-- URI
	pop_codeunit = popCodeunit,
	string_codeunit_slice = stringCodeunitSlice,
	parse_query = parseQuery,
	percent_encode = percentEncode,
	percent_decode = percentDecode,
	-- IO
	print = ioPrint,
	print_error = ioPrintError,
	console_log = ioPrint,
	console_error = ioPrintError,
	-- BitArray
	bit_array_from_string = bitArrayFromString,
	bit_array_bit_size = bitArrayBitSize,
	bit_array_byte_size = bitArrayByteSize,
	bit_array_slice = bitArraySlice,
	bit_array_to_string = bitArrayToString,
	bit_array_concat = bitArrayConcat,
	base64_encode = base64Encode,
	base64_decode = base64Decode,
	base16_encode = base16Encode,
	base16_decode = base16Decode,
	bit_array_to_int_and_size = bitArrayToIntAndSize,
	bit_array_starts_with = bitArrayStartsWith,
	-- Dynamic & Decode
	classify_dynamic = classifyDynamic,
	list_to_array = listToArray,
	is_null = isNull,
	index = decodeIndex,
	string = decodeString,
	int = decodeInt,
	float = decodeFloat,
	list = decodeList,
	dict = decodeDict,
	bit_array = decodeBitArray,
}
