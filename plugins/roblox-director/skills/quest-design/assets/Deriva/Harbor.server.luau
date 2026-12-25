-- Example server. All players share geometry, each owns a separate quest.
local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local World=require(script.Parent.World)
local Story=require(RS:WaitForChild("Story"))
local Quest=require(script.Parent.Quest)
local remote=RS:WaitForChild("Harbor")
local layout=World.make(script:GetAttribute("Seed") or 147,5)
local gap=26
local function point(id)
    local x,z=World.coords(id,layout.size)
    return Vector3.new(x*gap,0,z*gap)
end
local map=Instance.new("Folder")
map.Name="Archipelago"
local function part(name,pos,size,color)
    local p=Instance.new("Part")
    p.Name=name
    p.Anchored=true
    p.Size=size
    p.CFrame=CFrame.new(pos)
    p.Color=Color3.fromHex(color)
    p.Parent=map
    return p
end
for id,neighbors in layout.edges do
    local at=point(id)
    part("Dock_"..id,at-Vector3.yAxis,Vector3.new(15,2,15),"386678")
    for _,j in neighbors do
        if j>id then
            local delta=point(j)-at
            local size=if delta.X~=0 then Vector3.new(12,1,6) else Vector3.new(6,1,12)
            part("Link_"..id.."_"..j,at+delta/2-Vector3.yAxis*.5,size,"AC7656")
        end
    end
end
local posts={}
local function station(id,name,color)
    local p=part(name,point(id)+Vector3.new(5,2,4),Vector3.new(2,4,2),color)
    p.Material=Enum.Material.Neon
    local prompt=Instance.new("ProximityPrompt")
    prompt.ActionText="Interactuar"
    prompt.ObjectText=name
    prompt.MaxActivationDistance=10
    prompt.RequiresLineOfSight=true
    prompt.Parent=p
    posts[id]=p
end
station(1,"Vera","F4DE88")
station(layout.targets.fleet,"Flota","79F1D3")
station(layout.targets.clinic,"Clínica","FF8C86")
local sessions={}
local function register(player)
    if not sessions[player] then
        sessions[player]={state=Quest.new(layout.key,Story.revision),last=-math.huge}
    end
end
Players.PlayerAdded:Connect(register)
Players.PlayerRemoving:Connect(function(p) sessions[p]=nil end)
for _,p in Players:GetPlayers() do register(p) end
local function admit(player)
    local session=sessions[player]
    local now=os.clock()
    if not session or now-session.last<.15 then return nil end
    session.last=now
    return session.state
end
local function send(player,q,status)
    remote:FireClient(player,Quest.snapshot(q),status)
end
local ray=RaycastParams.new()
ray.FilterType=Enum.RaycastFilterType.Include
ray.FilterDescendantsInstances={map}
local function near(player,post)
    local character=player.Character
    local hum=character and character:FindFirstChildOfClass("Humanoid")
    local root=character and character:FindFirstChild("HumanoidRootPart")
    if not root or not hum or hum.Health<=0 or not post:IsDescendantOf(workspace)
        or not post.ProximityPrompt.Enabled then return false end
    local delta=post.Position-root.Position
    if not (delta.Magnitude<=10) then return false end
    local hit=workspace:Raycast(root.Position,delta,ray)
    return not hit or hit.Instance==post
end
for id,post in posts do
    post.ProximityPrompt.Triggered:Connect(function(player)
        local q=admit(player)
        if not q or not near(player,post) then return end
        if id==1 and q.stage=="offer" then send(player,q,"choose") return end
        if q.stage=="done" then send(player,q,"done") return end
        local _,status=Quest.advance(q,layout.key,Story.revision,layout.targets,q.rev,id,
            if id==1 then "report" else "light")
        send(player,q,status)
    end)
end
remote.OnServerEvent:Connect(function(player,verb,rev,life)
    local q=admit(player)
    if not q then return end
    if verb=="read" then send(player,q,"read") return end
    if life~=player.Character or (verb~="fleet" and verb~="clinic") then return end
    if not near(player,posts[1]) then send(player,q,"far") return end
    local _,status=Quest.advance(q,layout.key,Story.revision,layout.targets,rev,1,verb)
    send(player,q,status)
end)
map.Parent=workspace
