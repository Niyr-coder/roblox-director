-- Lune test double for the actual server and HUD scripts. Run from this directory.
local luau=require("@lune/luau")
local fs=require("@lune/fs")
local R=require("./Rules")
local function event()
 local listeners={}
 return {Connect=function(_,f) table.insert(listeners,f) end,
 emit=function(_,...) for _,f in listeners do f(...) end end}
end
local function bag(t)
 function t:WaitForChild(k) return assert(self[k]) end
 return t
end
local p=bag({PlayerGui={},UserId=17})
local players={LocalPlayer=p,PlayerAdded=event(),PlayerRemoving=event(),GetPlayers=function() return {p} end}
local wire={OnServerEvent=event(),OnClientEvent=event()}
local replies={}
local hold=false
function wire:FireServer(...) self.OnServerEvent:emit(p,...) end
function wire:FireClient(who,data)
 assert(who==p)
 table.insert(replies,data)
 if not hold then self.OnClientEvent:emit(data) end
end
local frame=event()
local attrs={Season=1,Open=true,Persist=false}
local changes={Season=event(),Open=event()}
local script={GetAttribute=function(_,k)return attrs[k]end,GetAttributeChangedSignal=function(_,k)return changes[k] end}
local now=0
local button
local objects={}
local game=bag({Players=players,ReplicatedStorage=bag({PrismaRules=R,PrismaRemote=wire}),GuiService={ReducedMotionEnabled=false},RunService={RenderStepped=frame},UserInputService={},TweenService={Create=function()return {Play=function() end,Cancel=function() end}end}})
game.GetService=game.WaitForChild
local function stub()return {} end
local env={game=game,script=script,workspace={GetServerTimeNow=function()return now end},os={clock=function()return now end},
 require=function(m) assert(m==R) return m end,
 Instance={new=function(kind)
 local o={Activated=event()}
 if kind=="TextButton" then button=o end
 table.insert(objects,o)
 return o end},
 UDim2={new=stub,fromScale=stub},Vector2={new=stub},UDim={new=stub},TweenInfo={new=stub},Color3={new=stub,fromRGB=stub},Enum={ScreenInsets={},Font={}}}
for _,file in {"Main.server.luau","HUD.client.luau"} do
 luau.load(fs.readFile(file),{environment=env,injectGlobals=true})()
end
assert(button.Interactable and #replies==1)
now=.75
hold=true
button.Activated:emit()
button.Activated:emit()
assert(not button.Interactable and #replies==2 and replies[2].score==1)
hold=false
now=3
frame:emit()
assert(button.Interactable and replies[3].score==1)
wire.OnClientEvent:emit(replies[2])
attrs.Open=false
changes.Open:emit()
assert(not button.Interactable)
attrs.Season=2
changes.Season:emit()
attrs.Open=true
changes.Open:emit()
assert(button.Interactable)
now=4.2
button.Activated:emit()
assert(replies[#replies].score==1 and replies[#replies].season==2)
button.Activated:emit() -- throttled, should recover after read
assert(not button.Interactable)
now=7
frame:emit()
assert(button.Interactable and replies[#replies].result=="retry")
assert(replies[#replies].score==1)
print("HUD -> remote -> server -> HUD, timeout, stale reply, pause and season OK")
