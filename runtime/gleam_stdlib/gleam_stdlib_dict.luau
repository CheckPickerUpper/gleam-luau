--!strict

-- Persistent CHAMP hash-array mapped trie for gleam/dict.

local BITS = 5
local MASK = 31
local MAX_GENERATION = 9007199254740991

local NIL_SENTINEL: any = {}
local NO_ELEMENT: any = {}
local ERROR_NIL = { gleam_tag = 1 }

local referenceHashes: { [any]: number } = setmetatable({}, { __mode = "k" }) :: any
local nextReferenceUid = 0
local nextGenerationId = 0

type Node = {
	generation: number,
	datamap: number,
	nodemap: number,
	data: { any },
}

type Dict = {
	size: number,
	root: Node,
}

type TransientDict = {
	generation: number,
	root: Node,
	size: number,
	dict: Dict,
}

local function encodeValue(value: any): any
	if value == nil then
		return NIL_SENTINEL
	end
	return value
end

local function decodeValue(value: any): any
	if rawequal(value, NIL_SENTINEL) then
		return nil
	end
	return value
end

local function okResult(value: any): any
	return { gleam_tag = 0, value }
end

local function allocateGeneration(): number
	if nextGenerationId < MAX_GENERATION then
		nextGenerationId += 1
		return nextGenerationId
	end
	return 0
end

local function imul32(a: number, b: number): number
	local ah = bit32.rshift(a, 16)
	local al = bit32.band(a, 0xFFFF)
	return bit32.band(al * b + bit32.lshift(bit32.band(ah * b, 0xFFFF), 16), 0xFFFFFFFF)
end

local function popcount(n: number): number
	n = n - bit32.band(bit32.rshift(n, 1), 0x55555555)
	n = bit32.band(n, 0x33333333) + bit32.band(bit32.rshift(n, 2), 0x33333333)
	n = bit32.band(n + bit32.rshift(n, 4), 0x0F0F0F0F)
	n = n + bit32.rshift(n, 8)
	n = n + bit32.rshift(n, 16)
	return bit32.band(n, 0x3F)
end

local function bitmapIndex(bitmap: number, bit: number): number
	return popcount(bit32.band(bitmap, bit - 1))
end

local function hashBit(hash: number, shift: number): number
	return bit32.lshift(1, bit32.band(bit32.rshift(hash, shift), MASK))
end

local function hashMerge(a: number, b: number): number
	local mixed = bit32.band(b + 0x9E3779B9 + bit32.lshift(a, 6) + bit32.rshift(a, 2), 0xFFFFFFFF)
	return bit32.bxor(a, mixed)
end

local function hashByReference(value: any): number
	local known = referenceHashes[value]
	if known ~= nil then
		return known
	end
	local uid = nextReferenceUid
	nextReferenceUid += 1
	if nextReferenceUid >= 0x7FFFFFFF then
		nextReferenceUid = 0
	end
	referenceHashes[value] = uid
	return uid
end

local function hashString(str: string): number
	local hash = 0
	local len = #str
	for i = 1, len do
		hash = bit32.band(hash * 31 + string.byte(str, i), 0xFFFFFFFF)
	end
	return hash
end

local function hashNumber(n: number): number
	if n == 0 then
		return 0x27D4EB2D
	end
	if n ~= n then
		return 0x7FC00000
	end
	if n == math.huge then
		return 0x7F800000
	end
	if n == -math.huge then
		return 0xFF800000
	end
	local sign = 0
	local absVal = n
	if n < 0 then
		sign = 1
		absVal = -n
	end
	local mantissa, exponent = math.frexp(absVal)
	local scaled = mantissa * 4294967296
	local hi = math.floor(scaled)
	local lo = math.floor((scaled - hi) * 4294967296)
	local mixed = imul32(0x45D9F3B, bit32.bxor(bit32.rshift(hi, 16), hi))
	local expBits = (exponent * 2 + sign) % 4294967296
	return hashMerge(bit32.bxor(mixed, lo), expBits)
end

local getHash: (value: any) -> number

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

local function bitArrayByteAt(buf: buffer, bufLen: number, baseOffset: number, index: number): number
	local absBit = baseOffset + index * 8
	local byteIdx = math.floor(absBit / 8)
	local bitOff = absBit % 8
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

local function hashBitArray(bits: { buf: buffer, bit_size: number, bit_offset: number }): number
	local bitSize = bits.bit_size
	local h = hashNumber(bitSize)
	local wholeBytes = math.floor(bitSize / 8)
	local buf = bits.buf
	local bufLen = buffer.len(buf)
	local baseOffset = bits.bit_offset
	for i = 0, wholeBytes - 1 do
		local b = bitArrayByteAt(buf, bufLen, baseOffset, i)
		h = bit32.band(h * 31 + b, 0xFFFFFFFF)
	end
	local trailing = bitSize % 8
	if trailing ~= 0 then
		local b = bitArrayByteAt(buf, bufLen, baseOffset, wholeBytes)
		local masked = bit32.rshift(b, 8 - trailing)
		h = bit32.band(h * 31 + masked, 0xFFFFFFFF)
	end
	return h
end

local function hashTable(tbl: { [any]: any }): number
	local mt = getmetatable(tbl :: any)
	if mt ~= nil then
		if (mt :: any).__gleam_kind == "bit_array" then
			return hashBitArray(tbl :: any)
		end
		if type((mt :: any).__gleam_hash) == "function" then
			return (mt :: any).__gleam_hash(tbl)
		end
	end
	if mt == nil and isConsCell(tbl) then
		local h = 0
		local current: any = tbl
		while type(current) == "table" and isConsCell(current) do
			h = bit32.band(h * 31 + getHash(rawget(current, "first")), 0xFFFFFFFF)
			current = rawget(current, "rest")
		end
		if current ~= nil then
			h = bit32.band(h * 31 + getHash(current), 0xFFFFFFFF)
		end
		return h
	end
	local h = 0
	for k, v in next, tbl do
		h = bit32.band(h + hashMerge(getHash(v), getHash(k)), 0xFFFFFFFF)
	end
	return h
end

getHash = function(value: any): number
	if value == nil then
		return 0x42108422
	end
	if value == true then
		return 0x42108421
	end
	if value == false then
		return 0x42108420
	end
	local kind = type(value)
	if kind == "number" then
		return hashNumber(value)
	elseif kind == "string" then
		return hashString(value)
	elseif kind == "table" then
		return hashTable(value)
	else
		return hashByReference(value)
	end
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

local function overflowEntriesEqual(leftData: { any }, rightData: { any }): boolean
	local len = #leftData
	for i = 1, len, 2 do
		local leftKey = decodeValue(leftData[i])
		local leftVal = decodeValue(leftData[i + 1])
		local matched = false
		for j = 1, len, 2 do
			if structuralEqual(leftKey, decodeValue(rightData[j])) then
				if not structuralEqual(leftVal, decodeValue(rightData[j + 1])) then
					return false
				end
				matched = true
				break
			end
		end
		if not matched then
			return false
		end
	end
	return true
end

local function champNodesEqual(left: Node, right: Node): boolean
	if rawequal(left, right) then
		return true
	end
	if left.datamap ~= right.datamap or left.nodemap ~= right.nodemap then
		return false
	end
	local leftData = left.data
	local rightData = right.data
	local len = #leftData
	if len ~= #rightData then
		return false
	end
	if left.datamap == 0 and left.nodemap == 0 then
		return overflowEntriesEqual(leftData, rightData)
	end
	local edgesStart = len - popcount(left.nodemap)
	for i = 1, edgesStart, 2 do
		if
			not structuralEqual(decodeValue(leftData[i]), decodeValue(rightData[i]))
			or not structuralEqual(decodeValue(leftData[i + 1]), decodeValue(rightData[i + 1]))
		then
			return false
		end
	end
	for i = edgesStart + 1, len do
		if not champNodesEqual(leftData[i], rightData[i]) then
			return false
		end
	end
	return true
end

local function hashNode(node: Node): number
	local data = node.data
	local len = #data
	local edgesStart = len - popcount(node.nodemap)
	local hash = 0
	for i = 1, edgesStart, 2 do
		local keyHash = getHash(decodeValue(data[i]))
		local valHash = getHash(decodeValue(data[i + 1]))
		hash = bit32.band(hash + hashMerge(valHash, keyHash), 0xFFFFFFFF)
	end
	for i = edgesStart + 1, len do
		hash = bit32.band(hash + hashNode(data[i]), 0xFFFFFFFF)
	end
	return hash
end

local function newNode(generation: number, datamap: number, nodemap: number, data: { any }): Node
	return {
		generation = generation,
		datamap = datamap,
		nodemap = nodemap,
		data = data,
	}
end

local function copyNode(node: Node, generation: number): Node
	if generation ~= 0 and node.generation == generation then
		return node
	end
	return newNode(generation, node.datamap, node.nodemap, table.clone(node.data))
end

local function copyAndSet(node: Node, generation: number, idx: number, val: any): Node
	if rawequal(node.data[idx], val) then
		return node
	end
	local copied = copyNode(node, generation)
	copied.data[idx] = val
	return copied
end

local function copyAndInsertPair(
	node: Node,
	generation: number,
	bit: number,
	dataIdx: number,
	encKey: any,
	encVal: any
): Node
	local data = node.data
	local len = #data
	local newData = table.create(len + 2)
	local writeIndex = 1
	for readIndex = 1, dataIdx - 1 do
		newData[writeIndex] = data[readIndex]
		writeIndex += 1
	end
	newData[writeIndex] = encKey
	writeIndex += 1
	newData[writeIndex] = encVal
	writeIndex += 1
	for readIndex = dataIdx, len do
		newData[writeIndex] = data[readIndex]
		writeIndex += 1
	end
	return newNode(generation, bit32.bor(node.datamap, bit), node.nodemap, newData)
end

local function copyAndRemovePair(node: Node, generation: number, bit: number, dataIdx: number): Node
	local copied = copyNode(node, generation)
	local data = copied.data
	local len = #data
	for readIndex = dataIdx + 2, len do
		data[readIndex - 2] = data[readIndex]
	end
	data[len] = nil
	data[len - 1] = nil
	copied.datamap = bit32.bxor(copied.datamap, bit)
	return copied
end

local emptyNode: Node = newNode(0, 0, 0, {})

local DictMeta: any
local dictFold: (dict: any, state: any, fun: (any, any, any) -> any) -> any
local dictGet: (dict: Dict, key: any) -> any
local dictSize: (dict: Dict) -> number

local function newDict(count: number, root: Node): Dict
	return setmetatable({ size = count, root = root }, DictMeta) :: any
end

local function lookup(node: Node, key: any, hash: number): any
	local shift = 0
	while shift < 32 do
		local data = node.data
		local bit = hashBit(hash, shift)
		if bit32.band(node.nodemap, bit) ~= 0 then
			node = data[#data - bitmapIndex(node.nodemap, bit)]
		elseif bit32.band(node.datamap, bit) ~= 0 then
			local dataIdx = bitmapIndex(node.datamap, bit) * 2 + 1
			if structuralEqual(key, decodeValue(data[dataIdx])) then
				return data[dataIdx + 1]
			end
			return NO_ELEMENT
		else
			return NO_ELEMENT
		end
		shift += BITS
	end

	local overflow = node.data
	local len = #overflow
	for i = 1, len, 2 do
		if structuralEqual(key, decodeValue(overflow[i])) then
			return overflow[i + 1]
		end
	end
	return NO_ELEMENT
end

local function insertIntoNode(
	transient: { generation: number, size: number },
	node: Node,
	key: any,
	encKey: any,
	encVal: any,
	hash: number,
	shift: number
): Node
	local data = node.data
	local generation = transient.generation

	if shift >= 32 then
		local len = #data
		for i = 1, len, 2 do
			if structuralEqual(key, decodeValue(data[i])) then
				return copyAndSet(node, generation, i + 1, encVal)
			end
		end
		transient.size += 1
		return copyAndInsertPair(node, generation, 0, len + 1, encKey, encVal)
	end

	local bit = hashBit(hash, shift)

	if bit32.band(node.nodemap, bit) ~= 0 then
		local nodeIdx = #data - bitmapIndex(node.nodemap, bit)
		local child = insertIntoNode(transient, data[nodeIdx], key, encKey, encVal, hash, shift + BITS)
		return copyAndSet(node, generation, nodeIdx, child)
	end

	local dataIdx = bitmapIndex(node.datamap, bit) * 2 + 1
	if bit32.band(node.datamap, bit) == 0 then
		transient.size += 1
		return copyAndInsertPair(node, generation, bit, dataIdx, encKey, encVal)
	end

	if structuralEqual(key, decodeValue(data[dataIdx])) then
		return copyAndSet(node, generation, dataIdx + 1, encVal)
	end

	-- Hash prefix collision: push both entries down into a child node.
	local childShift = shift + BITS
	local child = insertIntoNode(transient, emptyNode, key, encKey, encVal, hash, childShift)
	local existingEncKey = data[dataIdx]
	local existingEncVal = data[dataIdx + 1]
	local existingKey = decodeValue(existingEncKey)
	local existingHash = getHash(existingKey)
	child = insertIntoNode(transient, child, existingKey, existingEncKey, existingEncVal, existingHash, childShift)
	transient.size -= 1

	local len = #data
	local nodePos = len - bitmapIndex(node.nodemap, bit)
	local newData = table.create(len - 1)
	local writeIndex = 1
	for readIndex = 1, dataIdx - 1 do
		newData[writeIndex] = data[readIndex]
		writeIndex += 1
	end
	for readIndex = dataIdx + 2, nodePos do
		newData[writeIndex] = data[readIndex]
		writeIndex += 1
	end
	newData[writeIndex] = child
	writeIndex += 1
	for readIndex = nodePos + 1, len do
		newData[writeIndex] = data[readIndex]
		writeIndex += 1
	end

	return newNode(generation, bit32.bxor(node.datamap, bit), bit32.bor(node.nodemap, bit), newData)
end

local function deleteFromNode(
	transient: { generation: number, size: number },
	node: Node,
	key: any,
	hash: number,
	shift: number
): Node
	local data = node.data
	local generation = transient.generation

	if shift >= 32 then
		local len = #data
		for i = 1, len, 2 do
			if structuralEqual(key, decodeValue(data[i])) then
				transient.size -= 1
				return copyAndRemovePair(node, generation, 0, i)
			end
		end
		return node
	end

	local bit = hashBit(hash, shift)
	local dataIdx = bitmapIndex(node.datamap, bit) * 2 + 1

	if bit32.band(node.nodemap, bit) ~= 0 then
		local len = #data
		local nodeIdx = len - bitmapIndex(node.nodemap, bit)
		local prevChild = data[nodeIdx]
		local sizeBefore = transient.size
		local child = deleteFromNode(transient, prevChild, key, hash, shift + BITS)
		if transient.size == sizeBefore then
			return node
		end
		if child.nodemap ~= 0 or #child.data > 2 then
			return copyAndSet(node, generation, nodeIdx, child)
		end

		-- Pull up the single remaining pair to keep CHAMP representation canonical.
		local newData = table.create(len + 1)
		local writeIndex = 1
		for readIndex = 1, dataIdx - 1 do
			newData[writeIndex] = data[readIndex]
			writeIndex += 1
		end
		newData[writeIndex] = child.data[1]
		writeIndex += 1
		newData[writeIndex] = child.data[2]
		writeIndex += 1
		for readIndex = dataIdx, nodeIdx - 1 do
			newData[writeIndex] = data[readIndex]
			writeIndex += 1
		end
		for readIndex = nodeIdx + 1, len do
			newData[writeIndex] = data[readIndex]
			writeIndex += 1
		end
		return newNode(generation, bit32.bor(node.datamap, bit), bit32.bxor(node.nodemap, bit), newData)
	end

	if bit32.band(node.datamap, bit) == 0 or not structuralEqual(key, decodeValue(data[dataIdx])) then
		return node
	end

	transient.size -= 1
	return copyAndRemovePair(node, generation, bit, dataIdx)
end

dictSize = function(dict: Dict): number
	return dict.size
end

dictGet = function(dict: Dict, key: any): any
	local found = lookup(dict.root, key, getHash(key))
	if rawequal(found, NO_ELEMENT) then
		return ERROR_NIL
	end
	return okResult(decodeValue(found))
end

local function dictHas(dict: Dict, key: any): boolean
	return not rawequal(lookup(dict.root, key, getHash(key)), NO_ELEMENT)
end

local function dictToTransient(dict: Dict): TransientDict
	return {
		generation = allocateGeneration(),
		root = dict.root,
		size = dict.size,
		dict = dict,
	}
end

local function dictFromTransient(transient: TransientDict): Dict
	if rawequal(transient.root, transient.dict.root) then
		return transient.dict
	end
	return newDict(transient.size, transient.root)
end

local function dictInsert(dict: Dict, key: any, value: any): Dict
	local state = {
		generation = allocateGeneration(),
		size = dict.size,
	}
	local hash = getHash(key)
	local root = insertIntoNode(state, dict.root, key, encodeValue(key), encodeValue(value), hash, 0)
	if rawequal(root, dict.root) then
		return dict
	end
	return newDict(state.size, root)
end

local function dictDestructiveTransientInsert(key: any, value: any, transient: TransientDict): TransientDict
	local hash = getHash(key)
	transient.root = insertIntoNode(transient, transient.root, key, encodeValue(key), encodeValue(value), hash, 0)
	return transient
end

local function dictDestructiveTransientDelete(key: any, transient: TransientDict): TransientDict
	local hash = getHash(key)
	transient.root = deleteFromNode(transient, transient.root, key, hash, 0)
	return transient
end

local function dictDestructiveTransientUpdateWith(
	key: any,
	fun: (any) -> any,
	value: any,
	transient: TransientDict
): TransientDict
	local hash = getHash(key)
	local existing = lookup(transient.root, key, hash)
	local nextValue = value
	if not rawequal(existing, NO_ELEMENT) then
		nextValue = fun(decodeValue(existing))
	end
	transient.root = insertIntoNode(transient, transient.root, key, encodeValue(key), encodeValue(nextValue), hash, 0)
	return transient
end

local function dictMap(dict: Dict, fun: (any, any) -> any): Dict
	if dict.size == 0 then
		return dict
	end
	local generation = allocateGeneration()
	local root = copyNode(dict.root, generation)
	local stack: { Node } = { root }
	local top = 1

	while top > 0 do
		local node = stack[top]
		stack[top] = nil :: any
		top -= 1

		local data = node.data
		local len = #data
		local edgesStart = len - popcount(node.nodemap)
		for i = 1, edgesStart, 2 do
			local key = decodeValue(data[i])
			local value = decodeValue(data[i + 1])
			data[i + 1] = encodeValue(fun(key, value))
		end
		for i = edgesStart + 1, len do
			local child = copyNode(data[i], generation)
			data[i] = child
			top += 1
			stack[top] = child
		end
	end

	return newDict(dict.size, root)
end

dictFold = function(dict: any, state: any, fun: (any, any, any) -> any): any
	if dict.__gleam_plain_dict_entries ~= nil then
		for _, entry in dict.__gleam_plain_dict_entries do
			state = fun(state, entry.key, entry.value)
		end
		return state
	end

	local stack: { Node } = { dict.root }
	local top = 1

	while top > 0 do
		local node = stack[top]
		stack[top] = nil :: any
		top -= 1

		local data = node.data
		local len = #data
		local edgesStart = len - popcount(node.nodemap)
		for i = 1, edgesStart, 2 do
			state = fun(state, decodeValue(data[i]), decodeValue(data[i + 1]))
		end
		for i = edgesStart + 1, len do
			top += 1
			stack[top] = data[i]
		end
	end

	return state
end

DictMeta = {
	__gleam_kind = "dict",
	__gleam_dict_fold = dictFold,
	__gleam_dict_get = dictGet,
	__gleam_dict_size = dictSize,
	__gleam_hash = function(dict: Dict): number
		return hashNode(dict.root)
	end,
	__eq = function(left: Dict, right: Dict): boolean
		if rawequal(left, right) then
			return true
		end
		if left.size ~= right.size then
			return false
		end
		return champNodesEqual(left.root, right.root)
	end,
}

local emptyDict: Dict = newDict(0, emptyNode)

local function dictMake(): Dict
	return emptyDict
end

return {
	make = dictMake,
	size = dictSize,
	has = dictHas,
	get = dictGet,
	insert = dictInsert,
	map = dictMap,
	fold = dictFold,
	toTransient = dictToTransient,
	fromTransient = dictFromTransient,
	destructiveTransientInsert = dictDestructiveTransientInsert,
	destructiveTransientDelete = dictDestructiveTransientDelete,
	destructiveTransientUpdateWith = dictDestructiveTransientUpdateWith,
}
