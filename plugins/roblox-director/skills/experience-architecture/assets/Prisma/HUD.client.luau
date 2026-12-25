local RS=game:GetService("ReplicatedStorage")
local gui=game:GetService("GuiService")
local TS=game:GetService("TweenService")
local R=require(RS:WaitForChild("PrismaRules"))
local wire=RS:WaitForChild("PrismaRemote")
local function create(kind,parent,props)
 local o=Instance.new(kind)
 for k,v in props do o[k]=v end
 o.Parent=parent
 return o
end
local function round(o) create("UICorner",o,{CornerRadius=UDim.new(0,10)}) end
local screen=create("ScreenGui",game.Players.LocalPlayer:WaitForChild("PlayerGui"),{Name="Prisma",ResetOnSpawn=false,ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets})
local navy=Color3.fromRGB(13,37,53)
local mint=Color3.fromRGB(109,240,200)
local gold=Color3.fromRGB(255,205,98)
local card=create("Frame",screen,{Size=UDim2.new(0.85,0,0.68,0),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.48),BackgroundColor3=navy})
round(card)
create("UISizeConstraint",card,{MaxSize=Vector2.new(490,310)})
local function label(kind,y,h,txt)
 local l=create(kind,card,{Position=UDim2.fromScale(.06,y),Size=UDim2.fromScale(.88,h),BackgroundTransparency=1,Text=txt,TextScaled=true,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1)})
 create("UITextSizeConstraint",l,{MaxTextSize=23})
 return l
end
local title=label("TextLabel",.04,.13,"PUERTO PRISMA")
local score=label("TextLabel",.19,.1,"Buscando el faro…")
local track=create("Frame",card,{Position=UDim2.fromScale(.08,.37),Size=UDim2.fromScale(.84,.09),BackgroundColor3=Color3.fromRGB(56,92,112),BorderSizePixel=0})
local zone=create("Frame",track,{AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,0),BackgroundColor3=mint,BorderSizePixel=0,Visible=false})
local ray=create("Frame",track,{Size=UDim2.new(0,5,1.6,0),AnchorPoint=Vector2.new(.5,.5),BackgroundColor3=gold,BorderSizePixel=0,Visible=false,ZIndex=2})
local hint=label("TextLabel",.51,.14,"Captura al cruzar el centro")
local snap=label("TextButton",.70,.23,"Conectando…")
snap.BackgroundTransparency=0
snap.BackgroundColor3=mint
snap.TextColor3=navy
round(snap)
local last,pending,tween,mode
local sentAt=-10
local msgs={hit="¡Luz capturada! +1",miss="Fuera del centro · vuelve a intentar",used="Espera la siguiente vuelta",wait="Demasiado pronto",changed="Edición actualizada",closed="Entrada cerrada"}
local function draw()
 snap.Interactable=not pending and last~=nil and last.open
 snap.Selectable=snap.Interactable
 snap.Text=if pending then "Comprobando…" elseif not last then "Conectando…" elseif last.open then "Capturar luz" else "Pausa"
 snap.BackgroundColor3=if snap.Interactable then mint else Color3.fromRGB(152,178,185)
 if snap.Interactable and game:GetService("UserInputService").GamepadEnabled and not gui.SelectedObject then gui.SelectedObject=snap end
end
local function read()
 sentAt=os.clock()
 wire:FireServer(R.protocol,"read",pending)
end
wire.OnClientEvent:Connect(function(data)
 if data.v~=R.protocol or data.result=="version" then
  hint.Text="Actualiza la sesión"
  last={rev=math.huge,open=false}
  pending=nil
  draw()
  return
 end
 if last and data.rev<=last.rev then return end
 last=data
 if pending and data.seq>=pending then pending=nil end
 mode=R.modes[data.season]
 ray.Visible=data.open
 zone.Visible=data.open
 if mode then zone.Size=UDim2.fromScale(mode.width,1) end
 title.Text="PUERTO PRISMA  /  "..(mode and mode.name or "Pausa")
 score.Text=string.format("Luces %d   ·   Récord %d   ·   %s",data.score,data.best,data.status)
 if data.result~="sync" then
  if tween then tween:Cancel() end
  zone.BackgroundColor3=mint
  hint.Text=msgs[data.result] or "Sin captura · vuelve a intentar"
  if data.result=="hit" and not gui.ReducedMotionEnabled then
   zone.BackgroundColor3=gold
   tween=TS:Create(zone,TweenInfo.new(.32),{BackgroundColor3=mint})
   tween:Play()
  end
 end
 draw()
end)
snap.Activated:Connect(function()
 if pending or not last or not last.open then return end
 pending=last.seq+1
 sentAt=os.clock()
 draw()
 wire:FireServer(R.protocol,"snap",pending,last.season)
end)
draw()
read()
game:GetService("RunService").RenderStepped:Connect(function()
 if mode and last.open then
  local x=R.beam(workspace:GetServerTimeNow(),mode)
  ray.Position=UDim2.fromScale(x,.5)
 end
 local age=os.clock()-sentAt
 if pending and age>2 then
  hint.Text="Consultando la última captura"
  read()
 elseif not last and age>3 then read() end
end)
