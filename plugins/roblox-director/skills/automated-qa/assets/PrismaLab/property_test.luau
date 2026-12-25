local I = require("./Inventory")
local verbs = { "deposit", "craft", "craft", "equip", "clear", "protect", "unprotect", "recycle" }
for seed = 1, 100 do
	local r = seed
	local function nextInt(n)
		r = r * 16807 % 2147483647
		return r % n + 1
	end
	local bag = I.new()
	local total = 0
	for step = 1, 200 do
		local verb = verbs[nextInt(#verbs)]
		local target = "p" .. nextInt(math.max(1, bag.serial))
		local amount = nextInt(6)
		local prior = bag.light + 3 * I.count(bag)
		local updated = I.change(bag, verb, target, amount)
		local label = string.format("seed=%d step=%d", seed, step)
		assert(bag.light + 3 * I.count(bag) == prior, label)
		if updated then
			if verb == "deposit" then
				total += amount
			elseif verb == "recycle" then
				total -= 2
			end
			assert(updated.serial >= bag.serial, label)
			bag = updated
		end
		assert(I.valid(bag) and bag.light + 3 * I.count(bag) == total, label)
	end
end
print("100 seeds x 200 actions: conservation and references OK")
