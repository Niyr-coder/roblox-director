local fs = require("@lune/fs")
local place = require("@lune/roblox").deserializePlace(fs.readFile(require("@lune/process").args[1]))
local keys = {
	[place.ReplicatedStorage.Clock] = "Clock.luau",
	[place.StarterPlayer.StarterPlayerScripts.Marea] = "Marea.client.luau",
}
local n = 0
for _, o in place:GetDescendants() do
	if o:IsA("LuaSourceContainer") then
		assert(keys[o] and require("@lune/luau").compile(o.Source))
		assert(o.Source:gsub("\r", "") == fs.readFile(keys[o]):gsub("\r", ""))
		n += 1
	elseif o:IsA("BasePart") then
		assert(o.Anchored)
	end
end
assert(n == 2 and place.Workspace.Lantern and place.Workspace.Spawn)
print("Marea compiled sources, anchored set and spawn OK")
