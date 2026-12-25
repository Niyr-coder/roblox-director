local fs = require("@lune/fs")
local rb = require("@lune/roblox")
local place = rb.deserializePlace(fs.readFile(require("@lune/process").args[1]))
local ss = place.ServerScriptService
local files = {
	[ss.Arena] = "Arena.server.luau",
	[ss.Brain] = "Brain.luau",
	[ss.Combat] = "Combat.luau",
	[place.StarterPlayer.StarterPlayerScripts.Controls] = "Controls.client.luau",
}
local n = 0
for _, v in place:GetDescendants() do
	if v:IsA("LuaSourceContainer") then
		assert(files[v] and require("@lune/luau").compile(v.Source))
		assert(v.Source:gsub("\r", "") == fs.readFile(files[v]):gsub("\r", ""))
		n += 1
	elseif v:IsA("BasePart") then
		assert(v.Anchored)
	end
end
assert(n == 4 and place.ReplicatedStorage.Action.ClassName == "RemoteEvent")
assert(place.Workspace.Map.Beacon.ProximityPrompt.MaxActivationDistance == 9)
print("Four compiled sources match, server modules isolated and map anchored")

assert(place.Workspace.Map.Spawn.CFrame.Position.Z == 24)
assert(place.Workspace.Map.Beacon.CFrame.Position.X == -25)
