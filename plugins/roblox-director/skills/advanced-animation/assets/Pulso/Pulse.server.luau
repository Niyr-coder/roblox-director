-- Timing lab only. Never grants items or updates a wallet.
local players = game:GetService("Players")
local wire = game:GetService("ReplicatedStorage"):WaitForChild("Pulse")
local policy = require(script.Parent.Policy)
local states = {}
players.PlayerRemoving:Connect(function(p)
	states[p] = nil
end)
wire.OnServerEvent:Connect(function(p, seq, mode)
	local delay
	if mode == "fast" or mode == "deny" then
		delay = 0.24
	elseif mode == "slow" then
		delay = 1.1
	elseif mode == "late" then
		delay = 2.6
	else
		return
	end
	local s = states[p] or policy.new()
	states[p] = s
	if policy.request(s, seq, os.clock()) ~= "reply" then
		return
	end
	task.delay(delay, function()
		if states[p] == s then
			wire:FireClient(p, seq, mode ~= "deny")
		end
	end)
end)
