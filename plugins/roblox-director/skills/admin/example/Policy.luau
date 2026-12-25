--!strict
local Policy = {}
function Policy.new(roles: { [number]: boolean }, clock: () -> number)
	local last: { [number]: number } = {}
	local function decide(id: number, desired: unknown, current: boolean): (boolean, string)
		if roles[id] ~= true then
			return current, "denied"
		end
		local now = clock()
		if now - (last[id] or -math.huge) < 1 then
			return current, "limited"
		end
		last[id] = now
		if typeof(desired) ~= "boolean" then
			return current, "invalid"
		end
		if desired == current then
			return current, "unchanged"
		end
		return desired, "changed"
	end
	return decide, function(id: number)
		last[id] = nil
	end
end
return Policy
