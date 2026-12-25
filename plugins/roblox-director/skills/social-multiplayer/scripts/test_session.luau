local M=require("../assets/Session")
for _,accept in {false,true} do
 for _,reopen in {false,true} do
  for _,expire in {false,true} do
   local s=M.new()
   assert(not M.join(s))
   local a=M.view(s,true)
   local id=M.join(s)
   assert(id==1 and not M.join(s))
   M.timeout(s,id)
   assert(M.query(s)==id and not M.join(s))
   local b=M.view(s,false)
   assert(not M.finish(s,a,"Completed") and not M.finish(s,b,"Cancelled"))
   if reopen then M.view(s,true) assert(not M.finish(s,b,"Completed")) end
   if expire then s.phase="closed" end
   assert(not M.answer(s,id+1,2,true) and not M.answer(s,id,0,true))
   assert(M.answer(s,id,2,accept) and not M.answer(s,id,3,not accept))
   assert(s.visible==reopen and s.sent==1)
   assert(M.finish(s,s.generation,"Completed") and not M.finish(s,s.generation,"Completed"))
   assert((M.join(s)~=nil)==(reopen and not accept and not expire))
   M.timeout(s,id)
   assert(not M.query(s))
  end
 end
end
print("8 session paths OK")
