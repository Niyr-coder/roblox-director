local P = require("./Profile")
local I = require("./Inventory")
local function step(raw, kind, owner, base, id, n, t)
	return P.apply(
		I,
		raw,
		{ owner = owner or "A", kind = kind, base = base or 0, id = id or "", amount = n or 0 },
		t or 1
	)
end
local function reject(code, raw, ...)
	local value, err = step(raw, ...)
	assert(not value and err == code, err)
end
reject("schema", { schema = 7 }, "open")
reject("missingProfile", nil, "craft")
reject("legacy", { schema = 1, lights = 5, extra = true }, "open")
local d = assert(step({ schema = 1, lights = 42 }, "open"))
assert(d.bag.light == 42 and d.schema == 2)
local broken = table.clone(d)
broken.bag = I.new()
broken.bag.equipped = "ghost"
reject("corrupt", broken, "open")
reject("busy", d, "open", "B")
local b = assert(step(d, "open", "B", 0, "", 0, 121))
reject("lost", b, "release", "A", 0, "", 0, 122)
reject("lost", d, "renew", "A", 0, "", 0, 121)
for j = 1, 12 do
	local nextDoc = assert(step(d, "craft", "A", j - 1))
	assert(nextDoc.bag.light == d.bag.light - 3)
	local again, reason = step(nextDoc, "craft", "A", j - 1)
	assert(again.rev == j and I.count(again.bag) == j and reason == "replayed")
	d = nextDoc
end
reject("full", d, "craft", "A", 12)
reject("revision", d, "deposit", "A", 11, "", 1)
reject("stack", d, "deposit", "A", 12, "", 0 / 0)
reject("stack", d, "deposit", "A", 12, "", 999)
reject("missing", d, "equip", "A", 12, "p99")
local old = d
d = assert(step(d, "protect", "A", 12, "p1"))
assert(not old.bag.pets.p1.locked)
reject("protected", d, "recycle", "A", 13, "p1")
d = assert(step(d, "equip", "A", 13, "p2"))
reject("protected", d, "recycle", "A", 14, "p2")
d = assert(step(d, "recycle", "A", 14, "p3"))
assert(d.bag.light == 7 and not d.bag.pets.p3)
d = assert(step(d, "craft", "A", 15))
assert(d.bag.pets.p13 and I.valid(d.bag))
for j = 1, 1000 do
	local profile = assert(step(nil, "open"))
	for i = 1, 10 do
		profile = assert(step(profile, "deposit", "A", profile.rev, "", 3))
		local before = profile.rev
		profile = assert(step(profile, "craft", "A", before))
		profile = assert(step(profile, "craft", "A", before))
	end
	assert(profile.rev == 20 and profile.bag.light == 0 and I.count(profile.bag) == 10)
end
print(
	"Migration, lease expiry, takeover, stale writers, capacity, stack, protection, next ID and 1000 isolated profiles OK"
)
