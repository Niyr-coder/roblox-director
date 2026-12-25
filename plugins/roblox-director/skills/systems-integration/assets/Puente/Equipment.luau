--!strict
-- Pure, per-player session model. No DataStore or engine calls.
local Equipment = {}
export type Profile = {
    owned: {[string]: boolean}, equipped: string?, rev: number,
    seq: number, last: string?, lastBase: number, result: string,
}
export type Snapshot = {rev: number, equipped: string?, seq: number, status: string}
function Equipment.new(items: {[string]: boolean}): Profile
    return {owned = table.clone(items), equipped = nil, rev = 0, seq = 0,
        last = nil, lastBase = -1, result = "ready"}
end
function Equipment.snapshot(p: Profile, status: string): Snapshot
    return {rev = p.rev, equipped = p.equipped, seq = p.seq, status = status}
end
local function validInt(n: any): boolean
    return typeof(n) == "number" and n >= 0 and n <= 2147483647 and n % 1 == 0
end
function Equipment.apply(p: Profile, seq: any, base: any, item: any): (Snapshot, boolean)
    if not validInt(seq) or seq == 0 or not validInt(base)
        or typeof(item) ~= "string" or #item < 1 or #item > 64 then
        return Equipment.snapshot(p, "invalid"), false
    end
    if seq == p.seq then
        local same = p.last == item and p.lastBase == base
        return Equipment.snapshot(p, if same then p.result else "conflict"), false
    end
    if seq ~= p.seq + 1 then
        return Equipment.snapshot(p, "resync"), false
    end
    -- A well-formed request consumes its sequence even when rejected.
    p.seq, p.last, p.lastBase = seq, item, base
    local changed = false
    if base ~= p.rev then
        p.result = "stale"
    elseif item ~= "none" and p.owned[item] ~= true then
        p.result = "denied"
    elseif (p.equipped or "none") == item then
        p.result = "unchanged"
    else
        p.equipped = if item == "none" then nil else item
        p.rev += 1
        p.result = "applied"
        changed = true
    end
    return Equipment.snapshot(p, p.result), changed
end
return Equipment
