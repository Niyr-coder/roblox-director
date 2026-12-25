local M = require("./Motion")
local P = require("./Protocol")
local R = require("./Round")
local a = { id = 1, t = 10, x = 0 }
local b = { id = 3, t = 11, x = 10 }
assert(M.at(a, b, 10.625, 0.125) == 5)
assert(M.at(a, b, 14, 0.125) == 10 and M.at(b, a, 12, 0) == nil)
assert(M.decode(buffer.create(14)) == nil)
local bad = M.encode(a)
buffer.writef64(bad, 5, 0 / 0)
assert(M.decode(bad) == nil)
buffer.writeu8(bad, 0, 2)
assert(M.decode(bad) == nil)
for i = -1000, 1000 do
	local x = i * 0.12345
	local p = M.encode({ id = i + 1000, x = x, t = 123.25 })
	local d = assert(M.decode(p))
	assert(buffer.len(p) == 15 and d.t == 123.25 and d.id == i + 1000 and math.abs(x - d.x) <= 0.005001)
end
print("2001 codec samples, malformed payloads, missing middle and reversed samples OK")
for i = 1, 2 do
	local m = P.modes[i]
	for _, ms in { 0, 50, 80, 100, 150, 200 } do
		local accepted = 0
		local adjusted = 0
		local half = m.period * m.width / 4
		for j = 1, 1000 do
			local t = m.period / 4 + ((j - 0.5) / 500 - 1) * half
			local x = P.beam(t + ms / 1000, m)
			local y = R.sample(t + ms / 1000, m, 0.1)
			if math.abs(y - 0.5) <= m.width / 2 then
				adjusted += 1
			end
			if math.abs(x - 0.5) <= m.width / 2 then
				accepted += 1
			end
		end
		assert(adjusted >= accepted and (ms > 100 or adjusted == 1000))
		for _, center in { 0.25, 0.75 } do
			assert(math.abs(R.sample(center * m.period - half - 0.001, m, 0.1) - 0.5) > m.width / 2)
			assert(math.abs(R.sample(center * m.period + half + 0.101, m, 1) - 0.5) > m.width / 2)
		end
		print(string.format("%s | %d ms one way | raw %d | +100ms grace %d of 1000", m.name, ms, accepted, adjusted))
	end
end
