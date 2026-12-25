local p = require("./Policy")
local cases = {
	{99,100,0,true,false,false},
	{100,100,0,false,true,false},
	{100,100,0,true,true,true},
	{101,100,100,true,true,false},
	{101.5,100,0,true,true,false},
	{111,100,0,true,true,false},
	{112,100,0,true,false,false},
	{112,112,100,true,true,true},
}
for i,c in ipairs(cases) do
	local visible, ring = p.cue(c[1],c[2],c[3],c[4])
	assert(visible == c[5] and ring == c[6], "cue "..i)
end
assert(p.language("es-MX") == "es")
assert(p.language("ES_es") == "es")
assert(p.language("es") == "es")
assert(p.language("et") == "en")
assert(p.language("esperanto") == "en")
