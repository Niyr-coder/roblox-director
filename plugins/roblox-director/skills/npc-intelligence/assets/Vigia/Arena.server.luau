local Players = game:GetService("Players")
local Run = game:GetService("RunService")
local Paths = game:GetService("PathfindingService")
local B = require(script.Parent.Brain)
local C = require(script.Parent.Combat)
local remote = game.ReplicatedStorage:WaitForChild("Action")
local map = workspace:WaitForChild("Map")
local filter = RaycastParams.new()
filter.FilterType = Enum.RaycastFilterType.Include
filter.FilterDescendantsInstances = { map }
local home = Vector3.new(0, 3, -20)
local function flat(p)
	return Vector3.new(p.X, 3, p.Z)
end
local function clear(a, b)
	return (a - b).Magnitude < 0.01 or not workspace:Raycast(a, b - a, filter)
end
local function actor(name, pos, color, size)
	local body = Instance.new("Part")
	body.Anchored = true
	body.CanCollide = false
	body.CanQuery = false
	body.CanTouch = false
	body.Name = name
	body.Size = Vector3.one * size
	body.Shape = Enum.PartType.Ball
	body.Position = pos
	body.Color = color
	body.Material = Enum.Material.Neon
	body.Parent = workspace
	local gui = Instance.new("BillboardGui")
	gui.Size = UDim2.fromOffset(235, 42)
	gui.StudsOffset = Vector3.new(0, size * 0.65 + 1, 0)
	gui.Parent = body
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.TextSize = 15
	label.Font = Enum.Font.GothamBold
	label.TextColor3 = Color3.new(1, 1, 1)
	label.BackgroundTransparency = 0.25
	label.BackgroundColor3 = Color3.fromHex("142639")
	label.Parent = gui
	return { body = body, label = label, generation = 0, nextPath = 0, points = {}, idx = 1, expires = 0 }
end
local function cancel(a)
	a.generation += 1
	a.points = {}
	a.nextPath = 0
	a.busy = false
	a.goal = nil
end
local inflight = 0
local function move(a, goal, t, dt, speed, stop)
	local pos = a.body.Position
	goal = flat(goal)
	a.currentGoal = goal
	if (pos - goal).Magnitude <= stop then
		return
	end
	local nextPos = goal
	local function free(b)
		local diff = b - pos
		return diff.Magnitude < 0.01 or not workspace:Spherecast(pos, a.body.Size.X / 2, diff, filter)
	end
	if not free(goal) then
		if a.goal and (a.goal - goal).Magnitude > 8 then
			cancel(a)
		end
		if t >= a.nextPath and not a.busy and inflight < 4 then
			a.nextPath = t + 0.75
			a.busy = true
			inflight += 1
			a.goal = goal
			local ticket = a.generation
			task.spawn(function()
				local ok, points = pcall(function()
					local path =
						Paths:CreatePath({ AgentRadius = 2.5, AgentHeight = 5, AgentCanJump = false, WaypointSpacing = 4 })
					path:ComputeAsync(pos, goal)
					if path.Status == Enum.PathStatus.Success then
						return path:GetWaypoints()
					end
					return {}
				end)
				inflight -= 1
				if a.generation ~= ticket then
					return
				end
				a.busy = false
				if ok and B.routeValid(ticket, a.generation, os.clock() - t, (a.currentGoal - goal).Magnitude) then
					a.points = points
					a.idx = 2
					a.expires = os.clock() + 2
				end
			end)
		end
		if t > a.expires then
			return
		end
		while a.points[a.idx] and (flat(a.points[a.idx].Position) - pos).Magnitude < 0.8 do
			a.idx += 1
		end
		if not a.points[a.idx] then
			return
		end
		nextPos = flat(a.points[a.idx].Position)
	elseif a.goal then
		cancel(a)
	end
	local dir = nextPos - pos
	if dir.Magnitude < 0.01 then
		return
	end
	local dest = pos + dir.Unit * math.min(dir.Magnitude, dt * speed)
	if free(dest) then
		a.body.Position = dest
	end
end
local cold = Color3.fromHex("FF745A")
local boss = actor("Vigia", home, cold, 4)
local mind = B.new()
local hp, revive, last, patrol = 100, 0, home, 1
local patrols = { Vector3.new(17, 3, -20), Vector3.new(-17, 3, -20) }
local party = {}
local function remove(p)
	local a = party[p]
	if a then
		cancel(a.pet)
		a.pet.body:Destroy()
		party[p] = nil
	end
end
local function spawn(p, char)
	remove(p)
	local root = char:WaitForChild("HumanoidRootPart", 8)
	if p.Parent ~= Players or p.Character ~= char or not root or not root.Parent then
		return
	end
	remove(p)
	local pet = actor("Bruma", flat(root.Position), Color3.fromHex("75DFFF"), 2)
	party[p] = { char = char, pet = pet, stats = C.new(os.clock()), root = root }
end
local function register(p)
	p.CharacterAdded:Connect(function(c)
		spawn(p, c)
	end)
	p.CharacterRemoving:Connect(function(c)
		if party[p] and party[p].char == c then
			remove(p)
		end
	end)
	if p.Character then
		task.spawn(spawn, p, p.Character)
	end
end
Players.PlayerAdded:Connect(register)
Players.PlayerRemoving:Connect(remove)
for _, p in Players:GetPlayers() do
	register(p)
end
local function living(a)
	if not a or not a.root.Parent then
		return nil
	end
	local hum = a.char:FindFirstChildOfClass("Humanoid")
	local pos = a.root.Position
	if hum and hum.Health > 0 and math.abs(pos.Y - 3) <= 7 and math.abs(pos.X) < 39 and math.abs(pos.Z) < 39 then
		return hum
	end
	return nil
end
local function notify(p, msg)
	remote:FireClient(p, msg)
end
local function knock(a, power)
	local dir = flat(a.root.Position) - boss.body.Position
	if dir.Magnitude > 0.01 and not a.root.Anchored then
		a.root:ApplyImpulse(dir.Unit * a.root.AssemblyMass * power)
	end
end
remote.OnServerEvent:Connect(function(p, char, seq, key)
	local a = party[p]
	local t = os.clock()
	if not a or char ~= a.char or not living(a) or not C.accept(a.stats, t, seq, key) then
		return
	end
	if key == "Guard" then
		notify(p, "Guardia · 0,8 s")
		return
	end
	if hp <= 0 then
		notify(p, "Ronda en pausa")
		return
	end
	local from = a.root.Position
	local dir = boss.body.Position - from
	local dot = if dir.Magnitude < 0.01 then 1 else a.root.CFrame.LookVector:Dot(dir.Unit)
	local damage = C.hit(key, dir.Magnitude, dot, clear(from, boss.body.Position))
	if damage == 0 then
		notify(p, "Fuera de alcance, ángulo o visión")
		return
	end
	hp = math.max(0, hp - damage)
	notify(p, "Impacto · " .. damage .. "   /   Vigía " .. hp)
	if hp == 0 then
		cancel(boss)
		B.think(mind, t, 0, {})
		revive = t + 5
	end
end)
local prompt = map.Beacon:WaitForChild("ProximityPrompt")
local beaconReady = 0
prompt.Triggered:Connect(function(p)
	local a = party[p]
	local t = os.clock()
	local hum = living(a)
	if not hum or not prompt.Enabled or t < beaconReady or hum.Health >= hum.MaxHealth then
		return
	end
	local pos = a.root.Position
	local d = map.Beacon.Position - pos
	if d.Magnitude > 9 then
		return
	end
	local hit = workspace:Raycast(pos, d, filter)
	if hit and hit.Instance ~= map.Beacon then
		return
	end
	beaconReady = t + 8
	hum.Health = math.min(hum.MaxHealth, hum.Health + 30)
	notify(p, "Baliza · curación compartida en recarga")
end)
local committedCharacter = nil
local elapsed = 0
Run.Heartbeat:Connect(function(dt)
	elapsed += dt
	if elapsed < 0.1 then
		return
	end
	dt = math.min(elapsed, 0.2)
	elapsed = 0
	local t = os.clock()
	if hp <= 0 and t >= revive then
		hp = 100
		boss.body.Position = home
		mind = B.new()
		last = home
	end
	local senses, targets = {}, {}
	local origin = boss.body.Position
	for p, a in party do
		local hum = living(a)
		if not hum then
			continue
		end
		local pos = a.root.Position
		local distance = (origin - pos).Magnitude
		local visible = distance <= 52 and clear(origin, pos)
		table.insert(senses, { id = p.UserId, distance = distance, visible = visible })
		targets[p.UserId] = { player = p, a = a, pos = pos, hum = hum, visible = visible }
	end
	local previous = mind.mode
	local mode = B.think(mind, t, hp, senses)
	local victim = targets[mind.id]
 if mode == "Windup" and previous ~= "Windup" then
  committedCharacter = if victim then victim.a.char else nil
 elseif mode == "Strike" and victim and victim.a.char ~= committedCharacter then
  victim = nil
 end
	if victim and victim.visible and (mode == "Chase" or mode == "Windup") then
		last = flat(victim.pos)
	end
	if mode == "Chase" or mode == "Search" then
		move(boss, last, t, dt, 8, 1)
	elseif mode == "Patrol" then
		if (origin - patrols[patrol]).Magnitude < 2 then
			patrol = 3 - patrol
		end
		move(boss, patrols[patrol], t, dt, 5, 1)
	elseif mode == "Strike" and victim and victim.a.char:FindFirstChildOfClass("ForceField") then
  notify(victim.player, "Protección de aparición")
 elseif mode == "Strike" and victim then
		local a = victim.a
		local near = (a.pet.body.Position - victim.pos).Magnitude <= 8 and clear(a.pet.body.Position, victim.pos)
		local damage, reason = C.incoming(a.stats, t, (origin - victim.pos).Magnitude, victim.visible, near, mind.phase)
		if damage > 0 and not a.char:FindFirstChildOfClass("ForceField") then
			victim.hum:TakeDamage(damage)
			knock(a, 15)
		end
		notify(
			victim.player,
			({ Guard = "Bloqueado", Cover = "Bruma interceptó", Hit = "Golpe del Vigía", Miss = "Evasión" })[reason]
		)
	end
	local names = {
		Windup = "¡DEFENSA!",
		Strike = "Golpe",
		Recover = "Recuperación",
		Search = "Buscando",
		Patrol = "Patrulla",
		Chase = "Persigue",
		Down = "Reinicio",
	}
	boss.label.Text = "Vigía " .. hp .. " · " .. names[mode] .. " · F" .. mind.phase
	boss.body.Color = if mode == "Windup"
		then Color3.fromHex("FFE369")
		elseif hp == 0 then Color3.fromHex("465668")
		else cold
	for id, v in targets do
		local a = v.a
		local d = (a.pet.body.Position - v.pos).Magnitude
		local state = B.pet(d, t >= a.stats.cover, mode == "Windup" and mind.id == id)
		if state == "Follow" then
			move(a.pet, v.pos, t, dt, 16, 3)
		end
		a.pet.label.Text = "Bruma · "
			.. (
				if t < a.stats.cover
					then "Recarga " .. math.ceil(a.stats.cover - t)
					else ({ Follow = "Siguiendo", Cover = "Cubriendo", Wait = "Lista" })[state]
			)
	end
end)
print("VIGIA_SERVER_READY")
