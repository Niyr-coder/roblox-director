--!strict
-- Selector local puro. Llega una lista ordenada por antigüedad ya filtrada por modo.
export type Party={ticket:string, users:{number}}
local function selectGroups(groups:{Party}, seats:number):({Party},{Party})
    assert(seats>=1 and seats<=50 and seats%1==0)
    local chosen,waiting={},{}
    local used:{[number]:boolean}={}
    local tickets:{[string]:boolean}={}
    for _,party in ipairs(groups) do
        assert(#party.ticket>0 and not tickets[party.ticket] and #party.users>0)
        tickets[party.ticket]=true
        for _,uid in ipairs(party.users) do
            assert(uid>0 and uid%1==0 and not used[uid],"roster_conflict")
            used[uid]=true
        end
        if #party.users<=seats then
            table.insert(chosen,party)
            seats-=#party.users
        else
            table.insert(waiting,party)
        end
    end
    return chosen,waiting
end
local function status(expected:{number}, ready:{[number]:boolean}, minimum:number, now:number, deadline:number):string
    assert(minimum>=1 and minimum<=#expected and minimum%1==0)
    local seen:{[number]:boolean}={}
    local count=0
    for _,uid in ipairs(expected) do
        assert(not seen[uid])
        seen[uid]=true
        if ready[uid] then count+=1 end
    end
    if count==#expected then return "full" end
    if now<deadline then return "waiting" end
    return if count>=minimum then "reduced" else "return"
end
return table.freeze({selectGroups=selectGroups,status=status})
