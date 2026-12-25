-- Client adapter. Controls the example actions, not default Roblox movement.
local player = game.Players.LocalPlayer
local Run = game:GetService("RunService")
local Gui = game:GetService("GuiService")
local Input = game:GetService("UserInputService")
local Contexts = require(game.ReplicatedStorage:WaitForChild("Contexts"))
local Motion = require(game.ReplicatedStorage:WaitForChild("Motion"))
local remote = game.ReplicatedStorage:WaitForChild("Bridge")
local ctx = Contexts.new()
local screen = Instance.new("ScreenGui")
screen.Name = "Puente"
screen.ResetOnSpawn = false
screen.Parent = player:WaitForChild("PlayerGui")
local function row(i,text,button)
    local v = Instance.new(if button then "TextButton" else "TextLabel")
    v.Name = "Row"..i
    v.Position = UDim2.fromOffset(12,12+46*i)
    v.Size = UDim2.fromOffset(244,42)
    v.BackgroundColor3 = Color3.fromHex(if button then "27566C" else "132638")
    v.TextColor3 = Color3.fromHex("FAF1D9")
    v.TextSize = 15
    v.TextWrapped = true
    v.Text = text
    v.Parent = screen
    return v
end
local status = row(0,"Esperando personaje",false)
local bag = row(1,"Mochila",true)
local equip = row(2,"Equipar",true)
local film = row(3,"Ver plano",true)
local aim = row(4,"Apuntar",true)
local life,death,saved,heartbeat
local rev,seq,selected,ready,busy,ticket = 0,0,nil,false,false,0
local note = ""
local function restore()
    local owner = saved
    saved = nil
    if not owner or not owner.cam.Parent or owner.cam.CameraType ~= Enum.CameraType.Scriptable then return end
    local cam = owner.cam
    cam.CFrame,cam.Focus,cam.FieldOfView = owner.pose,owner.focus,owner.fov
    if owner.subject and owner.subject.Parent then cam.CameraSubject = owner.subject end
    cam.CameraType = owner.kind
end
local function draw()
    local top,_,canPlay = Contexts.resolve(ctx)
    bag.Visible = ctx.alive and top ~= "film"
    bag.Text = if top=="menu" then "Cerrar mochila" else "Mochila"
    equip.Visible = top=="menu"
    equip.Text = if busy then "Esperando…" elseif not ready then "Consultar estado" elseif selected then "Guardar a Bruma" else "Equipar a Bruma"
    film.Visible = ctx.alive
    film.Text = if top=="film" then "Omitir" else "Ver plano de 3 s"
    aim.Visible = canPlay
    aim.Text = if top=="aim" then "Dejar de apuntar" else "Apuntar"
    status.Text = (if selected then "Bruma equipada" else "Sin compañía").." · "..note
    if Input.PreferredInput == Enum.PreferredInput.Gamepad then
        local current = Gui.SelectedObject
        if not current or (current:IsDescendantOf(screen) and not current.Visible) then
            Gui.SelectedObject = if top=="film" then film elseif ctx.alive then bag else nil
        end
    end
end
local function request(change)
    if busy or not ctx.alive then return end
    busy = true
    ticket += 1
    local mine = ticket
    note = "Consultando"
    draw()
    if change and ready then
        remote:FireServer(1,life,"set",seq+1,rev,if selected then "none" else "bruma-01")
    else
        remote:FireServer(1,life,"read")
    end
    task.delay(3,function()
        if mine == ticket and busy then
            busy,ready = false,false
            note = "Sin confirmar. Consulta de nuevo."
            draw()
        end
    end)
end
local connections = {}
local function on(signal,callback)
    table.insert(connections,signal:Connect(callback))
end
on(remote.OnClientEvent,function(version,char,snap)
    if version~=1 or char~=life or not ctx.alive or snap.seq<seq or snap.rev<rev then return end
    ticket+=1
    seq,rev,selected = snap.seq,snap.rev,snap.equipped
    ready,busy = true,false
    note = ({ready="Listo",applied="Actualizado",denied="Sin permiso",stale="Lista actualizada",unchanged="Sin cambios"})[snap.status] or "Revisa el estado"
    draw() -- Never changes the navigation stack.
end)
local function toggle(name)
    local old = ctx.owners[name]
    if old then Contexts.release(ctx,name,old) else Contexts.take(ctx,name) end
    draw()
end
on(bag.Activated,function()
    if ctx.owners.film then return end
    toggle("menu")
    if ctx.owners.menu and not ready then request(false) end
end)
on(equip.Activated,function() if Contexts.resolve(ctx)=="menu" then request(ready) end end)
on(aim.Activated,function()
    local _,_,enabled = Contexts.resolve(ctx)
    if enabled then toggle("aim") end
end)
local started = 0
on(film.Activated,function()
    toggle("film")
    local key = ctx.owners.film
    if not key then return end
    started = os.clock()
    task.delay(3,function()
        if Contexts.release(ctx,"film",key) then draw() end
    end)
end)
local function retire(c)
    if c~=life then return end
    if death then death:Disconnect() death=nil end
    life=nil
    Contexts.life(ctx,false)
    ticket+=1
    busy,ready,selected=false,false,nil
    note="Esperando personaje"
    restore()
    draw()
end
local function spawn(c)
    if life then retire(life) end
    life=c
    local hum=c:WaitForChild("Humanoid",8)
    if life~=c or player.Character~=c or not hum or hum.Health<=0 then return end
    death=hum.Died:Connect(function() retire(c) end)
    Contexts.life(ctx,true)
    rev,seq=0,0
    request(false)
end
on(player.CharacterRemoving,retire)
on(player.CharacterAdded,spawn)
local length=8
local function exitCamera()
    for _,name in {"aim","film"} do
        local token=ctx.owners[name]
        if token then Contexts.release(ctx,name,token) end
    end
    restore()
    draw()
end
local function render(dt)
    local _,mode = Contexts.resolve(ctx)
    if mode=="default" then
        if saved then restore() end
        return
    end
    local cam=workspace.CurrentCamera
    local root=life and life:FindFirstChild("HumanoidRootPart")
    if not cam or not root or (saved and (saved.cam~=cam or cam.CameraType~=Enum.CameraType.Scriptable)) then
        exitCamera()
        return
    end
    if not saved then
        if cam.CameraType==Enum.CameraType.Scriptable then exitCamera() return end
        saved={cam=cam,kind=cam.CameraType,pose=cam.CFrame,focus=cam.Focus,fov=cam.FieldOfView,subject=cam.CameraSubject}
        cam.CameraType=Enum.CameraType.Scriptable
        length=8
    end
    local pivot=root.Position+Vector3.new(0,1.6,0)
    local a=if Gui.ReducedMotionEnabled then 0 else math.clamp((os.clock()-started)/3,0,1)-.5
    local localOffset=if mode=="film" then Vector3.new(6*a,2,-8) else Vector3.new(1.5,.7,5)
    local offset=root.CFrame:VectorToWorldSpace(localOffset)
    local params=RaycastParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances={life}
    local hit=workspace:Spherecast(pivot,.35,offset,params)
    length=Motion.boom(length,offset.Magnitude,if hit then hit.Distance else nil,.2,9,dt)
    if length<.1 then exitCamera() return end
    local eye=pivot+offset.Unit*length
    cam.CFrame=CFrame.lookAt(eye,if mode=="film" then pivot else pivot+root.CFrame.LookVector*16)
    cam.Focus=CFrame.new(pivot)
    cam.FieldOfView=if mode=="film" then 55 else 62
end
draw()
local binding="Puente_Camera"
Run:BindToRenderStep(binding,Enum.RenderPriority.Camera.Value+1,render)
script.Destroying:Connect(function()
    Run:UnbindFromRenderStep(binding)
    for _,c in connections do c:Disconnect() end
    retire(life)
    screen:Destroy()
end)
if player.Character then task.spawn(spawn,player.Character) end
