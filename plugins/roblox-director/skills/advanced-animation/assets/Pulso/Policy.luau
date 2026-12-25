--!strict
local Policy = {}
export type State = { last: number, due: number }
function Policy.new(): State
	return { last = 0, due = 0 }
end
function Policy.request(s: State, seq: any, now: number): string
	if type(seq) ~= "number" or not (seq > s.last and seq < 2147483648 and seq % 1 == 0) then
		return "skip"
	end
	s.last = seq
	if now < s.due then
		return "skip"
	end
	s.due = now + 0.18
	return "reply"
end
return table.freeze(Policy)
