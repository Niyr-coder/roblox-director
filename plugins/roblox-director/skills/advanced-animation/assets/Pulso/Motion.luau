--!strict
-- One state per view. Sequence numbers are scoped to the lifetime of the HUD.
local M = {}
export type State = { seq: number, phase: string, due: number, amount: number, bursts: number }
function M.new(): State
	return { seq = 0, phase = "idle", due = 0, amount = 0, bursts = 0 }
end
function M.start(s: State, now: number): number
	s.seq += 1
	s.phase = "pending"
	s.due = now + 2
	return s.seq
end
function M.stop(s: State)
	s.phase = "idle"
end
function M.resolve(s: State, seq: number, now: number, ok: boolean): string
	if seq ~= s.seq or s.phase ~= "pending" then
		return "skip"
	end
	if now >= s.due then
		s.phase = "timeout"
		return "timeout"
	end
	s.phase = if ok then "hit" else "denied"
	s.due = now + 0.85
	if ok then
		s.bursts += 1
	end
	return s.phase
end
function M.tick(s: State, now: number): string
	if now >= s.due then
		if s.phase == "pending" then
			s.phase = "timeout"
		elseif s.phase == "hit" or s.phase == "denied" then
			M.stop(s)
		end
	end
	return s.phase
end
-- Exact step for a critically damped scalar spring with a constant target.
function M.spring(x: number, v: number, target: number, omega: number, dt: number): (number, number)
	assert(dt >= 0 and omega > 0)
	local d = x - target
	local b = v + omega * d
	local decay = math.exp(-omega * dt)
	return target + (d + b * dt) * decay, (v - omega * b * dt) * decay
end
function M.point(index: number, n: number, t: number): (number, number, number)
	local a = math.pi * 2 * index / n
	local radius = (3 + index % 3) * t + 0.6
	return math.cos(a) * radius, math.max(0, 0.16 + (6 + index % 4) * t - 12 * t * t), math.sin(a) * radius
end
return table.freeze(M)
