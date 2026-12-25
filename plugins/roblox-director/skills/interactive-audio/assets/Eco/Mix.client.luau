local Players = game:GetService("Players")
local Gui = game:GetService("GuiService")
local Locale = game:GetService("LocalizationService")
local shared = game:GetService("ReplicatedStorage"):WaitForChild("Eco")
local policy = require(shared:WaitForChild("Policy"))
local translate = require(shared:WaitForChild("Catalog"))
local player = Players.LocalPlayer
local screen = Instance.new("ScreenGui")
screen.Name = "Eco"
screen.ResetOnSpawn = false
screen.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
screen.Parent = player:WaitForChild("PlayerGui")
local panel = Instance.new("ScrollingFrame")
panel.AnchorPoint = Vector2.new(.5, 0)
panel.Position = UDim2.fromScale(.5, .04)
panel.Size = UDim2.fromScale(.9, .24)
panel.BackgroundColor3 = Color3.fromRGB(13, 25, 40)
panel.AutomaticCanvasSize = Enum.AutomaticSize.Y
panel.CanvasSize = UDim2.new()
panel.ScrollingDirection = Enum.ScrollingDirection.Y
panel.Parent = screen
local label = Instance.new("TextLabel")
label.BackgroundTransparency = 1
label.Position = UDim2.fromOffset(10, 6)
label.Size = UDim2.new(1, -24, 0, 0)
label.AutomaticSize = Enum.AutomaticSize.Y
label.TextWrapped = true
label.AutoLocalize = false
label.Font = Enum.Font.GothamMedium
label.TextSize = 21
label.TextColor3 = Color3.new(1, 1, 1)
label.Parent = panel
local function make(kind, parent)
	local obj = Instance.new(kind)
	obj.Parent = parent
	return obj
end
local function connect(source, target)
	local wire = make("Wire", screen)
	wire.SourceInstance = source
	wire.TargetInstance = target
	return wire
end
local function sound(key, loop)
	local audio = make("AudioPlayer", screen)
	audio.Looping = loop
	local id = shared:GetAttribute(key)
	if typeof(id) == "string" and id:match("^rbxassetid://[1-9]%d*$") then
		audio.Asset = id
	end
	return audio
end
local output = make("AudioDeviceOutput", screen)
local music = sound("MusicAsset", true)
local bell = sound("BellAsset", false)
local bed = make("AudioFader", screen)
local fx = make("AudioFader", screen)
bed.Volume, fx.Volume = 0, 0
connect(music, bed)
connect(bed, output)
connect(bell, fx)
local emitter = Instance.new("AudioEmitter")
emitter.AudioInteractionGroup = "EcoPier"
emitter:SetDistanceAttenuation({[0]=1,[12]=1,[45]=.35,[90]=0})
local emitterWire = connect(fx, emitter)
local listener = Instance.new("AudioListener")
listener.AudioInteractionGroup = "EcoPier"
local listenerWire = connect(listener, output)
local function gain(key, fallback)
	local value = script:GetAttribute(key)
	return typeof(value) == "number" and value or fallback
end
local consumed = 0
-- Mantener las instancias propias fuera de un objeto que vaya a destruirse.
local function follow(obj, parent)
	if obj.Parent == parent then return obj end
	local ok = pcall(function() obj.Parent = parent end)
	if ok then return obj end
	local fresh = Instance.new(obj.ClassName)
	fresh.AudioInteractionGroup = "EcoPier"
	if fresh:IsA("AudioEmitter") then
		fresh:SetDistanceAttenuation({[0]=1,[12]=1,[45]=.35,[90]=0})
		emitterWire.TargetInstance = fresh
	else
		listenerWire.SourceInstance = fresh
	end
	fresh.Parent = parent
	return fresh
end
local previous = ""
local tickTime = 0
local connection = game:GetService("RunService").Heartbeat:Connect(function(dt)
	tickTime += dt
	if tickTime < .1 then return end
	tickTime = 0
	local part = workspace:FindFirstChild("EcoBeacon")
	local camera = workspace.CurrentCamera
	listener = follow(listener, camera)
	emitter = follow(emitter, part)
	local now = workspace:GetServerTimeNow()
	local at = shared:GetAttribute("Signal") or 0
	local active, play = policy.cue(now, at, consumed, bell.IsReady and part ~= nil and camera ~= nil)
	local lang = policy.language(script:GetAttribute("Locale") or Locale.RobloxLocaleId)
	local key = active and "Alert" or "Idle"
	local token = lang .. key
	if token ~= previous then
		previous = token
		label.Text = translate(lang, key)
		panel.CanvasPosition = Vector2.zero
	end
	local prompt = part and part:FindFirstChildOfClass("ProximityPrompt")
	if prompt and prompt:GetAttribute("EcoLanguage") ~= lang then
		prompt.AutoLocalize = false
		prompt.ActionText = translate(lang, "Action")
		prompt.ObjectText = translate(lang, "Pier")
		prompt:SetAttribute("EcoLanguage", lang)
	end
	panel.BackgroundTransparency = .12 * Gui.PreferredTransparency
	bed.Volume = policy.gain(gain("Music", .25), active and .35 or 1)
	fx.Volume = policy.gain(gain("Effects", .6), 1)
	if play then
		consumed = at
		bell.TimePosition = 0
		bell:Play()
	elseif not active and bell.IsPlaying then
		bell:Stop()
	end
	local epoch = shared:GetAttribute("Epoch")
	if epoch and music.IsReady and not music.IsPlaying then
		local position = policy.phase(now, epoch, music.TimeLength)
		if position then
			music.TimePosition = position
			music:Play()
		end
	end
end)
script.Destroying:Connect(function()
	connection:Disconnect()
	emitter:Destroy()
	listener:Destroy()
	screen:Destroy()
end)
