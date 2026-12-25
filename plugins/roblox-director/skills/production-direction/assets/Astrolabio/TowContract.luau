--!strict
-- Reductor para presentación. Solo los hechos del servidor avanzan la maniobra.
export type State = {attempt:string,revision:number,stage:string}
local edges: {[string]:{[string]:string}} = {
    waiting={Requested="requesting"},
    requesting={Confirmed="attached",Cancelled="released",Lost="released"},
    attached={Delivered="done",Cancelled="released",Lost="released"},
    done={},released={},
}
local function start(attempt:string):State
    assert(#attempt > 0)
    return {attempt=attempt,revision=0,stage="waiting"}
end
local function apply(s:State,attempt:string,rev:number,event:string):(State,string)
    if attempt~=s.attempt then return s,"other_attempt" end
    if rev<=s.revision then return s,"stale" end
    if rev~=s.revision+1 then return s,"resync" end
    local nextStage=edges[s.stage] and edges[s.stage][event]
    if not nextStage then return s,"invalid" end
    return {attempt=attempt,revision=rev,stage=nextStage},"accepted"
end
return table.freeze({start=start,apply=apply})
