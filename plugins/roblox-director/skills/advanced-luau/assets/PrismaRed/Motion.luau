--!strict
-- Optional, replaceable cosmetic samples. Not used for awards or physical authority.
local M = {}
export type Sample = { id: number, t: number, x: number }
local function finite(v: number): boolean
	return math.abs(v) < math.huge
end
-- 1 byte format version, 4 bytes sequence, 8 bytes timestamp, 2 bytes signed centimetres.
function M.encode(s: Sample): buffer
	assert(s.id >= 0 and s.id <= 4294967295 and s.id % 1 == 0)
	assert(finite(s.t) and s.t >= 0 and math.abs(s.x) <= 327.67)
	local b = buffer.create(15)
	buffer.writeu8(b, 0, 1)
	buffer.writeu32(b, 1, s.id)
	buffer.writef64(b, 5, s.t)
	buffer.writei16(b, 13, math.round(s.x * 100))
	return b
end
function M.decode(b: buffer): Sample?
	if buffer.len(b) ~= 15 or buffer.readu8(b, 0) ~= 1 then
		return nil
	end
	local t = buffer.readf64(b, 5)
	local x = buffer.readi16(b, 13) / 100
	if not finite(t) or t < 0 or math.abs(x) > 327.67 then
		return nil
	end
	return { id = buffer.readu32(b, 1), t = t, x = x }
end
function M.at(a: Sample, b: Sample, now: number, delay: number): number?
	if b.id <= a.id or b.t <= a.t or not finite(now) or not finite(delay) or delay < 0 then
		return nil
	end
	local f = math.clamp((now - delay - a.t) / (b.t - a.t), 0, 1)
	return a.x + (b.x - a.x) * f
end
return table.freeze(M)
