--!strict
-- Ordered, bounded, best effort. Never authorizes inventory mutations.
local Pulse = {}
local stages: { [string]: number } = { open = 1, deposit = 2, craft = 3, equip = 4 }
export type State = { step: number, failed: boolean }
function Pulse.new(): State
	return { step = 0, failed = false }
end
function Pulse.record(state: State, verb: string, status: string, send: (number, string) -> ()): boolean
	if state.failed or (status ~= "ok" and status ~= "replayed") then
		return false
	end
	local step = stages[verb]
	if step == nil or step ~= state.step + 1 then
		return false
	end
	state.step = step
	local ok = pcall(send, step, verb)
	if not ok then
		state.failed = true
	end
	return ok
end
return table.freeze(Pulse)
