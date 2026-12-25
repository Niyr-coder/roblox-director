local player=game.Players.LocalPlayer
local RS=game:GetService("ReplicatedStorage")
local Story=require(RS:WaitForChild("Story"))
local remote=RS:WaitForChild("Harbor")
local ui=Instance.new("ScreenGui")
ui.Name="Deriva"
ui.ResetOnSpawn=false
ui.Parent=player:WaitForChild("PlayerGui")
local function row(i,caption,button)
    local v=Instance.new(if button then "TextButton" else "TextLabel")
    v.Text=caption
    v.TextSize=16
    v.TextWrapped=true
    v.Font=Enum.Font.GothamMedium
    v.BackgroundColor3=Color3.fromHex(if button then "235967" else "122837")
    v.TextColor3=Color3.fromHex("FFF2D5")
    v.Size=UDim2.new(.8,0,0,if i==0 then 76 else 42)
    v.Position=UDim2.new(.1,0,0,if i==0 then 8 else 42+i*46)
    v.Visible=i==0
    v.Parent=ui
    return v
end
local text=row(0,"Busca a Vera junto al punto de aparición.",false)
local buttons={}
local rev=-1
local function close()
    for _,v in buttons do v.Visible=false end
end
for i,key in {"fleet","clinic","cancel"} do
    local b=row(i,Story.speak[key] or "Ahora no",true)
    buttons[key]=b
    b.Activated:Connect(function()
        if not b.Visible then return end
        close()
        text.Text="Vuelve a interactuar con Vera para consultar el encargo."
        if key~="cancel" then remote:FireServer(key,rev,player.Character) end
    end)
end
local function show(q,status)
    if q.rev<rev then return end
    rev=q.rev
    close()
    if q.stage=="offer" then
        if status=="choose" then
            text.Text=Story.speak.offer
            for _,b in buttons do b.Visible=true end
        else
            text.Text="Busca a Vera junto al punto de aparición."
        end
    elseif q.stage=="active" then
        text.Text=(if status=="denied" then Story.speak.denied else Story.speak.active).." · "..Story.labels[q.branch]
    elseif q.stage=="report" then text.Text=Story.speak.report
    else text.Text=Story.speak[q.branch.."End"].." · Insignias de sesión: "..q.marks end
end
remote.OnClientEvent:Connect(show)
player.CharacterRemoving:Connect(close)
player.CharacterAdded:Connect(function() task.delay(.25,function() remote:FireServer("read") end) end)
remote:FireServer("read")
