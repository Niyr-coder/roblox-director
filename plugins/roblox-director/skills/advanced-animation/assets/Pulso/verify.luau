local fs = require("@lune/fs")
local rb = require("@lune/roblox")
local luau = require("@lune/luau")
local place = rb.deserializePlace(fs.readFile(require("@lune/process").args[1]))
local ss = place.ServerScriptService
local rs = place.ReplicatedStorage
local view = place.StarterPlayer.StarterPlayerScripts.PulseView
local keys = {
	[view] = "Show.client.luau",
	[ss.PulseServer] = "Pulse.server.luau",
	[ss.Policy] = "Policy.luau",
	[rs.Motion] = "Motion.luau",
}
for o, f in keys do
	assert(luau.compile(o.Source))
	assert(o.Source:gsub("\r", "") == fs.readFile(f):gsub("\r", ""), f)
end
for _, o in place:GetDescendants() do
	if o:IsA("LuaSourceContainer") then
		assert(keys[o])
	end
end
assert(rs.Pulse.ClassName == "RemoteEvent" and not rs:FindFirstChild("Policy"))
assert(view:GetAttribute("HitAudio") == "" and view:GetAttribute("NoAudio") == "")
print("4 compiled sources, isolated server policy and empty audio IDs OK")
