-- One writer per profile. Only the server can spend the pending capture batch.
local Players = game:GetService("Players")
local Http = game:GetService("HttpService")
local DSS = game:GetService("DataStoreService")
local wire = assert(game:GetService("ReplicatedStorage"):WaitForChild("VaultWire", 10))
local I = require(script.Parent.Inventory)
local P = require(script.Parent.Profile)
local inbox = require(script.Parent.Inbox)
local Pulse = require(script.Parent.Pulse)
local live = script:GetAttribute("AnalyticsEnabled") == true
local persist = script:GetAttribute("Persist") == true
local store = if persist then DSS:GetDataStore("PrismaVault_test_1") else nil
local memory = {}
local sessions = {}
local stopping = false
local function emit(p, s, msg)
	if sessions[p] ~= s or s.leaving then
		return
	end
	s.view += 1
	local d = s.doc
	wire:FireClient(p, {
		view = s.view,
		rev = d and d.rev or 0,
		bag = d and d.bag or nil,
		pending = inbox.size(p),
		persist = persist,
		ready = d ~= nil and not s.blocked and not s.busy and d.expires > os.time(),
		msg = msg,
	})
end
local function appearance(p, s)
	local ch = p.Character
	if not ch then
		return
	end
	local old = ch:FindFirstChild("PrismaLumen")
	if old then
		old:Destroy()
	end
	if s.doc and s.doc.bag.equipped ~= "" then
		local h = Instance.new("Highlight")
		h.Name = "PrismaLumen"
		h.FillColor = Color3.fromRGB(75, 233, 212)
		h.FillTransparency = 0.78
		h.OutlineColor = Color3.fromRGB(255, 214, 91)
		h.DepthMode = Enum.HighlightDepthMode.Occluded
		h.Parent = ch
	end
end
local function transact(p, s, kind, id, n)
	local key = "user_" .. p.UserId
	local op = { owner = s.owner, kind = kind, id = id or "", base = s.doc and s.doc.rev or 0, amount = n or 0 }
	local reason = "unavailable"
	for attempt = 1, 3 do
		local function update(raw, info)
			local value, status = P.apply(I, raw, op, os.time())
			reason = status
			if value then
				return value, { p.UserId }, if info then info:GetMetadata() else {}
			end
			return nil
		end
		local ok, value = pcall(function()
			if store then
				if DSS:GetRequestBudgetForRequestType(Enum.DataStoreRequestType.UpdateAsync) < 1 then
					error("budget")
				end
				return store:UpdateAsync(key, update)
			end
			local nextValue = update(memory[key])
			if nextValue then
				memory[key] = nextValue
			end
			return nextValue
		end)
		if ok then
			if value then
				s.doc = value
				if kind == "deposit" then
					inbox.ack(p, n)
				end
				return reason
			end
			if
				kind == "open"
				or reason == "lost"
				or reason == "schema"
				or reason == "corrupt"
				or reason == "missingProfile"
				or reason == "revision"
				or reason == "legacy"
			then
				s.blocked = true
			end
			return reason
		end
		if attempt < 3 then
			task.wait(0.45 * 2 ^ (attempt - 1) + math.random() * 0.25)
		end
	end
	s.blocked = true
	return "unavailable"
end
local function perform(p, s, verb, id)
	if s.busy or s.blocked then
		return
	end
	s.busy = true
	local n = 0
	if verb == "deposit" then
		n = math.min(inbox.size(p), I.stack - s.doc.bag.light)
		if n == 0 then
			s.busy = false
			emit(p, s, if inbox.size(p) > 0 then "stack" else "empty")
			return
		end
	end
	local status = transact(p, s, verb, id, n)
	s.busy = false
	if s.doc and not s.leaving and (verb == "open" or verb == "equip" or verb == "clear") then
		appearance(p, s)
	end
	emit(p, s, status)
	if not s.leaving then
		local failed = s.pulse.failed
		Pulse.record(s.pulse, verb, status, function(step, label)
			if live then
				game:GetService("AnalyticsService"):LogFunnelStepEvent(p, "LumenRouteV1", s.journey, step, label, {})
			end
		end)
		if not failed and s.pulse.failed then
			warn("Pulse: funnel interrupted")
		end
	end
end
local function join(p)
	if sessions[p] or stopping then
		return
	end
	local s = {
		owner = Http:GenerateGUID(false),
		journey = Http:GenerateGUID(false),
		pulse = Pulse.new(),
		view = 0,
		busy = false,
		blocked = false,
		nextAction = 0,
		nextRead = 0,
		leaving = false,
		flush = os.clock() + 8 + math.random() * 5,
		renewBefore = 70 + math.random(0, 10),
	}
	sessions[p] = s
	s.spawn = p.CharacterAdded:Connect(function()
		appearance(p, s)
	end)
	perform(p, s, "open")
end
local function leave(p)
	local s = sessions[p]
	if not s or s.leaving then
		return
	end
	s.leaving = true
	s.spawn:Disconnect()
	while s.busy do
		task.wait(0.1)
	end
	if s.doc and not s.blocked then
		if inbox.size(p) > 0 then
			perform(p, s, "deposit")
		end
		if not s.blocked then
			transact(p, s, "release")
		end
	end
	if inbox.size(p) > 0 then
		warn("PrismaVault: unsaved temporary lights", inbox.size(p))
	end
	inbox.drop(p)
	sessions[p] = nil
end
Players.PlayerAdded:Connect(join)
Players.PlayerRemoving:Connect(leave)
for _, p in Players:GetPlayers() do
	task.spawn(join, p)
end
local actions = { craft = true, equip = true, clear = true, protect = true, unprotect = true, deposit = true }
wire.OnServerEvent:Connect(function(p, verb, rev, id)
	local s = sessions[p]
	if not s or s.leaving or stopping then
		return
	end
	local now = os.clock()
	if verb == "read" then
		if now >= s.nextRead then
			s.nextRead = now + 1
			emit(p, s, if s.blocked then "blocked" elseif s.busy then "waiting" else "sync")
		end
		return
	end
	if type(verb) ~= "string" or not actions[verb] or type(id) ~= "string" or #id > 11 or not I.nat(rev, 1e12) then
		return
	end
	if now < s.nextAction then
		if now >= s.nextRead then
			s.nextRead = now + 1
			emit(p, s, "wait")
		end
		return
	end
	s.nextAction = now + 1.2
	if s.busy or s.blocked or not s.doc or rev ~= s.doc.rev then
		emit(p, s, "refresh")
		return
	end
	if verb ~= "deposit" then
		local result, reason = I.change(s.doc.bag, verb, id, 0)
		if not result then
			emit(p, s, reason)
			return
		end
	end
	perform(p, s, verb, id)
end)
local B = require(script.Parent.Budget)
local budget = B.new(4, 6)
local function schedule(p, s, verb)
	if not B.start(budget, verb == "renew") then
		return false
	end
	task.spawn(function()
		local ok = pcall(function()
			if sessions[p] == s and not s.leaving then
				perform(p, s, verb)
			end
		end)
		B.done(budget)
		if not ok then
			s.busy = false
			s.blocked = true
			warn("Vault periodic task failed")
		end
	end)
	return true
end
task.spawn(function()
	while not stopping do
		task.wait(1)
		if stopping then
			break
		end
		B.reset(budget)
		local now = os.time()
		local clock = os.clock()
		local jobs = {}
		for p, s in sessions do
			if s.doc and not s.busy and not s.leaving and not s.blocked then
				if s.doc.expires - now <= s.renewBefore then
					table.insert(jobs, { p = p, s = s, verb = "renew", due = s.doc.expires })
				elseif clock >= s.flush and inbox.size(p) > 0 and s.doc.bag.light < I.stack then
					table.insert(jobs, { p = p, s = s, verb = "deposit", due = s.flush })
				end
			end
		end
		table.sort(jobs, function(a, b)
			if a.verb ~= b.verb then
				return a.verb == "renew"
			end
			return a.due < b.due
		end)
		for _, job in jobs do
			if not schedule(job.p, job.s, job.verb) then
				break
			end
			if job.verb == "deposit" then
				job.s.flush = clock + 10 + math.random() * 5
			end
		end
	end
end)
game:BindToClose(function()
	stopping = true
	local deadline = os.clock() + 24
	for p in sessions do
		task.spawn(leave, p)
	end
	while next(sessions) and os.clock() < deadline do
		task.wait(0.1)
	end
	if next(sessions) then
		warn("PrismaVault: pending shutdown")
	end
end)
