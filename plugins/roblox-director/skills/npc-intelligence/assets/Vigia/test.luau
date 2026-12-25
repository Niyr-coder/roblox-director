local B = require("./Brain")
local C = require("./Combat")
local function see(id, d, visible)
	return { id = id, distance = d, visible = visible ~= false }
end
local m = B.new()
assert(B.think(m, 0, 100, { see(1, 4, false) }) == "Patrol")
assert(B.think(m, 1, 100, { see(3, 18), see(2, 18) }) == "Chase" and m.id == 2)
assert(B.think(m, 2, 100, { see(3, 15), see(2, 18) }) == "Chase" and m.id == 2)
assert(B.think(m, 3, 100, { see(3, 12), see(2, 18) }) == "Chase" and m.id == 3)
assert(B.think(m, 5.99, 100, {}) == "Search")
assert(B.think(m, 6, 100, {}) == "Patrol" and not m.id)
assert(B.think(m, 7, 50, { see(4, 7) }) == "Windup" and m.phase == 2)
assert(B.think(m, 7.64, 50, { see(1, 1) }) == "Windup" and m.id == 4)
assert(B.think(m, 7.66, 50, {}) == "Strike")
assert(B.think(m, 7.66, 50, {}) == "Recover")
assert(B.think(m, 10, 10, { see(3, 3) }) == "Windup")
assert(B.think(m, 11, 0, {}) == "Down" and not m.id)
assert(B.pet(9, true, true) == "Follow" and B.pet(8, true, true) == "Cover" and B.pet(4, false, true) == "Wait")
assert(
	B.routeValid(1, 1, 2, 8)
		and not B.routeValid(1, 2, 0, 0)
		and not B.routeValid(1, 1, 2.1, 0)
		and not B.routeValid(1, 1, 0, 9)
)
local s = C.new(0)
for _, v in { 0, -1, 1.5, 0 / 0, math.huge, "1", {} } do
	assert(not C.accept(C.new(0), 0, v, "Cut"))
end
assert(not C.accept(s, 0, 1, "Unknown"))
assert(C.accept(s, 0, 1, "Guard"))
assert(not C.accept(s, 0, 2, "Cut") and not C.accept(s, 2, 2, "Cut"))
local function dmg(t, d, clear, pet, expected, reason)
	local n, r = C.incoming(s, t, d, clear, pet, 2)
	assert(n == expected and r == reason)
end
dmg(0.79, 9, true, true, 0, "Guard")
dmg(0.8, 9, true, true, 0, "Cover")
dmg(1, 9, true, true, 24, "Hit")
dmg(2, 9, false, true, 0, "Miss")
dmg(7.8, 9.01, true, true, 0, "Miss")
dmg(7.8, 8, true, true, 0, "Cover")
assert(C.hit("Cut", 10, 0.35, true) == 26 and C.hit("Cut", 10.1, 1, true) == 0)
assert(C.hit("Ray", 40, 0.8, true) == 14 and C.hit("Ray", 5, 0.79, true) == 0 and C.hit("Ray", 5, 1, false) == 0)
assert(C.sweep(0, 0, 0, 0, 1) == 0 and C.sweep(2, 0, 0, 0, 1) == nil)
assert(C.sweep(-10, 0, 20, 0, 1) == 0.45 and C.sweep(-4, 1, 8, 0, 1) == 0.5)
assert(C.sweep(4, 1, 8, 0, 1) == nil and C.sweep(-10, 2, 20, 0, 1) == nil)
local count = 0
local swarm = {}
for i = 1, 200 do
	swarm[i] = B.new()
end
for step = 1, 500 do
	for i, brain in swarm do
		local hp = if step < 250 then 100 else 45
		if B.think(brain, step / 10, hp, { see(i, 5) }) == "Strike" then
			count += 1
		end
	end
end
assert(count > 0 and count % 200 == 0)
local accepted = 0
for i = 1, 10000 do
	local a = C.new(0)
	for _, r in { { 0, 1 }, { 0, 1 }, { 0.1, 2 }, { 0.55, 3 } } do
		if C.accept(a, r[1], r[2], "Cut") then
			accepted += 1
		end
	end
end
assert(accepted == 20000)
local b = C.new(0)
for i = 1, 10 do
	C.accept(b, 0, i, "Cut")
end
assert(b.credit == 0 and b.seq == 6 and C.accept(b, 1, 11, "Cut"))
print(
	"100000 synthetic decisions,",
	count,
	"strikes. 40000 requests,",
	accepted,
	"accepted. Guard, route, cover, sweep OK"
)
