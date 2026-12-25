--!strict
local C = {}
export type Fighter = { seq: number, ready: number, guard: number, cover: number, credit: number, stamp: number }
function C.new(t: number): Fighter
	return { seq = 0, ready = t, guard = -math.huge, cover = t, credit = 6, stamp = t }
end
function C.accept(s: Fighter, t: number, seq: any, action: any): boolean
	s.credit = math.min(6, s.credit + math.max(0, t - s.stamp) * 5)
	s.stamp = t
	if s.credit < 1 then
		return false
	end
	s.credit -= 1
	if typeof(seq) ~= "number" or not (seq > s.seq and seq <= 2147483647 and seq % 1 == 0) then
		return false
	end
	if action ~= "Cut" and action ~= "Ray" and action ~= "Guard" then
		return false
	end
	s.seq = seq
	if t < s.ready then
		return false
	end
	if action == "Guard" then
		s.guard = t + 0.8
		s.ready = t + 1.25
	else
		s.ready = t + (if action == "Cut" then 0.55 else 1)
	end
	return true
end
function C.hit(action: string, distance: number, dot: number, clear: boolean): number
	if not clear or not (distance >= 0) then
		return 0
	end
	if action == "Cut" and distance <= 10 and dot >= 0.35 then
		return 26
	end
	if action == "Ray" and distance <= 40 and dot >= 0.8 then
		return 14
	end
	return 0
end
function C.incoming(
	s: Fighter,
	t: number,
	distance: number,
	clear: boolean,
	petNear: boolean,
	phase: number
): (number, string)
	if not clear or not (distance <= 9 and distance >= 0) then
		return 0, "Miss"
	end
	if t < s.guard then
		return 0, "Guard"
	end
	if petNear and t >= s.cover then
		s.cover = t + 7
		return 0, "Cover"
	end
	return if phase == 2 then 24 else 16, "Hit"
end
-- Earliest swept contact against a stationary sphere in normalized tick time.
function C.sweep(x: number, y: number, dx: number, dy: number, r: number): number?
	local c = x * x + y * y - r * r
	if c <= 0 then
		return 0
	end
	local a = dx * dx + dy * dy
	local b = x * dx + y * dy
	local disc = b * b - a * c
	if a == 0 or b >= 0 or disc < 0 then
		return nil
	end
	local t = c / (-b + math.sqrt(disc))
	return if t <= 1 then t else nil
end
return C
