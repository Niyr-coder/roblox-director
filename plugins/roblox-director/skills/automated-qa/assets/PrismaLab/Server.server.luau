-- Engine adapter. Only the server can change the shared count.
local RS = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local P = require(RS:WaitForChild("PrismaProtocol", 10))
local R = require(script.Parent:WaitForChild("Round", 10))
local Scope = require(RS:WaitForChild("PrismaScope", 10))
local wire = assert(RS:WaitForChild("PrismaWire", 10), "missing PrismaWire")
local inbox = require(script.Parent.Inbox)
local w = R.new()
local roster = {}
local scope = Scope.new()
local function bind(signal, fn)
	local conn = signal:Connect(function(...)
		if scope.active then
			fn(...)
		end
	end)
	Scope.add(scope, function()
		conn:Disconnect()
	end)
end
local function reply(p, s, status)
	R.align(w, s)
	wire:FireClient(p, "state", {
		v = P.version,
		epoch = w.epoch,
		revision = w.revision,
		season = w.season,
		open = w.open,
		total = w.total,
		seq = s.seq,
		score = s.score,
		result = status or s.result,
	})
end
local function configure()
	local id = script:GetAttribute("Season")
	if not P.natural(id) or not P.modes[id] then
		id = 0
	end
	local previous = w.epoch
	if
		R.configure(w, id, id ~= 0 and script:GetAttribute("Open") == true and script:GetAttribute("OpsPaused") ~= true)
		and previous ~= w.epoch
	then
		for p, s in roster do
			reply(p, s)
		end
		w.dirty = false
	end
end
configure()
local function add(p)
	if not roster[p] then
		roster[p] = R.player(os.clock())
	end
end
bind(Players.PlayerAdded, add)
bind(Players.PlayerRemoving, function(p)
	roster[p] = nil
end)
for _, p in Players:GetPlayers() do
	add(p)
end
for _, key in { "Season", "Open", "OpsPaused" } do
	bind(script:GetAttributeChangedSignal(key), configure)
end
bind(wire.OnServerEvent, function(p, v, kind, epoch, seq)
	local s = roster[p]
	if not s or not R.admit(s, os.clock()) then
		return
	end
	if v ~= P.version then
		reply(p, s, "version")
		return
	end
	if kind == "read" then
		reply(p, s)
		return
	end
	if not P.natural(seq) or not P.natural(epoch) or seq == 0 then
		return
	end
	R.align(w, s)
	if epoch ~= w.epoch then
		reply(p, s)
		return
	end
	if kind == "settle" then
		-- Explicitly retire a missing operation. Never evaluate the beam at retry time.
		if seq == s.seq + 1 then
			s.seq = seq
			s.result = "absent"
		end
	elseif kind == "snap" then
		local m = P.modes[w.season]
		if not m then
			reply(p, s)
			return
		end
		local x, cycle = R.sample(workspace:GetServerTimeNow(), m, 0.1)
		local previous = s.score
		R.capture(w, s, epoch, seq, x, cycle, m)
		if s.score > previous then
			inbox.add(p)
		end
	else
		return
	end
	reply(p, s)
end)
local nextFlush = 0
bind(game:GetService("RunService").Heartbeat, function()
	if not w.dirty or os.clock() < nextFlush then
		return
	end
	nextFlush = os.clock() + 0.2
	w.dirty = false
	wire:FireAllClients(
		"room",
		{ epoch = w.epoch, revision = w.revision, season = w.season, open = w.open, total = w.total }
	)
end)
bind(script.Destroying, function()
	local errors = Scope.close(scope)
	table.clear(roster)
	if errors > 0 then
		warn("Prisma cleanup", errors)
	end
end)
