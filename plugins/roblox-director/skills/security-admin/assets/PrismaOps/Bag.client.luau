local player = game:GetService("Players").LocalPlayer
local remote = assert(game:GetService("ReplicatedStorage"):WaitForChild("VaultWire", 10))
local function ui(kind, parent, props)
	local obj = Instance.new(kind)
	for k, v in props do
		obj[k] = v
	end
	obj.Parent = parent
	return obj
end
local bg = Color3.fromRGB(15, 38, 54)
local mint = Color3.fromRGB(125, 238, 206)
local root =
	ui("ScreenGui", player:WaitForChild("PlayerGui"), { Name = "Vault", DisplayOrder = 12, ResetOnSpawn = false })
local function control(parent, text, x, y, w, h, button)
	local o = ui(if button then "TextButton" else "TextLabel", parent, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(x, y),
		Size = UDim2.fromScale(w, h),
		BackgroundTransparency = if button then 0 else 1,
		BackgroundColor3 = mint,
		TextColor3 = if button then bg else Color3.new(1, 1, 1),
		Text = text,
		TextScaled = true,
		Font = Enum.Font.GothamBold,
	})
	ui("UITextSizeConstraint", o, { MaxTextSize = 21 })
	ui("UICorner", o, { CornerRadius = UDim.new(0, 9) })
	return o
end
local panel = ui("Frame", root, {
	Size = UDim2.fromScale(0.94, 0.82),
	Position = UDim2.fromScale(0.5, 0.46),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = bg,
	Active = true,
	Visible = false,
})
ui("UISizeConstraint", panel, { MaxSize = Vector2.new(540, 410) })
ui("UICorner", panel, { CornerRadius = UDim.new(0, 14) })
local toggle = control(root, "Mochila", 0.5, 0.927, 0.42, 0.095, true)
local title = control(panel, "Inventario", 0.5, 0.09, 0.9, 0.1, false)
local info = control(panel, "Conectando…", 0.5, 0.24, 0.94, 0.12, false)
local pick = control(panel, "Siguiente", 0.5, 0.405, 0.9, 0.14, true)
local bank = control(panel, "Guardar luces", 0.266, 0.58, 0.43, 0.13, true)
local craft = control(panel, "Crear Lumen · 3", 0.734, 0.58, 0.43, 0.13, true)
local equip = control(panel, "Equipar", 0.266, 0.745, 0.43, 0.13, true)
local lock = control(panel, "Proteger", 0.734, 0.745, 0.43, 0.13, true)
local status = control(panel, "Esperando perfil", 0.5, 0.905, 0.94, 0.12, false)
local view, selected = nil, ""
local ids = {}
local waiting = false
local gen = 0
local function render()
	local bag = view and view.bag
	local ready = view and view.ready and not waiting
	local pet = bag and bag.pets[selected]
	for _, c in { bank, craft, equip, lock } do
		c.Interactable = ready == true and ((c ~= equip and c ~= lock) or pet ~= nil)
		c.Selectable = c.Interactable
		c.BackgroundColor3 = if c.Interactable then mint else Color3.fromRGB(144, 170, 175)
	end
	if not bag then
		return
	end
	title.Text = string.format("MOCHILA · %d/12 · %s", #ids, view.persist and "DataStore" or "Simulación local")
	info.Text = string.format("%d luces guardadas · %d pendientes", bag.light, view.pending)
	pick.Text = if pet
		then "Lumen " .. selected .. (pet.locked and " · protegido" or "") .. "  ›"
		else "Captura tres luces en el faro"
	equip.Text = if pet and bag.equipped == selected then "Retirar" else "Equipar"
	lock.Text = if pet and pet.locked then "Desproteger" else "Proteger"
end
local messages = {
	wait = "Espera un instante antes de repetir",
	ok = "Guardado",
	sync = "Actualizado",
	waiting = "Guardando…",
	absent = "Vuelve a intentarlo",
	locked = "Perfil ocupado",
	busy = "Perfil en otro servidor",
	blocked = "Perfil bloqueado. Vuelve a entrar",
	replayed = "Ya guardado",
	refresh = "Revisa el estado y vuelve a intentar",
	lost = "Sesión vencida. Vuelve a entrar",
	stack = "Almacén lleno",
	empty = "No quedan luces pendientes",
	materials = "Necesitas 3 luces guardadas",
	full = "Colección llena",
	unavailable = "Estado incierto. Vuelve a entrar",
}
local function read()
	remote:FireServer("read")
end
remote.OnClientEvent:Connect(function(s)
	if view and s.view <= view.view then
		return
	end
	view = s
	waiting = false
	gen += 1
	ids = {}
	if s.bag then
		for id in s.bag.pets do
			table.insert(ids, id)
		end
		table.sort(ids, function(a, b)
			return tonumber(a:sub(2)) < tonumber(b:sub(2))
		end)
		if not s.bag.pets[selected] then
			selected = ids[1] or ""
		end
	end
	status.Text = messages[s.msg] or "Perfil no disponible · " .. s.msg
	render()
end)
local function send(verb)
	if waiting or not view or not view.ready then
		return
	end
	waiting = true
	gen += 1
	local expected = gen
	status.Text = "Comprobando…"
	render()
	remote:FireServer(verb, view.rev, selected)
	task.delay(3, function()
		if expected == gen then
			status.Text = "Consultando… Cierra y abre para actualizar"
			read()
		end
	end)
end
toggle.Activated:Connect(function()
	panel.Visible = not panel.Visible
	toggle.Text = if panel.Visible then "Volver al faro" else "Mochila"
	local hud = player.PlayerGui:FindFirstChild("Prisma")
	if hud then
		hud.Enabled = not panel.Visible
	end
	if panel.Visible then
		read()
	end
end)
pick.Activated:Connect(function()
	if #ids > 0 then
		selected = ids[(table.find(ids, selected) or 0) % #ids + 1]
		render()
	end
end)
bank.Activated:Connect(function()
	send("deposit")
end)
craft.Activated:Connect(function()
	send("craft")
end)
equip.Activated:Connect(function()
	send(if view.bag.equipped == selected then "clear" else "equip")
end)
lock.Activated:Connect(function()
	send(if view.bag.pets[selected].locked then "unprotect" else "protect")
end)
render()
read()
