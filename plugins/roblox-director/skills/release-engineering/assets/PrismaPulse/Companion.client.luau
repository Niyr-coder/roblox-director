-- The public server-owned highlight indicates a cosmetic. Never grants a pet.
local Players = game:GetService("Players")
local Run = game:GetService("RunService")
local Gui = game:GetService("GuiService")
local RS = game:GetService("ReplicatedStorage")
local V = require(RS:WaitForChild("Visibility", 10))
local resource = RS:WaitForChild("Lumen", 10)
if not resource then
	warn("Lumen: using equipment highlight")
	return
end
local ok, asset = pcall(require, resource)
if not ok or type(asset) ~= "table" or asset.version ~= 1 then
	warn("Lumen unavailable")
	return
end
local active, levels = {}, {}
local function build(lod)
	local model = Instance.new("Model")
	model.Name = "Lumen_" .. lod
	model.WorldPivot = CFrame.new()
	for _, a in asset.parts do
		if lod == "near" or a[10] == 1 or a[1] == "lure" then
			local p = Instance.new("Part")
			p.Name = a[1]
			local mesh = Instance.new("SpecialMesh")
			mesh.MeshType = Enum.MeshType.Sphere
			p.Anchored = true
			p.CanCollide = false
			p.CanTouch = false
			p.CanQuery = false
			p.CastShadow = false
			p.Material = if a[1] == "beacon" then Enum.Material.Neon else Enum.Material.SmoothPlastic
			p.Color = Color3.fromHex(asset.materials[a[8]])
			p.Size = Vector3.new(1, 1, 1)
			mesh.Scale = Vector3.new(a[5] * 0.52, a[7] * 0.52, a[6] * 0.52)
			mesh.Parent = p
			p.CFrame = CFrame.new(0.52 * a[2], 0.52 * a[4], 0.52 * a[3]) * CFrame.Angles(0, 0, -math.rad(a[9]))
			p.Parent = model
		end
	end
	return model
end
local function refresh()
	local cam = workspace.CurrentCamera
	if not cam then
		return
	end
	local candidates, roots = {}, {}
	for _, player in Players:GetPlayers() do
		local ch = player.Character
		local root = ch and ch:FindFirstChild("HumanoidRootPart")
		if root and ch:FindFirstChild("PrismaLumen") then
			local id = player.UserId
			roots[id] = root
			table.insert(candidates, {
				id = id,
				own = player == Players.LocalPlayer,
				distance = (root.Position - cam.CFrame.Position).Magnitude,
			})
		end
	end
	local nextLevels = V.choose(candidates, levels)
	for id, entry in active do
		if nextLevels[id] ~= levels[id] or roots[id] ~= entry.root then
			entry.model:Destroy()
			active[id] = nil
		end
	end
	for id, lod in nextLevels do
		if not active[id] then
			local model = build(lod)
			model:PivotTo(roots[id].CFrame * CFrame.new(2, 1, 0.8))
			model.Parent = workspace
			active[id] = { model = model, root = roots[id] }
		end
	end
	levels = nextLevels
end
local scan, far = 0, 0
local conn = Run.RenderStepped:Connect(function(dt)
	scan -= dt
	far -= dt
	if scan <= 0 then
		refresh()
		scan = 0.25
	end
	local now = os.clock()
	for id, e in active do
		if e.root.Parent and (levels[id] == "near" or far <= 0) then
			local y = if Gui.ReducedMotionEnabled then 0 else 0.11 * math.sin(now * 2.2 + id % 13)
			local goal = e.root.CFrame * CFrame.new(2, 1 + y, 0.8)
			local cf = e.model:GetPivot()
			if (cf.Position - goal.Position).Magnitude > 10 or levels[id] == "far" or Gui.ReducedMotionEnabled then
				e.model:PivotTo(goal)
			else
				e.model:PivotTo(cf:Lerp(goal, 1 - math.exp(-10 * dt)))
			end
		end
	end
	if far <= 0 then
		far = 0.1
	end
end)
script.Destroying:Connect(function()
	conn:Disconnect()
	for _, e in active do
		e.model:Destroy()
	end
end)
