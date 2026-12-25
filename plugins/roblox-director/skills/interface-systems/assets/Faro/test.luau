local F = require("./Flow")
for width = 1, 4096 do
	local n, size = F.grid(width, 108, 12)
	assert(n * size + (n - 1) * 12 <= width and size >= math.min(width, 108))
	assert((n + 1) * 108 + n * 12 > width)
end
for i = 1, 10000 do
	local s = F.new()
	assert(not F.request(s))
	F.toggle(s)
	local id = F.request(s)
	assert(id == 1 and not F.request(s))
	if i % 3 ~= 0 then
		F.toggle(s)
	end
	if i % 3 == 2 then
		F.toggle(s)
	end
	F.timeout(s, id)
	assert(not F.request(s) and not F.resolve(s, 99, true))
	local ok = i % 2 == 0
	local show = F.resolve(s, id, ok)
	assert(show == (ok and i % 3 == 0) and s.active == ok and s.open == (i % 3 ~= 1))
	assert(not F.resolve(s, id, not ok) and s.active == ok and s.celebrations == (if show then 1 else 0))
	if not ok then
		if not s.open then
			F.toggle(s)
		end
		assert(F.request(s) == 2)
		F.timeout(s, 1)
		assert(s.note == "Esperando respuesta" and not F.resolve(s, 1, true) and F.resolve(s, 2, true))
	end
end
print("10000 request sequences and 4096 grid widths OK")
