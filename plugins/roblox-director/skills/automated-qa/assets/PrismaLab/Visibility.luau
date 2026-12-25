--!strict
export type Candidate = { id: number, distance: number, own: boolean }
local V = {}
function V.choose(candidates: { Candidate }, previous: { [number]: string }): { [number]: string }
	local list = {}
	for _, c in candidates do
		if c.own or c.distance <= (if previous[c.id] then 84 else 75) then
			table.insert(list, c)
		end
	end
	table.sort(list, function(a, b)
		if a.own ~= b.own then
			return a.own
		end
		local da = a.distance - (if previous[a.id] then 2 else 0)
		local db = b.distance - (if previous[b.id] then 2 else 0)
		if da == db then
			return a.id < b.id
		end
		return da < db
	end)
	local chosen: { [number]: string } = {}
	local near = 0
	for i, c in list do
		if i > 12 then
			break
		end
		if near < 4 and (c.own or c.distance <= (if previous[c.id] == "near" then 32 else 26)) then
			near += 1
			chosen[c.id] = "near"
		else
			chosen[c.id] = "far"
		end
	end
	return chosen
end
return table.freeze(V)
