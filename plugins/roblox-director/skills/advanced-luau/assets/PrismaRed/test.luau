local P = require("./Protocol")
local R = require("./Round")
local S = require("./Scope")
local luau = require("@lune/luau")
local fs = require("@lune/fs")
local function event()
	local handlers = {}
	local e = {}
	function e:Connect(fn)
		handlers[fn] = true
		return {
			Disconnect = function()
				handlers[fn] = nil
			end,
		}
	end
	function e:fire(...)
		for fn in table.clone(handlers) do
			if handlers[fn] then
				fn(...)
			end
		end
	end
	function e:empty()
		return next(handlers) == nil
	end
	return e
end
local function bag(t)
	function t:WaitForChild(k)
		return assert(self[k], k)
	end
	function t:GetService(k)
		return assert(self[k], k)
	end
	return t
end
local time = 0
local alice = { Name = "A", UserId = 1 }
local bob = { Name = "B", UserId = 2 }
local players = {
	PlayerAdded = event(),
	PlayerRemoving = event(),
	GetPlayers = function()
		return { alice }
	end,
}
local wire = { OnServerEvent = event() }
local clients = {}
local broadcasts = 0
function wire:FireClient(p, kind, data)
	local c = clients[p]
	if not c then
		return
	end
	c.last = table.clone(data)
	if not c.drop then
		c.link.OnClientEvent:fire(kind, data)
	end
end
function wire:FireAllClients(kind, data)
	assert(kind == "room" and data.seq == nil and data.score == nil and data.result == nil)
	broadcasts += 1
	for _, c in clients do
		c.link.OnClientEvent:fire(kind, table.clone(data))
	end
end
local config = { Season = 1, Open = true }
local change = { Season = event(), Open = event() }
local script = {
	Parent = bag({ Round = R }),
	Destroying = event(),
	GetAttribute = function(_, k)
		return config[k]
	end,
	GetAttributeChangedSignal = function(_, k)
		return change[k]
	end,
}
local function attr(k, v)
	config[k] = v
	change[k]:fire()
end
local heartbeat = event()
local function shared(net)
	return bag({ PrismaWire = net, PrismaProtocol = P, PrismaScope = S })
end
local function run(file, env)
	env.os = {
		clock = function()
			return time
		end,
	}
	env.workspace = {
		GetServerTimeNow = function()
			return time
		end,
	}
	env.require = function(m)
		assert(m == P or m == S or m == R)
		return m
	end
	luau.load(fs.readFile(file .. ".luau"), { environment = env, injectGlobals = true })()
end
run("Server.server", {
	script = script,
	game = bag({ ReplicatedStorage = shared(wire), Players = players, RunService = {
		Heartbeat = heartbeat,
	} }),
})
players.PlayerAdded:fire(bob)
local function stub()
	return {}
end
local function client(p)
	local c = { link = { OnClientEvent = event() }, frame = event(), sent = 0, hits = 0 }
	clients[p] = c
	function c.link:FireServer(...)
		c.sent += 1
		if not c.offline then
			wire.OnServerEvent:fire(p, ...)
		end
	end
	local g = bag({
		Players = { LocalPlayer = bag({ PlayerGui = {} }) },
		ReplicatedStorage = shared(c.link),
		RunService = { RenderStepped = c.frame },
		GuiService = { ReducedMotionEnabled = false },
		UserInputService = {},
		TweenService = {
			Create = function()
				return {
					Cancel = stub,
					Play = function()
						c.hits += 1
					end,
				}
			end,
		},
	})
	run("HUD.client", {
		game = g,
		Instance = {
			new = function(kind)
				local o = { Activated = event(), Destroying = event() }
				if kind == "ScreenGui" then
					c.screen = o
				elseif kind == "TextButton" then
					c.snap = o
				elseif kind == "TextLabel" then
					if c.title == nil then
						c.title = o
					elseif c.score == nil then
						c.score = o
					else
						c.hint = o
					end
				end
				return o
			end,
		},
		UDim2 = { new = stub, fromScale = stub },
		UDim = { new = stub },
		Vector2 = { new = stub },
		Color3 = { new = stub, fromRGB = stub },
		TweenInfo = { new = stub },
		Enum = { ScreenInsets = {}, Font = {} },
	})
	return c
end
local a, b = client(alice), client(bob)
assert(a.snap.Interactable and b.snap.Interactable)
time = 0.75
a.drop = true
a.snap.Activated:fire()
a.snap.Activated:fire()
assert(a.sent == 2 and not a.snap.Interactable)
local late = table.clone(a.last)
b.snap.Activated:fire()
heartbeat:fire()
assert(b.last.score == 1 and b.last.total == 2 and b.hits == 1 and broadcasts == 1)
assert(a.score.Text:find("Equipo 2") and not a.snap.Interactable)
a.drop = false
a.link.OnClientEvent:fire("state", late)
assert(a.score.Text:find("Equipo 2") and a.hits == 1 and a.snap.Interactable)
a.link.OnClientEvent:fire("state", late)
assert(a.hits == 1)
time = 3.75
a.drop = true
a.snap.Activated:fire()
a.drop = false
time = 5
a.frame:fire()
assert(a.snap.Interactable and a.last.score == 2 and a.last.total == 3 and a.hits == 2)
heartbeat:fire()
assert(b.score.Text:find("Equipo 3"))
attr("Open", false)
time = 5.25
heartbeat:fire()
assert(not a.snap.Interactable and not b.snap.Interactable)
attr("Season", 2)
attr("Season", 1)
attr("Open", true)
time = 5.5
heartbeat:fire()
assert(a.snap.Interactable and a.last.score == 0 and a.last.total == 0 and a.last.epoch == 3)
a.link.OnClientEvent:fire("state", late)
assert(a.hits == 2 and a.score.Text:find("Ronda 3"))
time = 6.75
a.offline = true
a.snap.Activated:fire()
for _, t in { 8, 10, 13, 18, 27 } do
	time = t
	a.frame:fire()
end
assert(a.snap.Text == "Reconectar" and a.snap.Interactable)
a.offline = false
a.snap.Activated:fire()
assert(a.last.result == "absent" and a.last.score == 0 and a.snap.Interactable)
wire.OnServerEvent:fire(alice, P.version, "snap", 3, 1)
assert(a.last.score == 0 and a.last.result == "absent")
for _, x in { 0 / 0, math.huge, -1, 1.5, {}, "1" } do
	assert(not P.natural(x))
end
local before = a.last
wire.OnServerEvent:fire(alice, P.version, "snap", 3, 0 / 0)
assert(a.last == before)
time = 30
wire.OnServerEvent:fire(alice, 1, "read")
assert(not a.snap.Interactable and a.snap.Text == "Actualizar sesión")
players.PlayerRemoving:fire(alice)
before = a.last
wire.OnServerEvent:fire(alice, 2, "read")
assert(a.last == before)
a.screen.Destroying:fire()
assert(a.frame:empty() and a.link.OnClientEvent:empty() and a.snap.Activated:empty())
script.Destroying:fire()
assert(heartbeat:empty() and wire.OnServerEvent:empty() and players.PlayerAdded:empty())
local scope = S.new()
local order = ""
S.add(scope, function()
	order ..= "a"
end)
S.add(scope, function()
	error("expected")
end)
S.add(scope, function()
	order ..= "b"
end)
assert(S.close(scope) == 1 and order == "ba" and S.close(scope) == 0)
print("Integration OK: 2 HUDs, grouped updates, lost/late ACK, duplicates, recovery, epochs, version, cleanup")
