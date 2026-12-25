local m = require("./Motion")
local policy = require("./Policy")
for _, fps in { 15, 30, 60, 120, 144 } do
	local x, v = 0, 27
	for i = 1, fps do
		x, v = m.spring(x, v, 0, 14, 1 / fps)
	end
	local ref, velocity = m.spring(0, 27, 0, 14, 1)
	assert(math.abs(x - ref) < 1e-8 and math.abs(v - velocity) < 1e-8)
end
local s = m.new()
for i = 1, 10000 do
	local id = m.start(s, i)
	assert(m.resolve(s, id - 1, i, true) == "skip")
	if i % 4 == 0 then
		m.stop(s)
		assert(m.resolve(s, id, i + 0.4, true) == "skip")
	elseif i % 4 == 1 then
		assert(m.resolve(s, id, i + 0.15, true) == "hit")
		assert(m.resolve(s, id, i + 0.18, true) == "skip")
		assert(m.tick(s, i + 1.1) == "idle")
	elseif i % 4 == 2 then
		assert(m.resolve(s, id, i + 0.25, false) == "denied")
	else
		assert(m.tick(s, i + 2) == "timeout")
		assert(m.resolve(s, id, i + 3, true) == "skip")
	end
end
assert(s.bursts == 2500)
local id = m.start(s, 12000)
assert(m.resolve(s, id, 12002, true) == "timeout")
local server = policy.new()
for _, bad in { 0, -1, 1.2, 0 / 0, math.huge, "5", false } do
	assert(policy.request(server, bad, 1) == "skip")
end
assert(policy.request(server, 1, 1) == "reply")
assert(policy.request(server, 1, 2) == "skip")
assert(policy.request(server, 2, 1.1) == "skip")
assert(policy.request(server, 3, 2) == "reply")
for i = 1, 18 do
	local _, y = m.point(i, 18, 0.25)
	assert(y > 0)
end
print(
	"10000 requests, 2500 accepted effects, duplicate, cancellation, timeout, rejected, validation, spring 15-144 Hz OK"
)
