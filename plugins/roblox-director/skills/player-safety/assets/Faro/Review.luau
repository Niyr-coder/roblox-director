--!strict
-- Solo servidor. Una cola por sesión. Ningún método aplica medidas.
local categories: {[string]:boolean} = table.freeze({harassment=true, fraud=true, danger=true, conduct=true})
type Case = {id:number, source:number, subject:number, reason:string, opened:number,
	state:string, revision:number, reviewer:number?, decision:string?, expires:number}
local function valid(n:number): boolean
	return n > 0 and n < math.huge and n % 1 == 0
end
local function new()
	local cases:{[number]:Case} = {}
	local nextId = 0
	local last = -math.huge
	local function prune(now:number)
		if now ~= now or now >= math.huge or now < 0 or now < last then return false end
		last = now
		for id, item in pairs(cases) do
			if item.expires <= now then cases[id] = nil end
		end
		return true
	end
	local function intake(source:number, subject:number, reason:string, now:number):string
		if not valid(source) or not valid(subject) or subject == source
			or not categories[reason] or not prune(now) then return "invalid" end
		local count, recent = 0, 0
		for _, item in pairs(cases) do
			count += 1
			if item.source == source and now - item.opened < 60 then
				recent += 1
				if item.subject == subject and item.reason == reason then return "duplicate" end
			end
		end
		local urgent = reason == "danger"
		if recent >= (if urgent then 4 else 3) then return "limited" end
		if count >= (if urgent then 128 else 112) then return "full" end
		nextId += 1
		cases[nextId] = {id=nextId,source=source,subject=subject,reason=reason,
			opened=now,expires=now+1800,revision=1,state="pending"}
		return "received"
	end
	local function decide(actor:number, role:string, id:number, revision:number, action:string, now:number):string
		if not valid(actor) or not prune(now) then return "invalid" end
		local item = cases[id]
		if not item then return "missing" end
		if actor == item.source or actor == item.subject then return "conflict" end
		if revision ~= item.revision then return "stale" end
		if role == "review" and item.state == "pending" and (action == "dismiss" or action == "refer") then
			item.reviewer = actor
			item.decision = action
			item.state = "reviewed"
		elseif role == "appeal" and item.state == "reviewed" and (action == "uphold" or action == "reopen") then
			if actor == item.reviewer then return "conflict" end
			item.state = if action == "reopen" then "pending" else "closed"
			if action == "reopen" then item.decision = nil end
		else return "denied" end
		item.revision += 1
		return item.state
	end
	local function pending(now:number)
		local list = {}
		if not prune(now) then return list end
		for _,item in pairs(cases) do
			if item.state == "pending" then
				table.insert(list,{id=item.id,reason=item.reason,revision=item.revision,opened=item.opened})
			end
		end
		table.sort(list,function(a,b)
			if (a.reason=="danger") ~= (b.reason=="danger") then return a.reason=="danger" end
			return a.id < b.id
		end)
		return list
	end
	return table.freeze({intake=intake,decide=decide,pending=pending,prune=prune})
end
return table.freeze({new=new})
