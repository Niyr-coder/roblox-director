-- Synthetic deterministic workloads. All clients run sequentially, without engine/network.
local R = require("./Round")
local P = require("./Protocol")
local function simulate(n, cycles)
	local w = R.new()
	R.configure(w, 1, true)
	local m = P.modes[1]
	local group = {}
	for i = 1, n do
		group[i] = R.player(0)
	end
	local calls, flushes = 0, 0
	for r = 1, cycles do
		local t = (r - 1) * 3 + 0.75
		local x, c = P.beam(t, m)
		for _, s in group do
			for _ = 1, 2 do
				assert(R.admit(s, t))
				assert(R.capture(w, s, 1, r, x, c, m) == "hit")
				calls += 1
			end
			assert(s.score == r)
		end
		assert(w.dirty)
		flushes += 1
		w.dirty = false
	end
	assert(w.total == n * cycles)
	print(
		string.format(
			"%d profiles | %d commands | %d hits | %d public batches | %d naive public deliveries | %d batched public deliveries",
			n,
			calls,
			w.total,
			flushes,
			w.total * n,
			flushes * n
		)
	)
end
for _, n in { 1, 30, 100, 1000 } do
	simulate(n, 100)
end
local p = R.player(1)
for i = 1, 10000 do
	assert(R.admit(p, 1) == (i <= 5))
end
assert(not R.admit(p, 1.24) and R.admit(p, 1.25))
local world = R.new()
R.configure(world, 1, true)
local m = P.modes[1]
local s = R.player(0)
assert(R.capture(world, s, 1, 2, 0.5, 0, m) == "gap")
assert(R.capture(world, s, 1, 1, 0.5, 0, m) == "hit")
assert(R.capture(world, s, 1, 2, 0.5, 0, m) == "used")
assert(R.capture(world, s, 1, 3, 0.1, 1, m) == "miss")
R.configure(world, 1, false)
assert(R.capture(world, s, 1, 4, 0.5, 1, m) == "closed")
R.configure(world, 2, true)
assert(R.capture(world, s, 1, 5, 0.5, 1, m) == "changed")
assert(s.score == 0 and world.total == 0)
print("Rate limit, gap, cycle, rejection and epoch invariants OK")
