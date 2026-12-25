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
local I = require("./Inventory")
local Profile = require("./Profile")
bag(alice)
alice.CharacterAdded = event()
alice.PlayerGui = bag({})
alice.PlayerGui.FindFirstChild = function()
	return nil
end
players.LocalPlayer = alice
local vault = { OnClientEvent = event(), OnServerEvent = event() }
local last
function vault:FireClient(p, data)
	assert(p == alice)
	last = data
	vault.OnClientEvent:fire(data)
end
function vault:FireServer(...)
	self.OnServerEvent:fire(alice, ...)
end
local db = {}
local lose = false
local fail = false
local writes = 0
local ds = {
	GetRequestBudgetForRequestType = function()
		return 1
	end,
	GetDataStore = function()
		return {
			UpdateAsync = function(_, key, fn)
				if fail then
					error("offline")
				end
				local v = fn(db[key])
				local again = fn(db[key])
				if v then
					assert(again.rev == v.rev and again.bag.light == v.bag.light)
					db[key] = again
					writes += 1
					if lose then
						lose = false
						error("reply lost after commit")
					end
				end
				return v
			end,
		}
	end,
}
local shutdown
local ids = 0
local sent = {}
local g = bag({
	AnalyticsService = {
		LogFunnelStepEvent = function(_, player, name, session, step, label, fields)
			table.insert(sent, { player, name, session, step, label, fields })
		end,
	},
	Players = players,
	HttpService = {
		GenerateGUID = function()
			ids += 1
			return tostring(ids)
		end,
	},
	DataStoreService = ds,
	ReplicatedStorage = bag({ VaultWire = vault }),
	BindToClose = function(_, fn)
		shutdown = fn
	end,
})
local loops = {}
local task = {
	spawn = function(fn, ...)
		if select("#", ...) == 0 then
			table.insert(loops, fn)
		else
			fn(...)
		end
	end,
	wait = function() end,
	delay = function() end,
}
local env = {
	game = g,
	script = {
		Parent = {
			Pulse = require("./Pulse"),
			Budget = require("./Budget"),
			Profile = Profile,
			Inventory = I,
			Inbox = inbox,
		},
		GetAttribute = function()
			return true
		end,
	},
	require = function(x)
		return x
	end,
	task = task,
	os = {
		time = function()
			return 1000 + math.floor(time)
		end,
		clock = function()
			return time
		end,
	},
	Enum = { DataStoreRequestType = { UpdateAsync = 1 } },
}
luau.load(fs.readFile("Vault.server.luau"), { environment = env })()
assert(last.ready and last.bag.light == 0)
local controls = {}
local function stub()
	return {}
end
local client = {
	game = g,
	task = task,
	UDim2 = { fromScale = stub },
	Vector2 = { new = stub },
	UDim = { new = stub },
	Color3 = { fromRGB = stub, new = stub },
	Enum = { Font = {} },
	Instance = {
		new = function(kind)
			local o = { Activated = event() }
			if kind == "TextButton" then
				table.insert(controls, o)
			end
			return o
		end,
	},
}
luau.load(fs.readFile("Bag.client.luau"), { environment = client })()
for j = 1, 3 do
	time = 0.75 + 3 * (j - 1)
	wire.OnServerEvent:fire(alice, 2, "snap", 1, j)
	wire.OnServerEvent:fire(alice, 2, "snap", 1, j)
end
assert(inbox.size(alice) == 3)
controls[1].Activated:fire()
assert(last.pending == 3)
lose = true
controls[3].Activated:fire()
assert(last.bag.light == 3 and last.msg == "replayed" and inbox.size(alice) == 0)
time += 2
controls[4].Activated:fire()
assert(last.rev == 2 and last.bag.light == 0 and last.bag.pets.p1)
time += 2
vault:FireServer("craft", 1, "")
assert(last.msg == "refresh" and I.count(last.bag) == 1)
time += 2
controls[5].Activated:fire()
assert(last.bag.equipped == "p1")
time += 2
controls[6].Activated:fire()
assert(last.bag.pets.p1.locked)
local before = writes
vault:FireServer("grant", last.rev, "p1")
assert(writes == before)
players.PlayerRemoving:fire(alice)
assert(db.user_1.owner == "")
players.PlayerAdded:fire(alice)
assert(last.bag.pets.p1.locked and last.bag.equipped == "p1")
time += 2
fail = true
vault:FireServer("clear", last.rev, "p1")
assert(not last.ready and db.user_1.bag.equipped == "p1")
shutdown()
assert(#sent == 5)
for i, label in { "open", "deposit", "craft", "equip", "open" } do
	local e = sent[i]
	assert(e[1] == alice and e[2] == "LumenRouteV1" and e[4] == (i - 1) % 4 + 1 and e[5] == label and next(e[6]) == nil)
	assert((e[3] == sent[1][3]) == (i < 5))
end
print("Server funnel mock: 4 ordered steps plus 1 new session, lost response counted once")
print("Capture -> deposit -> retry -> craft -> equip -> protect -> reload -> failure OK")
