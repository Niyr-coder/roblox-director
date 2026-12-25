local inbox = require("./Inbox")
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
local change = { Season = event(), Open = event(), OpsPaused = event() }
local script = {
	Parent = bag({ Round = R, Inbox = inbox }),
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
		assert(m == P or m == S or m == R or m == inbox)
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
local Gate = require("./Gate")
local Meter = require("./Meter")
local role = { OperatorId = "", ObserverId = "" }
local signals = { OperatorId = event(), ObserverId = event() }
local function set(key, id)
	role[key] = id
	signals[key]:fire()
end
function script:SetAttribute(k, v)
	attr(k, v)
end
local ops = {
	Parent = { Prisma = script, Gate = Gate },
	GetAttribute = function(_, k)
		return role[k]
	end,
	GetAttributeChangedSignal = function(_, k)
		return signals[k]
	end,
}
local remote = { OnServerEvent = event(), OnClientEvent = event() }
local replies = {}
function remote:FireClient(p, data)
	replies[p] = data
	if p == alice then
		self.OnClientEvent:fire(data)
	end
end
function remote:FireServer(...)
	self.OnServerEvent:fire(alice, ...)
end
local frame = event()
local g = bag({
	Players = players,
	ReplicatedStorage = bag({ OpsWire = remote, Meter = Meter }),
	RunService = { Heartbeat = heartbeat, RenderStepped = frame },
})
local clock = {
	clock = function()
		return time
	end,
	time = function()
		return 5000 + time
	end,
}
local function loadAdapter(name, env)
	env.game = g
	env.os = clock
	env.require = function(x)
		return x
	end
	luau.load(fs.readFile(name .. ".luau"), { environment = env })()
end
players.GetPlayers = function()
	return { alice, bob }
end
players.PlayerAdded:fire(bob)
players.LocalPlayer = bag(alice)
alice.PlayerGui = {}
local screen
local buttons = {}
local function stub()
	return {}
end
loadAdapter("Ops.server", { script = ops, print = stub })
loadAdapter("Desk.client", {
	Instance = {
		new = function(kind)
			local o = { Activated = event() }
			if kind == "ScreenGui" then
				screen = o
			elseif kind == "TextButton" then
				table.insert(buttons, o)
			end
			return o
		end,
	},
	UDim2 = { fromScale = stub },
	Vector2 = { new = stub },
	UDim = { new = stub },
	Color3 = { fromRGB = stub, new = stub },
	Enum = { Font = {} },
})
assert(not screen.Enabled and not replies[alice].stats)
set("ObserverId", "2")
set("OperatorId", "1")
assert(screen.Enabled and replies[bob].role == "observer")
time = 1
remote.OnServerEvent:fire(bob, "pause", replies[bob].rev)
assert(replies[bob].result == "denied" and not config.OpsPaused)
buttons[1].Activated:fire()
time = 2
local base = replies[alice].rev
buttons[2].Activated:fire()
assert(config.OpsPaused and replies[alice].result == "applied")
time = 3.75
wire.OnServerEvent:fire(bob, 2, "snap", 1, 1)
assert(inbox.size(bob) == 0)
remote:FireServer("resume", base)
assert(replies[alice].result == "stale" and config.OpsPaused)
time = 5
buttons[3].Activated:fire()
assert(not config.OpsPaused)
time = 6.75
wire.OnServerEvent:fire(bob, 2, "snap", 1, 2)
assert(inbox.size(bob) == 1)
buttons[2].Activated:fire()
local old = replies[alice].rev
set("OperatorId", "")
assert(not screen.Enabled and replies[alice].role == "none")
time = 8
remote:FireServer("resume", old)
assert(config.OpsPaused)
attr("Open", false)
time = 37
heartbeat:fire(0.016)
assert(not config.OpsPaused and not config.Open)
time = 39.75
wire.OnServerEvent:fire(bob, 2, "snap", 1, 3)
assert(inbox.size(bob) == 1)
set("OperatorId", "2")
assert(replies[bob].role == "none")
set("OperatorId", "1")
time = 640
set("ObserverId", "3")
assert(replies[alice].role == "none")
local s = Gate.new()
Gate.set(s, "operator", "observer", 0)
assert(Gate.apply(s, "operator", "pause", 1, 10) == "applied")
assert(Gate.apply(s, "operator", "pause", 2, 11) == "unchanged" and s.pausedUntil == 40)
assert(Gate.apply(s, "operator", "resume", 2, 600) == "denied")
assert(Gate.apply(s, "observer", "pause", 2, 0) == "denied")
print("OPS + two roles + client UI + round + Inbox: default denial, stale, expiry, revocation, conflict, base gate OK")
