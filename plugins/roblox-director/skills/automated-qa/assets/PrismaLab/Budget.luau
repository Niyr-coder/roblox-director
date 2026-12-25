--!strict
-- Shared limit for periodic tasks. Reserve some starts for renewing leases.
export type Limit = { inFlight: number, max: number, remaining: number, perTick: number }
local B = {}
function B.new(max: number, rate: number): Limit
	assert(max >= 2 and rate >= 2 and max % 1 == 0 and rate % 1 == 0)
	return { inFlight = 0, max = max, remaining = rate, perTick = rate }
end
function B.reset(s: Limit)
	s.remaining = s.perTick
end
function B.start(s: Limit, urgent: boolean): boolean
	local reserve = if urgent then 0 else 1
	if s.remaining <= reserve or s.inFlight >= s.max - reserve then
		return false
	end
	s.remaining -= 1
	s.inFlight += 1
	return true
end
function B.done(s: Limit)
	assert(s.inFlight > 0)
	s.inFlight -= 1
end
return table.freeze(B)
