local fs = require("@lune/fs")
local rb = require("@lune/roblox")
local luau = require("@lune/luau")
local process = require("@lune/process")
local place = rb.deserializePlace(fs.readFile(process.args[1] or "PrismaPulse.rbxl"))
local ss = place.ServerScriptService
local rs = place.ReplicatedStorage
assert(ss.Prisma:GetAttribute("Open") == true and ss.Prisma:GetAttribute("Season") == 1)
assert(rs.PrismaWire.ClassName == "RemoteEvent" and not rs:FindFirstChild("Round"))
assert(ss.Vault:GetAttribute("Persist") == false and rs.VaultWire.ClassName == "RemoteEvent")
assert(ss.Ops:GetAttribute("OperatorId") == "" and ss.Ops:GetAttribute("ObserverId") == "")
assert(rs.OpsWire.ClassName == "RemoteEvent" and not rs:FindFirstChild("Gate"))
assert(ss.Vault:GetAttribute("AnalyticsEnabled") == false and not rs:FindFirstChild("Pulse"))
local files = {
	[ss.Pulse] = "Pulse.luau",
	[rs.Visibility] = "Visibility.luau",
	[rs.Lumen] = "Lumen.luau",
	[place.StarterPlayer.StarterPlayerScripts.Companion] = "Companion.client.luau",
	[ss.Ops] = "Ops.server.luau",
	[ss.Gate] = "Gate.luau",
	[ss.Budget] = "Budget.luau",
	[rs.Meter] = "Meter.luau",
	[place.StarterPlayer.StarterPlayerScripts.Desk] = "Desk.client.luau",
	[ss.Inventory] = "Inventory.luau",
	[ss.Profile] = "Profile.luau",
	[ss.Inbox] = "Inbox.luau",
	[ss.Vault] = "Vault.server.luau",
	[place.StarterPlayer.StarterPlayerScripts.Bag] = "Bag.client.luau",
	[ss.Prisma] = "Server.server.luau",
	[ss.Round] = "Round.luau",
	[rs.PrismaProtocol] = "Protocol.luau",
	[rs.PrismaScope] = "Scope.luau",
	[place.StarterPlayer.StarterPlayerScripts.PrismaHUD] = "HUD.client.luau",
}
for item, path in files do
	assert(luau.compile(item.Source))
	assert(item.Source:gsub("\r", "") == fs.readFile(path):gsub("\r", ""), path)
end
for _, item in place:GetDescendants() do
	if item:IsA("LuaSourceContainer") then
		assert(files[item], "unexpected script")
	end
end
print("19 compiled place sources match, server isolation and remote OK")
