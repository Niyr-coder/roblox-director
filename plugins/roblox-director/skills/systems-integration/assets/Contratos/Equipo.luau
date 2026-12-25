--!strict
-- Reductor puro de un agregado. El adaptador aporta identidad autorizada y persiste
-- el candidato antes de anunciar éxito. No conectar directamente a un RemoteEvent.
export type Command = {id: string, copy: string, base: number}
export type Entry = {copy: string, base: number, revision: number}
export type Profile = {
    revision: number, equipped: string?, owned: {[string]: boolean},
    operations: {[string]: Entry},
}
local Equipment = {}

function Equipment.propose(profile: Profile, command: Command): (Profile?, string, number?)
    local previous = profile.operations[command.id]
    if previous then
        if previous.copy ~= command.copy or previous.base ~= command.base then
            return nil, "id_conflict", nil
        end
        return nil, "already_applied", previous.revision
    end
    if profile.revision ~= command.base then
        return nil, "stale", profile.revision
    end
    if profile.owned[command.copy] ~= true then
        return nil, "unavailable", nil
    end
    local candidate = table.clone(profile)
    candidate.operations = table.clone(profile.operations)
    candidate.revision += 1
    candidate.equipped = command.copy
    candidate.operations[command.id] = {
        copy = command.copy, base = command.base, revision = candidate.revision,
    }
    return candidate, "candidate", candidate.revision
end
return Equipment
