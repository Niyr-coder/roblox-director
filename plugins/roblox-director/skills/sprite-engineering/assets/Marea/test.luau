local Clock = require("./Clock")
local data = require("@lune/serde").decode(
	"json",
	require("@lune/fs").readFile(require("@lune/process").args[1] or "atlas.json")
)
local count = 0
for row, name in { "idle", "trot", "jump" } do
	local tick = 0
	for loop = 1, 3 do
		for _, frame in data.frames[name] do
			for _ = 1, frame[3] do
				local x, y = Clock.sprite(row, tick / data.hz)
				assert(x == frame[1] and y == frame[2] and x + 48 <= 400 and y + 48 <= 150)
				tick += 1
				count += 1
			end
		end
	end
end
for _, hz in { 15, 24, 30, 60, 120, 144 } do
	local prev = 0
	for f = 0, 6 * hz do
		local i, x = Clock.shot(f / hz)
		if f == 6 * hz then
			assert(i == 0)
		else
			assert(i == math.floor(f / (2 * hz)) + 1 and x >= 0 and x <= 1 and i + x >= prev)
			prev = i + x
		end
	end
end
local s = Clock.new()
for _ = 1, 1000 do
	local id = Clock.acquire(s)
	assert(id and not Clock.acquire(s) and not Clock.release(s, id - 1))
	assert(Clock.release(s, id) and not Clock.release(s, id))
end
assert(not pcall(Clock.sprite, 1, -1))
print(count, "atlas ticks, 6 frequencies, 1000 scene ownership cycles OK")
