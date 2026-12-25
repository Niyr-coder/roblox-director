--!strict
local Flow = {}
export type State = {
	open: boolean,
	epoch: number,
	serial: number,
	pending: number?,
	owner: number,
	active: boolean,
	note: string,
	celebrations: number,
}
function Flow.new(): State
	return { open = false, epoch = 0, serial = 0, pending = nil, owner = 0, active = false, note = "", celebrations = 0 }
end
function Flow.toggle(s: State)
	s.epoch += 1
	s.open = not s.open
	s.note = ""
end
function Flow.request(s: State): number?
	if not s.open or s.pending or s.active then
		return nil
	end
	s.serial += 1
	s.pending = s.serial
	s.owner = s.epoch
	s.note = "Esperando respuesta"
	return s.serial
end
function Flow.timeout(s: State, id: number)
	if s.pending == id then
		s.note = "Estado incierto. Consultando…"
	end
end
function Flow.resolve(s: State, id: number, accepted: boolean): boolean
	if id ~= s.pending then
		return false
	end
	s.pending = nil
	s.active = accepted
	local visible = s.open and s.owner == s.epoch
	s.note = if visible then (if accepted then "Bruma equipada" else "Rechazado. Inténtalo de nuevo.") else ""
	if visible and accepted then
		s.celebrations += 1
	end
	return visible and accepted
end
function Flow.grid(width: number, minimum: number, gap: number): (number, number)
	assert(width >= 1 and minimum >= 1 and gap >= 0)
	local n = math.max(1, math.floor((width + gap) / (minimum + gap)))
	return n, math.floor((width - (n - 1) * gap) / n)
end
return Flow
