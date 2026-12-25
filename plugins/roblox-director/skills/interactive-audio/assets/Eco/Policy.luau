--!strict
local Policy = {}
local function finite(x: number): boolean
	return x == x and math.abs(x) < math.huge
end

function Policy.phase(now: number, epoch: number, length: number): number?
	if not finite(now) or not finite(epoch) or not finite(length)
		or length <= 0 or now < epoch then return nil end
	return (now - epoch) % length
end

function Policy.boundary(now: number, epoch: number, bpm: number, beats: number, margin: number): number?
	if not finite(bpm) or bpm <= 0 or not finite(beats) or beats < 1 or beats % 1 ~= 0
		or not finite(margin) or margin < 0 or not finite(now) or not finite(epoch) then return nil end
	local bar = 60 * beats / bpm
	return epoch + math.max(0, math.ceil((now + margin - epoch) / bar)) * bar
end

function Policy.intense(previous: boolean, threat: number): boolean
	if not finite(threat) then return previous end
	if previous then return threat >= 0.4 end
	return threat >= 0.7
end

function Policy.gain(user: number, duck: number): number
	if not finite(user) or not finite(duck) then return 0 end
	return math.clamp(user, 0, 1) * math.clamp(duck, 0, 1)
end

function Policy.cue(now: number, start: number, consumed: number, ready: boolean): (boolean, boolean)
	if not finite(start) or start <= 0 or not finite(now) then return false, false end
	local age = now - start
	local visible = age >= 0 and age < 12
	return visible, visible and age < 1.5 and ready and start > consumed
end

function Policy.language(locale: string): string
	if string.lower(locale):match("^es[%_%-]") or string.lower(locale) == "es" then return "es" end
	return "en"
end
return table.freeze(Policy)
