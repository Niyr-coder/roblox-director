-- Standalone preview. No server state or purchases.
local Run = game:GetService("RunService")
local player = game.Players.LocalPlayer
local Clock = require(game.ReplicatedStorage:WaitForChild("Clock"))
local ui = Instance.new("ScreenGui")
ui.Name = "Marea"
ui.ResetOnSpawn = false
ui.Parent = player:WaitForChild("PlayerGui")
local b = Instance.new("TextButton")
b.Size = UDim2.fromOffset(230, 48)
b.AnchorPoint = Vector2.new(0.5, 1)
b.Position = UDim2.new(0.5, 0, 1, -12)
b.Text = "Ver faro · 6 s"
b.TextSize = 18
b.Font = Enum.Font.GothamBold
b.BackgroundColor3 = Color3.fromHex("132440")
b.TextColor3 = Color3.fromHex("FFE8AB")
b.Parent = ui
Instance.new("UICorner", b)
local image = Instance.new("ImageLabel")
image.Image = script:GetAttribute("Atlas") or ""
image.ResampleMode = Enum.ResamplerMode.Pixelated
image.ImageRectSize = Vector2.new(48, 48)
image.BackgroundTransparency = 1
image.Size = UDim2.fromOffset(144, 144)
image.Position = UDim2.fromOffset(12, 8)
image.Visible = false
image.Parent = ui
local session = Clock.new()
local binding = "MareaLocalCamera"
local stop = nil
local origin = Vector3.new(0, 0, -30)
local function start()
	local cam = workspace.CurrentCamera
	if not cam or session.active or cam.CameraType == Enum.CameraType.Scriptable then
		return
	end
	local id = Clock.acquire(session)
	local typ, focus, pose, fov, subject = cam.CameraType, cam.Focus, cam.CFrame, cam.FieldOfView, cam.CameraSubject
	local function finish()
		if not Clock.release(session, id) then
			return
		end
		Run:UnbindFromRenderStep(binding)
		stop = nil
		if cam.Parent and cam.CameraType == Enum.CameraType.Scriptable then
			cam.FieldOfView = fov
			cam.CFrame = pose
			cam.Focus = focus
			if subject and subject.Parent then
				cam.CameraSubject = subject
			end
			cam.CameraType = typ
		end
		image.Visible = false
		b.Text = "Ver faro · 6 s"
	end
	stop = finish
	cam.CameraType = Enum.CameraType.Scriptable
	local startTime = os.clock()
	local last = -1
	Run:BindToRenderStep(binding, Enum.RenderPriority.Camera.Value + 1, function()
		if session.generation ~= id or not session.active then
			return
		end
		local t = os.clock() - startTime
		local shot, u = Clock.shot(t)
		if shot == 0 or cam ~= workspace.CurrentCamera or cam.CameraType ~= Enum.CameraType.Scriptable then
			finish()
			return
		end
		if game:GetService("GuiService").ReducedMotionEnabled then
			u = 0.5
		end
		local pos = if shot == 1
			then Vector3.new(34 - 12 * u, 16, 47)
			elseif shot == 2 then Vector3.new(13, 21 + 3 * u, 18 - 4 * u)
			else Vector3.new(-17 - 16 * u, 14 + 10 * u, 28 + 14 * u)
		local aim = origin + Vector3.new(0, if shot == 2 then 22 else 12, 0)
		cam.CFrame = CFrame.lookAt(origin + pos, aim)
		cam.Focus = CFrame.new(aim)
		cam.FieldOfView = if shot == 2 then 40 else 48
		if last ~= shot then
			b.Text = "Saltar · plano " .. shot .. "/3"
			last = shot
		end
		if image.Image ~= "" and image.IsLoaded then
			local x, y = Clock.sprite(shot, t - (shot - 1) * 2)
			image.ImageRectOffset = Vector2.new(x, y)
			image.Visible = true
		end
	end)
end
local function cancel()
	if stop then
		stop()
	end
end
b.Activated:Connect(function()
	if stop then
		cancel()
	else
		start()
	end
end)
player.CharacterRemoving:Connect(cancel)
ui.Destroying:Connect(cancel)
script.Destroying:Connect(cancel)
