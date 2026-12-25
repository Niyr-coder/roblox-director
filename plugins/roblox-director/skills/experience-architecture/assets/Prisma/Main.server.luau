local RS=game:GetService("ReplicatedStorage")
local Players=game:GetService("Players")
local R=require(RS:WaitForChild("PrismaRules"))
local wire=RS:WaitForChild("PrismaRemote")
local store=if script:GetAttribute("Persist") then game:GetService("DataStoreService"):GetDataStore("PrismaBest_v1") else nil
local sessions={}
local pending=0
local function send(p,s,result)
 if sessions[p]~=s then return end
 local season=script:GetAttribute("Season")
 local open=script:GetAttribute("Open")==true and R.modes[season]~=nil
 s.rev+=1
 wire:FireClient(p,{v=R.protocol,seq=s.seq,rev=s.rev,score=if s.season==season then s.score else 0,best=s.best,
  season=season,open=open,status=s.status,result=result})
end
local function save(p,s)
 if not store or s.saving or s.best<=s.saved then return end
 s.saving=true
 pending+=1
 repeat
  local n=s.best
  local ok,data
  for i=1,3 do
   ok,data=pcall(function()
    return store:UpdateAsync(tostring(p.UserId),function(old) return R.merge(old,n) end)
   end)
   if ok then break end
   task.wait(i)
  end
  if ok and data then
   s.saved=data.best
   s.best=math.max(s.best,data.best)
   s.status="guardado"
  else
   s.status="sin guardar"
   warn("Prisma: fallo al guardar o esquema desconocido")
   break
  end
 until s.best<=s.saved
 pending-=1
 s.saving=false
 send(p,s,"sync")
end
local function init(p)
 if sessions[p] then return end
 local s=R.new()
 s.status=if store then "leyendo" else "local"
 s.rev,s.saved,s.limit=0,0,0
 sessions[p]=s
 if store then
  task.spawn(function()
   local ok,data=pcall(function() return store:GetAsync(tostring(p.UserId)) end)
   local record=ok and R.merge(data,0)
   if record then
    s.best=math.max(record.best,s.best)
    s.saved=math.max(s.saved,record.best)
    s.status="conectado"
   else s.status="lectura fallida" end
   send(p,s,"sync")
  end)
 end
end
Players.PlayerAdded:Connect(init)
for _,p in Players:GetPlayers() do init(p) end
Players.PlayerRemoving:Connect(function(p)
 local s=sessions[p]
 sessions[p]=nil
 if s then save(p,s) end
end)
wire.OnServerEvent:Connect(function(p,v,verb,seq,seen)
 local s=sessions[p]
 local now=workspace:GetServerTimeNow()
 if not s or now<s.limit then return end
 s.limit=now+0.12
 if v~=R.protocol then send(p,s,"version") return end
 local result="sync"
 if verb=="snap" then
  result=R.apply(s,seq,seen,now,script:GetAttribute("Season"),script:GetAttribute("Open")==true)
  if store and s.best>s.saved then s.status="pendiente" end
 elseif verb=="read" then
  if type(seq)=="number" and seq==s.seq+1 then
   s.seq=seq
   result="retry"
  end
 else return end
 send(p,s,result)
end)
for _,attr in {"Open","Season"} do
 script:GetAttributeChangedSignal(attr):Connect(function()
  for p,s in sessions do send(p,s,"changed") end
 end)
end
if store then
 task.spawn(function()
  while task.wait(60) do for p,s in sessions do task.spawn(save,p,s) end end
 end)
 game:BindToClose(function()
  for p,s in sessions do task.spawn(save,p,s) end
  while pending>0 do task.wait(0.1) end
 end)
end
