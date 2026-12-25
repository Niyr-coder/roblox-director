--!strict
-- Public schema, pure math. No player objects, secrets or server state.
local P = { version = 2 }
export type Mode = { name: string, period: number, width: number }
export type Public = { epoch: number, revision: number, season: number, open: boolean, total: number }
export type Snapshot = {
	v: number,
	epoch: number,
	revision: number,
	season: number,
	open: boolean,
	total: number,
	seq: number,
	score: number,
	result: string,
}
export type View = { current: Snapshot?, pending: number?, attempts: number, due: number, stopped: boolean }
local modes: { [number]: Mode } = {
	[1] = { name = "Faro", period = 3, width = 0.2 },
	[2] = { name = "Marea", period = 2.4, width = 0.14 },
}
for _, m in modes do
	table.freeze(m)
end
P.modes = table.freeze(modes)
function P.natural(x: unknown): boolean
	return type(x) == "number" and x >= 0 and x <= 9007199254740991 and x % 1 == 0
end
function P.beam(now: number, m: Mode): (number, number)
	local t = now / m.period
	return math.abs((t % 1) * 2 - 1), math.floor(t)
end
function P.view(): View
	return { current = nil, pending = nil, attempts = 0, due = 0, stopped = false }
end
function P.begin(v: View, now: number): number?
	local s = v.current
	if not s or not s.open or v.stopped or v.pending then
		return nil
	end
	local id = s.seq + 1
	v.pending = id
	v.attempts = 0
	v.due = now + 1
	return id
end
function P.poll(v: View, now: number): boolean
	if v.stopped or (v.current ~= nil and v.pending == nil) or now < v.due then
		return false
	end
	if v.attempts >= 4 then
		v.stopped = true
		return false
	end
	v.attempts += 1
	v.due = now + math.min(8, 2 ^ (v.attempts - 1))
	return true
end
function P.accept(v: View, s: Snapshot): string
	if s.v ~= P.version or s.result == "version" then
		v.stopped = true
		return "version"
	end
	local old = v.current
	if old then
		if s.epoch < old.epoch then
			return "stale"
		end
		if s.epoch == old.epoch then
			if s.seq < old.seq then
				return "stale"
			end
			if s.revision < old.revision then
				if s.seq == old.seq then
					return "stale"
				end
				s.revision = old.revision
				s.total = old.total
				s.open = old.open
			end
			if s.revision == old.revision and s.seq == old.seq and not v.stopped then
				return "stale"
			end
		end
	end
	local action = "sync"
	if old and s.epoch ~= old.epoch then
		v.pending = nil
		action = "changed"
	elseif v.pending and s.seq >= v.pending then
		v.pending = nil
		action = s.result
	end
	v.current = s
	if not v.pending then
		v.stopped = false
		v.attempts = 0
	end
	return action
end
function P.merge(v: View, d: Public): boolean
	local s = v.current
	if not s or d.epoch ~= s.epoch or d.revision <= s.revision then
		return false
	end
	-- Public updates never advance private acknowledgements.
	s.total = d.total
	s.revision = d.revision
	s.open = d.open
	return true
end
return table.freeze(P)
