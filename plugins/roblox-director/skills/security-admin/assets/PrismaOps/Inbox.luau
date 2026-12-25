--!strict
-- Only server scripts can require this module. No client route for grants.
local waiting: { [any]: number } = {}
local M = {}
function M.add(key: any)
	waiting[key] = (waiting[key] or 0) + 1
end
function M.size(key: any): number
	return waiting[key] or 0
end
function M.ack(key: any, n: number)
	assert(n >= 0 and n <= M.size(key))
	waiting[key] = M.size(key) - n
end
function M.drop(key: any)
	waiting[key] = nil
end
return M
