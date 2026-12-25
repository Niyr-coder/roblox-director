local B = require("./Budget")
local M = require("./Meter")
local r = M.new(600)
for i = 1, 600 do
	M.push(r, i / 1000)
end
local stats = M.read(r)
assert(stats.n == 600 and stats.p50 == 300 and stats.p95 == 570 and stats.p99 == 594 and stats.peak == 600)
for _ = 1, 100000 do
	M.push(r, 0.016)
end
M.push(r, 0 / 0)
M.push(r, math.huge)
assert(#r.items == 600 and M.read(r).p99 == 16)
local b = B.new(4, 6)
for _ = 1, 3 do
	assert(B.start(b, false))
end
assert(not B.start(b, false) and B.start(b, true) and not B.start(b, true))
B.reset(b)
assert(not B.start(b, true))
for _ = 1, 4 do
	B.done(b)
end
for _, n in { 30, 100, 300, 1000 } do
	local batch = B.new(4, 6)
	local remain = n
	local ticks = 0
	while remain > 0 do
		ticks += 1
		B.reset(batch)
		while remain > 0 and B.start(batch, true) do
			remain -= 1
			B.done(batch)
		end
	end
	assert(ticks == math.ceil(n / 6))
	print(n, "simultaneous renewals; ideal ticks", ticks, "last launch at", ticks - 1, "s; inside 70s", ticks - 1 < 70)
end
print("Ring 600, nearest-rank percentiles, concurrency and reserve OK")
