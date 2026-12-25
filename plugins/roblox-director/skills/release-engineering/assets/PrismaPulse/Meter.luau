--!strict
-- Rolling interval measurements in milliseconds. No sorting on the sampling path.
export type Ring = { items: { number }, cursor: number, cap: number }
local M = {}
function M.new(cap: number): Ring
	assert(cap > 0 and cap % 1 == 0 and cap <= 4096)
	return { items = {}, cursor = 0, cap = cap }
end
function M.push(r: Ring, dt: number)
	if dt <= 0 or dt ~= dt or dt == math.huge then
		return
	end
	r.cursor = r.cursor % r.cap + 1
	r.items[r.cursor] = dt * 1000
end
function M.read(r: Ring)
	local t = table.clone(r.items)
	table.sort(t)
	local n = #t
	return {
		n = n,
		p50 = t[math.ceil(n * 0.5)] or 0,
		p95 = t[math.ceil(n * 0.95)] or 0,
		p99 = t[math.ceil(n * 0.99)] or 0,
		peak = t[n] or 0,
	}
end
return table.freeze(M)
