local Pulse = require("./Pulse")
local calls = 0
for i = 1, 10000 do
	local s = Pulse.new()
	local function send(n)
		calls += 1
		assert(n == s.step)
	end
	assert(not Pulse.record(s, "equip", "ok", send))
	assert(Pulse.record(s, "open", "ok", send))
	assert(not Pulse.record(s, "deposit", "empty", send))
	assert(Pulse.record(s, "deposit", "replayed", send))
	assert(not Pulse.record(s, "deposit", "ok", send))
	assert(not Pulse.record(s, "craft", "full", send))
	assert(Pulse.record(s, "craft", "ok", send))
	assert(Pulse.record(s, "equip", "ok", send))
	assert(not Pulse.record(s, "equip", "ok", send))
end
assert(calls == 40000)
local s = Pulse.new()
assert(not Pulse.record(s, "open", "ok", function()
	error("offline")
end))
assert(s.failed and not Pulse.record(s, "deposit", "ok", function()
	calls += 1
end) and calls == 40000)
print("10000 sessions, 40000 accepted steps, replay and outage OK")
