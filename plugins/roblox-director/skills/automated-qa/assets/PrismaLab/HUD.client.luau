local RS = game:GetService("ReplicatedStorage")
local gui = game:GetService("GuiService")
local TS = game:GetService("TweenService")
local P = require(RS:WaitForChild("PrismaProtocol", 10))
local Scope = require(RS:WaitForChild("PrismaScope", 10))
local wire = assert(RS:WaitForChild("PrismaWire", 10), "missing PrismaWire")
local function create(kind, parent, props)
	local o = Instance.new(kind)
	for k, v in props do
		o[k] = v
	end
	o.Parent = parent
	return o
end
local function round(o)
	create("UICorner", o, { CornerRadius = UDim.new(0, 10) })
end
local screen = create(
	"ScreenGui",
	game.Players.LocalPlayer:WaitForChild("PlayerGui"),
	{ Name = "Prisma", ResetOnSpawn = false, ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets }
)
local navy = Color3.fromRGB(13, 37, 53)
local mint = Color3.fromRGB(109, 240, 200)
local gold = Color3.fromRGB(255, 205, 98)
local card = create("Frame", screen, {
	Size = UDim2.new(0.85, 0, 0.68, 0),
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.48),
	BackgroundColor3 = navy,
})
round(card)
create("UISizeConstraint", card, { MaxSize = Vector2.new(490, 310) })
local function label(kind, y, h, txt)
	local l = create(kind, card, {
		Position = UDim2.fromScale(0.06, y),
		Size = UDim2.fromScale(0.88, h),
		BackgroundTransparency = 1,
		Text = txt,
		TextScaled = true,
		Font = Enum.Font.GothamBold,
		TextColor3 = Color3.new(1, 1, 1),
	})
	create("UITextSizeConstraint", l, { MaxTextSize = 23 })
	return l
end
local title = label("TextLabel", 0.04, 0.13, "PUERTO PRISMA")
local score = label("TextLabel", 0.19, 0.1, "Buscando el faro…")
local track = create("Frame", card, {
	Position = UDim2.fromScale(0.08, 0.37),
	Size = UDim2.fromScale(0.84, 0.09),
	BackgroundColor3 = Color3.fromRGB(56, 92, 112),
	BorderSizePixel = 0,
})
local zone = create("Frame", track, {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.fromScale(0.5, 0),
	BackgroundColor3 = mint,
	BorderSizePixel = 0,
	Visible = false,
})
local ray = create("Frame", track, {
	Size = UDim2.new(0, 5, 1.6, 0),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = gold,
	BorderSizePixel = 0,
	Visible = false,
	ZIndex = 2,
})
local hint = label("TextLabel", 0.51, 0.14, "Captura al cruzar el centro")
local snap = label("TextButton", 0.70, 0.23, "Conectando…")
snap.BackgroundTransparency = 0
snap.BackgroundColor3 = mint
snap.TextColor3 = navy
round(snap)
local v = P.view()
local scope = Scope.new()
local function bind(signal, fn)
	local connection = signal:Connect(function(...)
		if scope.active then
			fn(...)
		end
	end)
	Scope.add(scope, function()
		connection:Disconnect()
	end)
end
local tween
local versionError = false
local msgs = {
	hit = "¡Luz capturada! +1",
	miss = "Fuera del centro · reintenta",
	used = "Una luz por vuelta",
	changed = "Nueva ronda",
	closed = "Entrada cerrada",
	absent = "No se registró · vuelve a intentar",
}
local function draw()
	local s = v.current
	local live = s ~= nil and s.open and not versionError
	snap.Interactable = not versionError and (v.stopped or (live and v.pending == nil))
	snap.Selectable = snap.Interactable
	snap.Text = if versionError
		then "Actualizar sesión"
		elseif v.stopped then "Reconectar"
		elseif v.pending then "Comprobando…"
		elseif not s then "Conectando…"
		elseif live then "Capturar luz"
		else "Pausa"
	snap.BackgroundColor3 = if snap.Interactable then mint else Color3.fromRGB(152, 178, 185)
	if snap.Interactable and game:GetService("UserInputService").GamepadEnabled and not gui.SelectedObject then
		gui.SelectedObject = snap
	end
	ray.Visible = live
	zone.Visible = live
	if s then
		local m = P.modes[s.season]
		if m then
			zone.Size = UDim2.fromScale(m.width, 1)
		end
		title.Text = "PRISMA  /  " .. (m and m.name or "Pausa")
		score.Text = string.format("Tus luces %d   ·   Equipo %d   ·   Ronda %d", s.score, s.total, s.epoch)
	end
	if versionError then
		hint.Text = "Versión incompatible. Vuelve a entrar."
	elseif v.stopped then
		hint.Text = "No hay respuesta del servidor"
	end
end
local function poll()
	if versionError then
		return
	end
	if P.poll(v, os.clock()) then
		if v.pending then
			hint.Text = "Verificando el resultado…"
			wire:FireServer(P.version, "settle", v.current.epoch, v.pending)
		else
			wire:FireServer(P.version, "read")
		end
	elseif v.stopped then
		draw()
	end
end
bind(wire.OnClientEvent, function(kind, data)
	if versionError then
		return
	end
	if kind == "room" then
		if P.merge(v, data) then
			draw()
		end
		return
	end
	if kind ~= "state" then
		return
	end
	local result = P.accept(v, data)
	if result == "stale" then
		return
	end
	if result == "version" then
		versionError = true
	end
	if result ~= "sync" then
		if tween then
			tween:Cancel()
		end
		zone.BackgroundColor3 = mint
		hint.Text = msgs[result] or "Captura al cruzar el centro"
		if result == "hit" and not gui.ReducedMotionEnabled then
			zone.BackgroundColor3 = gold
			tween = TS:Create(zone, TweenInfo.new(0.32), { BackgroundColor3 = mint })
			tween:Play()
		end
	elseif not v.pending then
		hint.Text = "Captura al cruzar el centro"
	end
	draw()
end)
bind(snap.Activated, function()
	if versionError then
		return
	end
	if v.stopped then
		v.stopped = false
		v.attempts = 0
		v.due = 0
		draw()
		poll()
		return
	end
	local id = P.begin(v, os.clock())
	if not id then
		return
	end
	draw()
	wire:FireServer(P.version, "snap", v.current.epoch, id)
end)
bind(game:GetService("RunService").RenderStepped, function()
	local s = v.current
	if s and screen.Enabled and ray.Visible then
		local x = P.beam(workspace:GetServerTimeNow(), P.modes[s.season])
		ray.Position = UDim2.fromScale(x, 0.5)
	end
	if not v.stopped and (not s or v.pending) then
		poll()
	end
end)
bind(screen.Destroying, function()
	if tween then
		tween:Cancel()
	end
	Scope.close(scope)
end)
draw()
poll()
