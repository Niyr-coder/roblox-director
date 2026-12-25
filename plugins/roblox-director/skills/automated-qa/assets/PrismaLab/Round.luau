--!strict
-- Server-only. Transition functions do not yield. Owner allocates one state per Player.
local Round = {}
export type PlayerState = {
	epoch: number,
	score: number,
	seq: number,
	lastCycle: number,
	result: string,
	tokens: number,
	updated: number,
}
export type World = { epoch: number, revision: number, season: number, open: boolean, total: number, dirty: boolean }
export type Mode = { name: string, period: number, width: number }
function Round.new(): World
	return { epoch = 0, revision = 0, season = 0, open = false, total = 0, dirty = false }
end
function Round.player(now: number): PlayerState
	return { epoch = 0, score = 0, seq = 0, lastCycle = -1, result = "sync", tokens = 5, updated = now }
end
function Round.configure(w: World, season: number, open: boolean): boolean
	if w.season == season and w.open == open then
		return false
	end
	if season ~= w.season then
		w.epoch += 1
		w.season = season
		w.total = 0
	end
	w.open = open
	w.revision += 1
	w.dirty = true
	return true
end
function Round.align(w: World, p: PlayerState)
	if p.epoch ~= w.epoch then
		p.epoch = w.epoch
		p.seq = 0
		p.score = 0
		p.lastCycle = -1
		p.result = "sync"
	end
end
function Round.admit(p: PlayerState, now: number): boolean
	p.tokens = math.min(5, p.tokens + math.max(0, now - p.updated) * 4)
	p.updated = math.max(now, p.updated)
	if p.tokens < 1 then
		return false
	end
	p.tokens -= 1
	return true
end
function Round.capture(
	w: World,
	p: PlayerState,
	epoch: number,
	seq: number,
	x: number,
	cycle: number,
	mode: Mode
): string
	Round.align(w, p)
	if epoch ~= w.epoch then
		return "changed"
	end
	if seq == p.seq then
		return p.result
	end
	if seq ~= p.seq + 1 then
		return "gap"
	end
	p.seq = seq
	if not w.open then
		p.result = "closed"
	elseif cycle <= p.lastCycle then
		p.result = "used"
	elseif math.abs(x - 0.5) > mode.width / 2 then
		p.result = "miss"
	else
		p.lastCycle = cycle
		p.score += 1
		w.total += 1
		w.revision += 1
		w.dirty = true
		p.result = "hit"
	end
	return p.result
end
-- Cooperative leniency: extend only the trailing edge, using server time.
function Round.sample(now: number, m: Mode, grace: number): (number, number)
	local phase = now / m.period
	local cycle = math.floor(phase)
	local f = phase - cycle
	local center = if f < 0.5 then 0.25 else 0.75
	local effective = f - math.clamp(f - center, 0, math.clamp(grace, 0, 0.1) / m.period)
	return math.abs(effective * 2 - 1), cycle
end
return table.freeze(Round)
