local texts = {
	Idle = {"Pier beacon • Ready", "Baliza del muelle • Disponible"},
	Alert = {"Pier siren • Move away from the water", "Sirena del muelle • Aléjate del agua"},
	Action = {"Sound alarm", "Activar alarma"},
	Pier = {"Pier", "Muelle"},
}
local catalog = Instance.new("LocalizationTable")
catalog.SourceLocaleId = "en"
local entries = {}
for key, pair in pairs(texts) do
	table.insert(entries, {Key=key, Source=pair[1], Context="", Example="Eco",
		Values={en=pair[1], es=pair[2]}})
end
catalog:SetEntries(entries)
return function(language, key)
	local ok, result = pcall(function()
		return catalog:GetTranslator(language):FormatByKey(key)
	end)
	if ok and result ~= "" and result ~= key then return result end
	local pair = texts[key] or texts.Idle
	return pair[language == "es" and 2 or 1]
end
