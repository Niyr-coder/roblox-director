-- Pure client model, one session and one join in flight. No remotes.
local M = {}
function M.new()
 return {visible=false, generation=0, rev=0, sent=0, state="ready", phase="open"}
end
function M.view(s,visible)
 s.generation+=1
 s.visible=visible
 s.settled=false
 return s.generation
end
function M.finish(s,g,status)
 if g~=s.generation or status~="Completed" or s.settled then return false end
 s.settled=true
 return true
end
function M.join(s)
 if not s.visible or s.phase~="open" or s.state~="ready" then return nil end
 s.sent+=1
 s.id=s.sent
 s.state="pending"
 return s.id
end
function M.timeout(s,id)
 if s.id==id and s.state=="pending" then s.state="verify" end
end
function M.query(s)
 if s.state=="verify" then return s.id end
 return nil
end
function M.answer(s,id,revision,accepted)
 if not s.id or id~=s.id or revision<=s.rev then return false end
 s.rev=revision
 s.id=nil
 s.state=if accepted then "joined" else "ready"
 return true
end
return M
