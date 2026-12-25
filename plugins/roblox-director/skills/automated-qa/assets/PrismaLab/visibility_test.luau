local v = require("./Visibility")
local a = require("./Lumen")
local rows = {}
for i = 1, 1000 do
	rows[i] = { id = i, distance = i, own = i == 1000 }
end
local levels = v.choose(rows, {})
local near, far = 0, 0
for _, lod in levels do
	if lod == "near" then
		near += 1
	else
		far += 1
	end
end
assert(levels[1000] == "near" and near == 4 and far == 8)
local function single(d, old)
	return v.choose({ { id = 1, distance = d, own = false } }, old)[1]
end
assert(single(27, {}) == "far" and single(27, { [1] = "near" }) == "near")
assert(single(80, {}) == nil and single(80, { [1] = "far" }) == "far")
assert(single(85, { [1] = "far" }) == nil)
local parts, count = {}, 0
for _, piece in a.parts do
	assert(not parts[piece[1]] and a.materials[piece[8]])
	parts[piece[1]] = true
	if piece[10] == 1 or piece[1] == "lure" then
		count += 1
	end
end
assert(parts.lure and parts.beacon and parts.eyeL and parts.eyeR)
assert(#a.parts == 29 and count == 9)
print("LOD 1000 candidates, 4 near, 8 far, cap", near * #a.parts + far * count, "parts")
