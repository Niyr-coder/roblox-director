local rb = require("@lune/roblox")
local luau = require("@lune/luau")
local fs = require("@lune/fs")
local resource = require("./Lumen")
local policy = require("./Visibility")
local V, C = rb.Vector3, rb.CFrame
local player = { UserId = 1 }
local root = { Position = V.new(0, 0, 0), CFrame = C.new(), Parent = true }
local char = { HumanoidRootPart = root }
function char:FindFirstChild(k)
	return self[k]
end
player.Character = char
local frame, destroy
local objects = {}
local services = {
	Players = {
		LocalPlayer = player,
		GetPlayers = function()
			return { player }
		end,
	},
	GuiService = { ReducedMotionEnabled = true },
	ReplicatedStorage = {
		WaitForChild = function(_, k)
			return if k == "Lumen" then resource else policy
		end,
	},
	RunService = {
		RenderStepped = {
			Connect = function(_, cb)
				frame = cb
				return {
					Disconnect = function()
						frame = nil
					end,
				}
			end,
		},
	},
}
local env = {
	workspace = { CurrentCamera = { CFrame = C.new() } },
	game = {
		GetService = function(_, key)
			return services[key]
		end,
	},
	script = { Destroying = {
		Connect = function(_, cb)
			destroy = cb
		end,
	} },
	require = function(x)
		return x
	end,
	Vector3 = V,
	CFrame = C,
	Color3 = {
		fromHex = function(x)
			return x
		end,
	},
	Enum = { Material = {}, MeshType = { Sphere = "Sphere" } },
	Instance = {
		new = function(kind)
			local o = { kind = kind }
			function o:Destroy()
				self.gone = true
			end
			function o:GetPivot()
				return self.cf
			end
			function o:PivotTo(cf)
				self.cf = cf
			end
			table.insert(objects, o)
			return o
		end,
	},
}
luau.load(fs.readFile("Companion.client.luau"), { environment = env })()
frame(0.26)
assert(#objects == 0)
char.PrismaLumen = true
frame(0.26)
assert(#objects == 59 and objects[1].Name == "Lumen_near")
for _, o in objects do
	if o.kind == "Part" then
		assert(not o.CanCollide and not o.CanQuery and o.Anchored and not o.CanTouch)
	elseif o.kind == "SpecialMesh" then
		assert(o.Scale.X > 0 and o.Scale.Y > 0 and o.Scale.Z > 0)
	end
end
for _ = 1, 20 do
	frame(0.26)
end
assert(#objects == 59)
char.PrismaLumen = nil
frame(0.26)
assert(objects[1].gone)
char.PrismaLumen = true
frame(0.26)
services.GuiService.ReducedMotionEnabled = false
frame(0.02)
destroy()
assert(objects[60].gone and not frame)
print("Companion load, equip, stable instances, remove, re-equip and cleanup OK")
