local fs = require("@lune/fs")
local place = require("@lune/roblox").deserializePlace(fs.readFile(require("@lune/process").args[1]))
local keys = {
	[place.ReplicatedStorage.Flow] = "Flow.luau",
	[place.StarterPlayer.StarterPlayerScripts.Faro] = "Faro.client.luau",
}
local n = 0
for _, o in place:GetDescendants() do
	if o:IsA("LuaSourceContainer") then
		assert(keys[o] and require("@lune/luau").compile(o.Source))
		assert(o.Source:gsub("\r", "") == fs.readFile(keys[o]):gsub("\r", ""))
		n += 1
	end
end
assert(n == 2)
print("Faro place matches two compiled sources")
