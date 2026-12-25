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
-- Drive the real maintenance loop using a fake clock and pending tasks.
local list = {}
for i = 1, 10 do
	local p = { UserId = i, CharacterAdded = event() }
	table.insert(list, p)
end
players.GetPlayers = function()
	return list
end
local count = 0
local updates = {}
local jobs = {}
local loop
local work = 0
local store = {}
local deps = {
	Players = players,
	ReplicatedStorage = bag({ VaultWire = vault }),
	HttpService = {
		GenerateGUID = function()
			count += 1
			return tostring(count)
		end,
	},
	DataStoreService = {
		GetRequestBudgetForRequestType = function()
			return 10
		end,
		GetDataStore = function()
			return {
				UpdateAsync = function(_, key, fn)
					store[key] = fn(store[key])
					work += 1
					return store[key]
				end,
			}
		end,
	},
	BindToClose = function() end,
}
function vault:FireClient(p, d)
	updates[p] = d
end
local mock = {
	spawn = function(fn, ...)
		if select("#", ...) > 0 then
			fn(...)
		elseif not loop then
			loop = coroutine.create(fn)
		else
			table.insert(jobs, fn)
		end
	end,
	wait = function()
		coroutine.yield()
	end,
}
local env = {
	game = bag(deps),
	script = {
		Parent = {
			Pulse = require("./Pulse"),
			Budget = require("./Budget"),
			Profile = Profile,
			Inventory = I,
			Inbox = inbox,
		},
		GetAttribute = function(_, key)
			return key == "Persist"
		end,
	},
	require = function(x)
		return x
	end,
	task = mock,
	os = {
		time = function()
			return 1000 + time
		end,
		clock = function()
			return time
		end,
	},
	Enum = { DataStoreRequestType = { UpdateAsync = 1 } },
}
luau.load(fs.readFile("Vault.server.luau"), { environment = env })()
local function tick(t)
	time = t
	local ok, e = coroutine.resume(loop)
	assert(ok, tostring(e))
end
local function complete()
	local old = jobs
	jobs = {}
	for _, fn in old do
		fn()
	end
end
assert(work == 10)
tick(0)
for _, p in list do
	inbox.add(p)
end
tick(15)
assert(#jobs == 3)
tick(16)
assert(#jobs == 3)
complete()
for t = 17, 20 do
	tick(t)
	complete()
end
assert(work == 20)
for _, p in list do
	assert(updates[p].bag.light == 1 and inbox.size(p) == 0)
end
tick(71)
assert(#jobs == 4)
tick(72)
assert(#jobs == 4)
complete()
tick(73)
complete()
tick(74)
complete()
assert(work == 30)
print("Maintenance OK: 10 profiles, 3 deposits or 4 renewals in flight, slots recycled, no missed work")
