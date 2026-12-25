--!strict
local Route = {}
export type Progress = { [string]: boolean }
function Route.visit(p: Progress, id: string, distance: number): string
	if not (distance >= 0 and distance <= 10) then
		return "Lejos"
	end
	if id == "Muelle" then
		if p.Jardin and p.Arco and p.Taller then
			p.Muelle = true
			return "Puerto iluminado"
		end
		return "Faltan señales"
	end
	if id ~= "Jardin" and id ~= "Arco" and id ~= "Taller" then
		return "Destino desconocido"
	end
	if p[id] then
		return "Ya encendida"
	end
	p[id] = true
	return "Señal encendida"
end
return table.freeze(Route)
