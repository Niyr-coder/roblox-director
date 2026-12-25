local players = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")
local run = game:GetService("RunService")
local gui = game:GetService("GuiService")
local player = players.LocalPlayer
local m = require(rs:WaitForChild("Motion"))
local wire = rs:WaitForChild("Pulse")
local s = m.new()
local hud = Instance.new("ScreenGui")
hud.ResetOnSpawn = false
hud.Name = "Pulso"
hud.Parent = player:WaitForChild("PlayerGui")
local panel = Instance.new("Frame")
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.fromScale(0.5, 0.025)
panel.Size = UDim2.new(0.94, 0, 0, 139)
panel.BackgroundColor3 = Color3.fromRGB(15, 38, 60)
panel.Parent = hud
local constraint = Instance.new("UISizeConstraint")
constraint.MaxSize = Vector2.new(560, 139)
constraint.Parent = panel
local function control(title, x, y, w, h, button)
	local l = Instance.new(if button then "TextButton" else "TextLabel")
	l.Size = UDim2.new(w, -4, 0, h)
	l.Position = UDim2.new(x, 2, 0, y)
	l.BackgroundColor3 = if button then Color3.fromRGB(32, 87, 102) else panel.BackgroundColor3
	l.TextColor3 = Color3.fromRGB(253, 241, 201)
	l.Text = title
	l.TextScaled = true
	l.TextWrapped = true
	l.Font = Enum.Font.GothamMedium
	local cap = Instance.new("UITextSizeConstraint")
	cap.MaxTextSize = 16
	cap.Parent = l
	l.Parent = panel
	return l
end
local label = control("PULSO · Elige una respuesta de prueba", 0, 0, 1, 37, false)
local folder = Instance.new("Folder")
folder.Name = "PulseLocal"
folder.Parent = workspace
local function part(size, col)
	local obj = Instance.new("Part")
	obj.Anchored = true
	obj.CanCollide = false
	obj.CanQuery = false
	obj.CanTouch = false
	obj.CastShadow = false
	obj.Material = Enum.Material.Neon
	obj.Size = size
	obj.Color = col
	obj.Parent = folder
	return obj
end
local gold = Color3.fromRGB(255, 182, 63)
local aqua = Color3.fromRGB(66, 224, 201)
local core = part(Vector3.one * 1.6, gold)
core.Shape = Enum.PartType.Ball
local pool = {}
for i = 1, 18 do
	local o = part(Vector3.new(0.13, 0.32, 0.13), if i % 2 == 0 then aqua else gold)
	o.Transparency = 1
	pool[i] = o
end
local sound = Instance.new("Sound")
sound.Volume = 0.35
sound.Parent = hud
local function play(name)
	local id = script:GetAttribute(name)
	if typeof(id) == "string" and string.match(id, "^%d+$") then
		sound:Stop()
		sound.SoundId = "rbxassetid://" .. id
		sound:Play()
	end
end
local quiet = false
local function reduced()
	return quiet or gui.ReducedMotionEnabled
end
local time = 0
local x, v = 0, 0
local function clear()
	sound:Stop()
	for _, o in pool do
		o.Transparency = 1
	end
	x, v = 0, 0
end
local function message(msg)
	label.Text = msg .. "  ·  Pulsos confirmados: " .. s.bursts
end
for i, pair in { { "Normal", "fast" }, { "Lenta", "slow" }, { "Rechazo", "deny" }, { "Tardía", "late" } } do
	local b = control(pair[1], (i - 1) * 0.25, 39, 0.25, 44, true)
	b.Activated:Connect(function()
		clear()
		local id = m.start(s, os.clock())
		message("Esperando al servidor")
		wire:FireServer(id, pair[2])
	end)
end
local cancel = control("Cancelar vista", 0, 89, 0.5, 44, true)
local toggle = control("Reducir movimiento", 0.5, 89, 0.5, 44, true)
local function stop()
	m.stop(s)
	clear()
	message("Vista cancelada")
end
cancel.Activated:Connect(stop)
local removal = player.CharacterRemoving:Connect(stop)
toggle.Activated:Connect(function()
	quiet = not quiet
	toggle.Text = if quiet then "Usar ajuste del sistema" else "Reducir movimiento"
	clear()
end)
local connection = wire.OnClientEvent:Connect(function(seq, ok)
	local state = m.resolve(s, seq, os.clock(), ok)
	if state == "skip" then
		return
	end
	if state == "hit" then
		time = os.clock()
		message("Pulso confirmado")
		if not reduced() then
			v = 27
		end
		play("HitAudio")
	elseif state == "denied" then
		play("NoAudio")
		message("Rechazado")
	else
		message("Tiempo agotado")
	end
end)
local step = run.RenderStepped:Connect(function(dt)
	local now = os.clock()
	local old = s.phase
	local phase = m.tick(s, now)
	if phase == "timeout" and phase ~= old then
		message("Tiempo agotado")
	end
	local cam = workspace.CurrentCamera
	if not cam then
		return
	end
	local origin = cam.CFrame * CFrame.new(0, -1.2, -12)
	local t = now - time
	local low = reduced()
	if low then
		x, v = 0, 0
	else
		x, v = m.spring(x, v, if phase == "pending" then -0.17 else 0, 14, dt)
	end
	core.CFrame = origin
	core.Size = Vector3.one * math.max(0.4, 1.6 + x)
	core.Color = if phase == "hit" then aqua elseif phase == "denied" then Color3.fromRGB(190, 94, 94) else gold
	for i, o in pool do
		if not low and phase == "hit" and t < 0.8 then
			local a, b, c = m.point(i, #pool, t)
			o.CFrame = origin * CFrame.new(a, b, c) * CFrame.Angles(t * 5, i, t * 6)
			o.Transparency = math.clamp(t / 0.8, 0, 1)
		elseif o.Transparency ~= 1 then
			o.Transparency = 1
		end
	end
end)
script.Destroying:Connect(function()
	removal:Disconnect()
	step:Disconnect()
	connection:Disconnect()
	hud:Destroy()
	folder:Destroy()
end)
