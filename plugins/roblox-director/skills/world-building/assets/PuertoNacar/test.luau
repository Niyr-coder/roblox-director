local fs = require("@lune/fs")
local rb = require("@lune/roblox")
local luau = require("@lune/luau")
local arg = require("@lune/process").args
local R = require("./Route")
local list = { "Jardin", "Arco", "Taller" }
local n = 0
for _, a in list do
	for _, b in list do
		for _, c in list do
			if a ~= b and b ~= c and a ~= c then
				local p = {}
				assert(R.visit(p, "Muelle", 3) == "Faltan señales")
				assert(R.visit(p, a, 11) == "Lejos" and not p[a])
				assert(R.visit(p, a, 0 / 0) == "Lejos")
				assert(R.visit(p, a, 8) == "Señal encendida")
				assert(R.visit(p, a, 2) == "Ya encendida")
				R.visit(p, b, 8)
				assert(R.visit(p, "Muelle", 3) == "Faltan señales")
				R.visit(p, c, 9)
				assert(R.visit(p, "Muelle", 4) == "Puerto iluminado")
				n += 1
			end
		end
	end
end
assert(n == 6)
local game = rb.deserializePlace(fs.readFile(arg[1]))
local ss = game.ServerScriptService
for obj, file in { [ss.Route] = "Route.luau", [ss.Port] = "Port.server.luau" } do
	assert(luau.compile(obj.Source))
	assert(obj.Source:gsub("\r", "") == fs.readFile(file):gsub("\r", ""))
end
for _, name in { "Jardin", "Taller", "Arco", "Muelle" } do
	assert(game.Workspace:FindFirstChild("Bell" .. name))
end
assert(game.Workspace.Inicio:IsA("SpawnLocation"))
local parts = 0
for _, obj in game.Workspace:GetChildren() do
	if obj:IsA("BasePart") then
		assert(obj.Anchored)
		parts += 1
	end
end
assert(parts == 323)
print("6 route orders, distance, repeated visits, 2 scripts and 323 anchored parts OK")
