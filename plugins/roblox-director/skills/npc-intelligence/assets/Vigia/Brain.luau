--!strict
local B = {}
export type Mind = { id: number?, seen: number, mode: string, untilTime: number, phase: number }
export type Sense = { id: number, distance: number, visible: boolean }
function B.new(): Mind
	return { id = nil, seen = -math.huge, mode = "Patrol", untilTime = 0, phase = 1 }
end
function B.think(m: Mind, t: number, hp: number, senses: { Sense }): string
	if hp <= 0 then
		m.id = nil
		m.mode = "Down"
		return "Down"
	end
	if m.mode == "Down" then
		return "Down"
	end
	if m.mode == "Windup" then
		if t < m.untilTime then
			return "Windup"
		end
		m.mode = "Recover"
		m.untilTime = t + 1.5
		return "Strike"
	end
	if m.mode == "Recover" and t < m.untilTime then
		return "Recover"
	end
	m.phase = if hp <= 50 then 2 else 1
	local best = math.huge
	local target: Sense? = nil
	for _, v in senses do
		if v.visible and v.distance <= 52 then
			local cost = v.distance - (if v.id == m.id then 4 else 0)
			if cost < best or (cost == best and target ~= nil and v.id < target.id) then
				target = v
				best = cost
			end
		end
	end
	if target then
		m.id = target.id
		m.seen = t
		if target.distance <= 7 then
			m.mode = "Windup"
			m.untilTime = t + (if m.phase == 2 then 0.65 else 1)
		else
			m.mode = "Chase"
		end
	elseif m.id and t - m.seen < 3 then
		m.mode = "Search"
	else
		m.id = nil
		m.mode = "Patrol"
	end
	return m.mode
end
function B.pet(dist: number, ready: boolean, threat: boolean): string
	if dist > 8 then
		return "Follow"
	end
	if ready and threat then
		return "Cover"
	end
	return "Wait"
end
function B.routeValid(request: number, generation: number, age: number, shift: number): boolean
	return request == generation and age <= 2 and shift <= 8
end
return B
