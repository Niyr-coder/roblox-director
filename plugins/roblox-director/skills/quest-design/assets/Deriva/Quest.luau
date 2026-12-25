--!strict
-- One non-repeatable quest per in-memory player session. No engine calls.
local Quest={}
export type State={world:string,story:number,stage:string,branch:string,target:number,
    rev:number,paid:boolean,marks:number}
function Quest.new(key:string,version:number):State
    return {world=key,story=version,stage="offer",branch="",target=0,rev=0,paid=false,marks=0}
end
function Quest.snapshot(q:State):State
    return table.clone(q)
end
function Quest.advance(q:State,worldKey:string,version:number,targets:{[string]:number},
    expected:number,room:number,verb:string): (boolean,string)
    if q.world~=worldKey or q.story~=version then return false,"version" end
    if expected~=q.rev then return false,"stale" end
    if q.stage=="offer" and room==1 and (verb=="clinic" or verb=="fleet") then
        local id=targets[verb]
        if not id or id<=1 then return false,"unavailable" end
        q.branch=verb
        q.target=id
        q.stage="active"
    elseif q.stage=="active" and room==q.target and verb=="light" then
        q.stage="report"
    elseif q.stage=="report" and room==1 and verb=="report" and not q.paid then
        -- Single synchronous state change. Durable projects need their own transaction.
        q.marks+=1
        q.paid=true
        q.stage="done"
    else
        return false,"denied"
    end
    q.rev+=1
    return true,q.stage
end
return Quest
