--!strict
-- Una instancia por jugador y sesión. Solo hechos confirmados por el servidor.
local events = {"Entered","Departed","Attached","Delivered"}
local function new(send:(number,string)->())
	local index, busy, disabled = 0, false, false
	return function(name:string):string
		if disabled then return "incomplete" end
		if busy then return "busy" end
		if index >= #events then return "finished" end
		if events[index+1] ~= name then return "out_of_order" end
		busy = true
		index += 1
		local ok = pcall(send,index,name)
		busy = false
		if not ok then disabled = true return "uncertain" end
		return "submitted"
	end
end
return table.freeze({new=new})
