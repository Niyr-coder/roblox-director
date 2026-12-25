--!strict
-- One lab server. Control is a temporary overlay on the base rule.
export type State = {
	operator: string,
	observer: string,
	opUntil: number,
	readUntil: number,
	rev: number,
	pausedUntil: number,
}
local G = {}
function G.new(): State
	return { operator = "", observer = "", opUntil = 0, readUntil = 0, rev = 0, pausedUntil = 0 }
end
function G.set(s: State, operator: string, observer: string, now: number)
	if operator ~= s.operator then
		s.opUntil = now + 600
	end
	if observer ~= s.observer then
		s.readUntil = now + 600
	end
	s.operator = operator
	s.observer = observer
	s.rev += 1
end
function G.role(s: State, id: string, now: number): string
	if id == "" or s.operator == s.observer then
		return "none"
	end
	if id == s.operator and now < s.opUntil then
		return "operator"
	end
	if id == s.observer and now < s.readUntil then
		return "observer"
	end
	return "none"
end
function G.tick(s: State, now: number): boolean
	if s.pausedUntil > 0 and now >= s.pausedUntil then
		s.pausedUntil = 0
		s.rev += 1
		return true
	end
	return false
end
function G.apply(s: State, id: string, action: string, base: number, now: number): string
	if G.role(s, id, now) ~= "operator" then
		return "denied"
	end
	if action ~= "pause" and action ~= "resume" then
		return "invalid"
	end
	if base ~= s.rev then
		return "stale"
	end
	if (action == "pause") == (s.pausedUntil > 0) then
		return "unchanged"
	end
	s.pausedUntil = if action == "pause" then now + 30 else 0
	s.rev += 1
	return "applied"
end
return table.freeze(G)
