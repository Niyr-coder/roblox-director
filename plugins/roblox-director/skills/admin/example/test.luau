local Policy = require("./Policy")
local roles = { [17] = true }
local now = 0
local decide, forget = Policy.new(roles, function()
	return now
end)
local function check(id, value, current, want, reason)
	local state, code = decide(id, value, current)
	assert(state == want and code == reason, code)
end
check(8, true, false, false, "denied")
check(17, true, false, true, "changed")
check(17, false, true, true, "limited")
now += 1
check(17, true, true, true, "unchanged")
now += 1
check(17, "false", true, true, "invalid")
now += 1
check(17, false, true, false, "changed")
roles[17] = nil
check(17, true, false, false, "denied")
forget(17)
roles[17] = true
check(17, true, false, true, "changed")
print("8/8 OK")
