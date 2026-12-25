-- ModuleScript en ServerScriptService/Faro. Sin inicio automático ni remotos públicos.
local Players = game:GetService("Players")
local Http = game:GetService("HttpService")
local Analytics = game:GetService("AnalyticsService")
local Review = require(script.Parent.Review)
local Rescue = require(script.Parent.Rescue)
return function(resolveRole, enableAnalytics)
	local queue = Review.new()
	local sessions = {}
	local leaving = Players.PlayerRemoving:Connect(function(player)
		sessions[player] = nil
	end)
	local function intake(player, targetId, category)
		if player.Parent ~= Players or typeof(targetId) ~= "number" or targetId <= 0
			or targetId > 9007199254740991 or targetId % 1 ~= 0 or typeof(category) ~= "string"
			or #category > 16 or not Players:GetPlayerByUserId(targetId) then return "invalid" end
		return queue.intake(player.UserId,targetId,category,time())
	end
	local function review(player,id,version,action)
		local ok,role = pcall(resolveRole,player)
		if not ok or player.Parent ~= Players then return "denied" end
		if action == "list" and role == "review" then return queue.pending(time()) end
		if typeof(id) ~= "number" or id % 1 ~= 0 or typeof(version) ~= "number"
			or typeof(action) ~= "string" then return "invalid" end
		return queue.decide(player.UserId,role,id,version,action,time())
	end
	local function step(player,name)
		if enableAnalytics ~= true then return "disabled" end
		if player.Parent ~= Players then return "gone" end
		if not sessions[player] then
			local sid = Http:GenerateGUID(false)
			sessions[player] = Rescue.new(function(index,event)
				Analytics:LogFunnelStepEvent(player,"FaroRescueV1",sid,index,event,{})
			end)
		end
		return sessions[player](name)
	end
	return table.freeze({intake=intake,review=review,step=step,
		prune=function() return queue.prune(time()) end,
		destroy=function() leaving:Disconnect() table.clear(sessions) end})
end
