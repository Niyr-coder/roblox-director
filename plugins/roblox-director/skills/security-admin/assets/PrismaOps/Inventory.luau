--!strict
-- Server domain. An item definition and an owned copy have different identities.
export type Pet = { uid: string, kind: string, locked: boolean }
export type Bag = { light: number, serial: number, pets: { [string]: Pet }, equipped: string }
local I = { cap = 12, stack = 999, cost = 3 }
function I.new(): Bag
	return { light = 0, serial = 0, pets = {}, equipped = "" }
end
function I.nat(n: unknown, max: number): boolean
	return type(n) == "number" and n >= 0 and n <= max and n % 1 == 0
end
function I.count(b: Bag): number
	local n = 0
	for _ in b.pets do
		n += 1
	end
	return n
end
function I.valid(b: Bag): boolean
	if
		type(b) ~= "table"
		or not I.nat(b.light, I.stack)
		or not I.nat(b.serial, 1e9)
		or type(b.pets) ~= "table"
		or type(b.equipped) ~= "string"
	then
		return false
	end
	local count = 0
	for id, p in b.pets do
		if
			type(id) ~= "string"
			or #id > 11
			or type(p) ~= "table"
			or p.uid ~= id
			or p.kind ~= "lumen"
			or type(p.locked) ~= "boolean"
		then
			return false
		end
		local n = tonumber(string.sub(id, 2))
		if not n or not I.nat(n, b.serial) or n == 0 or id ~= "p" .. tostring(n) then
			return false
		end
		count += 1
		if count > I.cap then
			return false
		end
	end
	return b.equipped == "" or b.pets[b.equipped] ~= nil
end
function I.change(old: Bag, verb: string, id: string, amount: number): (Bag?, string)
	if not I.valid(old) then
		return nil, "corrupt"
	end
	local b = table.clone(old)
	b.pets = table.clone(old.pets)
	if verb == "deposit" then
		if not I.nat(amount, I.stack) or amount == 0 or b.light + amount > I.stack then
			return nil, "stack"
		end
		b.light += amount
	elseif verb == "craft" then
		if b.light < I.cost then
			return nil, "materials"
		end
		if I.count(b) >= I.cap or b.serial >= 1e9 then
			return nil, "full"
		end
		b.light -= I.cost
		b.serial += 1
		local uid = "p" .. tostring(b.serial)
		b.pets[uid] = { uid = uid, kind = "lumen", locked = false }
	elseif verb == "clear" then
		b.equipped = ""
	else
		local pet = b.pets[id]
		if not pet then
			return nil, "missing"
		end
		if verb == "equip" then
			b.equipped = id
		elseif verb == "protect" or verb == "unprotect" then
			local copy = table.clone(pet)
			copy.locked = verb == "protect"
			b.pets[id] = copy
		elseif verb == "recycle" then
			if pet.locked or id == b.equipped then
				return nil, "protected"
			end
			if b.light == I.stack then
				return nil, "stack"
			end
			b.pets[id] = nil
			b.light += 1
		else
			return nil, "verb"
		end
	end
	assert(I.valid(b))
	return b, "ok"
end
return table.freeze(I)
