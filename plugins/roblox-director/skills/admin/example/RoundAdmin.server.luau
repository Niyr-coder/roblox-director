--!strict
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local Policy = require(script.Parent.Policy)
local operators: { [number]: boolean } = {} -- Añadir UserId autorizados solo aquí
local decide, forget = Policy.new(operators, os.clock)
assert(not RS:FindFirstChild("RoundAdmin"), "RoundAdmin ya existe")
local event = Instance.new("RemoteEvent")
event.Name = "RoundAdmin"
local paused = false
event:SetAttribute("Paused", paused)
local lastLog: { [number]: number } = {}
local function setup(p: Player)
	p:SetAttribute("CanPauseRounds", operators[p.UserId] == true)
end
Players.PlayerAdded:Connect(setup)
for _, p in Players:GetPlayers() do
	setup(p)
end
Players.PlayerRemoving:Connect(function(p)
	forget(p.UserId)
	lastLog[p.UserId] = nil
end)
event.OnServerEvent:Connect(function(p: Player, value: unknown)
	local id = p.UserId
	local nextState, result = decide(id, value, paused)
	if result == "changed" then
		paused = nextState
		event:SetAttribute("Paused", paused)
	end
	local now = os.clock()
	if result == "changed" or now - (lastLog[id] or -math.huge) >= 1 then
		lastLog[id] = now
		print("roundAdmin", os.time(), game.JobId, id, result, paused)
	end
	if result ~= "denied" and result ~= "limited" then
		event:FireClient(p, result)
	end
end)
event.Parent = RS
