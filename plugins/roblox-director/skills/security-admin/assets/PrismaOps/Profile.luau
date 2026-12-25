--!strict
-- Dedicated key format. Transform is synchronous and may be invoked repeatedly.
local P = { ttl = 120 }
export type Op = { kind: string, owner: string, base: number, id: string, amount: number }
type Inventory = {
	new: () -> any,
	valid: (any) -> boolean,
	nat: (unknown, number) -> boolean,
	change: (any, string, string, number) -> (any?, string),
}
local function load(I: Inventory, raw: any): (any?, string)
	if raw == nil then
		return { schema = 2, rev = 0, bag = I.new(), owner = "", expires = 0, last = "" }, "ok"
	end
	if type(raw) ~= "table" then
		return nil, "corrupt"
	end
	if raw.schema == 1 then
		if not I.nat(raw.lights, 999) then
			return nil, "legacy"
		end
		for key in raw do
			if key ~= "schema" and key ~= "lights" then
				return nil, "legacy"
			end
		end
		local bag = I.new()
		bag.light = raw.lights
		return { schema = 2, rev = 0, bag = bag, owner = "", expires = 0, last = "" }, "ok"
	end
	if raw.schema ~= 2 then
		return nil, "schema"
	end
	if
		not I.valid(raw.bag)
		or not I.nat(raw.rev, 1e12)
		or not I.nat(raw.expires, 1e12)
		or type(raw.owner) ~= "string"
		or type(raw.last) ~= "string"
	then
		return nil, "corrupt"
	end
	return table.clone(raw), "ok"
end
function P.apply(I: Inventory, raw: any, op: Op, now: number): (any?, string)
	if op.owner == "" or not I.nat(now, 1e12 - P.ttl) then
		return nil, "argument"
	end
	if raw == nil and op.kind ~= "open" then
		return nil, "missingProfile"
	end
	local d, err = load(I, raw)
	if not d then
		return nil, err
	end
	if op.kind == "open" then
		if d.owner ~= op.owner and d.owner ~= "" and d.expires > now then
			return nil, "busy"
		end
		d.owner = op.owner
		d.expires = now + P.ttl
		return d, "ok"
	end
	if d.owner ~= op.owner or d.expires <= now then
		return nil, "lost"
	end
	if op.kind == "release" then
		d.owner = ""
		d.expires = 0
		return d, "ok"
	end
	d.expires = now + P.ttl
	if op.kind == "renew" then
		return d, "ok"
	end
	if not I.nat(op.base, 1e12 - 1) then
		return nil, "revision"
	end
	local tag = op.kind .. ":" .. op.id .. ":" .. tostring(op.amount)
	if d.rev == op.base + 1 and d.last == tag then
		return d, "replayed"
	end
	if d.rev ~= op.base then
		return nil, "revision"
	end
	local bag, reason = I.change(d.bag, op.kind, op.id, op.amount)
	if not bag then
		return nil, reason
	end
	d.bag = bag
	d.rev += 1
	d.last = tag
	return d, "ok"
end
return table.freeze(P)
