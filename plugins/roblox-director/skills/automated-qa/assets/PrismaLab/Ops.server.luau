-- No role is granted by default. No commands affecting accounts or currency.
local Players = game:GetService("Players")
local Run = game:GetService("RunService")
local RS = game:GetService("ReplicatedStorage")
local wire = assert(RS:WaitForChild("OpsWire", 10))
local M = require(RS.Meter)
local G = require(script.Parent.Gate)
local gameScript = script.Parent.Prisma
local state = G.new()
local meter = M.new(600)
local history = {}
local nextAt = {}
local cursor = 0
local nextNotice = 0
local suppressed = 0
local function log(id, action, result)
	cursor = cursor % 64 + 1
	history[cursor] = { actor = id, action = action, rev = state.rev, result = result, time = os.time() }
	if result == "denied" or result == "invalid" then
		if os.clock() < nextNotice then
			suppressed += 1
			return
		end
		nextNotice = os.clock() + 5
		print("PrismaOps", id, action, state.rev, result, "additional since last notice", suppressed)
		suppressed = 0
	else
		print("PrismaOps", id, action, state.rev, result)
	end
end
local function syncPause()
	gameScript:SetAttribute("OpsPaused", state.pausedUntil > 0)
end
local function expire()
	if G.tick(state, os.clock()) then
		syncPause()
		log("system", "expiry", "applied")
	end
end
local function roleId(key)
	local id = script:GetAttribute(key)
	if type(id) ~= "string" or #id > 18 or not id:match("^%-?%d+$") then
		return ""
	end
	return id
end
local function answer(p, result)
	local now = os.clock()
	local role = G.role(state, tostring(p.UserId), now)
	if role == "none" then
		wire:FireClient(p, { role = "none" })
		return
	end
	wire:FireClient(p, {
		role = role,
		rev = state.rev,
		result = result,
		remaining = math.max(0, math.ceil(state.pausedUntil - now)),
		base = gameScript:GetAttribute("Open") == true,
		stats = M.read(meter),
		access = math.max(0, (if role == "operator" then state.opUntil else state.readUntil) - now),
	})
end
local function configure()
	G.set(state, roleId("OperatorId"), roleId("ObserverId"), os.clock())
	log("server", "policy", "changed")
	for _, p in Players:GetPlayers() do
		answer(p, "policy")
	end
end
wire.OnServerEvent:Connect(function(p, verb, base)
	local now = os.clock()
	if now < (nextAt[p] or 0) then
		return
	end
	nextAt[p] = now + 0.5
	expire()
	local id = tostring(p.UserId)
	if G.role(state, id, now) == "none" then
		if verb ~= "read" then
			log(id, "control", "denied")
		end
		answer(p, "denied")
		return
	end
	if verb == "read" then
		answer(p, "snapshot")
		return
	end
	if (verb ~= "pause" and verb ~= "resume") or type(base) ~= "number" or base % 1 ~= 0 then
		log(id, "control", "invalid")
		answer(p, "invalid")
		return
	end
	local result = G.apply(state, id, verb, base, now)
	if result == "applied" then
		syncPause()
	end
	log(id, verb, result)
	answer(p, result)
end)
Players.PlayerRemoving:Connect(function(p)
	nextAt[p] = nil
end)
for _, key in { "ObserverId", "OperatorId" } do
	script:GetAttributeChangedSignal(key):Connect(configure)
end
Run.Heartbeat:Connect(function(dt)
	M.push(meter, dt)
	expire()
end)
syncPause()
configure()
