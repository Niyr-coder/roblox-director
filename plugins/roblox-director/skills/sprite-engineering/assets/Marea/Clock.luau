--!strict
local Clock = {}
local durations = { { 6, 2, 2, 4, 5, 1, 1, 3 }, { 2, 2, 2, 2, 2, 2, 2, 2 }, { 3, 2, 2, 3, 2, 2, 2, 4 } }
function Clock.sprite(row: number, t: number): (number, number)
	local steps = durations[row]
	assert(steps and t >= 0 and t < math.huge)
	local total = 0
	for _, n in steps do
		total += n
	end
	local tick = math.floor(t * 24 + 1e-8) % total
	for col, n in steps do
		if tick < n then
			return 1 + (col - 1) * 50, 1 + (row - 1) * 50
		end
		tick -= n
	end
	error("unreachable")
end
function Clock.shot(t: number): (number, number)
	assert(t >= 0 and t < math.huge)
	if t >= 6 then
		return 0, 1
	end
	local i = math.floor(t / 2)
	local x = t / 2 - i
	return i + 1, x * x * (3 - 2 * x)
end
function Clock.new()
	return { generation = 0, active = false }
end
type Session = { generation: number, active: boolean }
function Clock.acquire(s: Session): number?
	if s.active then
		return nil
	end
	s.generation += 1
	s.active = true
	return s.generation
end
function Clock.release(s: Session, id: number): boolean
	if not s.active or id ~= s.generation then
		return false
	end
	s.active = false
	return true
end
return Clock
