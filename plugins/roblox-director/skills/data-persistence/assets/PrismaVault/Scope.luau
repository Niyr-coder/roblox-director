--!strict
-- LIFO cleanup for non-yielding destructors.
export type Scope = { active: boolean, undo: { () -> () } }
local S = {}
function S.new(): Scope
	return { active = true, undo = {} }
end
function S.add(s: Scope, undo: () -> ())
	assert(s.active, "scope closed")
	table.insert(s.undo, undo)
end
function S.close(s: Scope): number
	if not s.active then
		return 0
	end
	s.active = false
	local failures = 0
	for i = #s.undo, 1, -1 do
		local ok = pcall(s.undo[i])
		if not ok then
			failures += 1
		end
	end
	table.clear(s.undo)
	return failures
end
return table.freeze(S)
