local RS = game:GetService("ReplicatedStorage")
local Run = game:GetService("RunService")
local wire = assert(RS:WaitForChild("OpsWire", 10))
local M = require(assert(RS:WaitForChild("Meter", 10)))
local meter = M.new(600)
local function obj(kind, parent, props)
	local o = Instance.new(kind)
	for k, v in props do
		o[k] = v
	end
	o.Parent = parent
	return o
end
local root = obj(
	"ScreenGui",
	game.Players.LocalPlayer:WaitForChild("PlayerGui"),
	{ Name = "Ops", DisplayOrder = 20, ResetOnSpawn = false, Enabled = false }
)
local dark = Color3.fromRGB(12, 34, 46)
local mint = Color3.fromRGB(128, 235, 196)
local function box(parent, btn, txt, x, y, w, h)
	local o = obj(if btn then "TextButton" else "TextLabel", parent, {
		Text = txt,
		Position = UDim2.fromScale(x, y),
		Size = UDim2.fromScale(w, h),
		TextScaled = true,
		TextWrapped = true,
		Font = Enum.Font.GothamBold,
		BackgroundColor3 = if btn then mint else dark,
		TextColor3 = if btn then dark else Color3.new(1, 1, 1),
		BorderSizePixel = 0,
	})
	obj("UITextSizeConstraint", o, { MaxTextSize = 18 })
	obj("UICorner", o, { CornerRadius = UDim.new(0, 9) })
	return o
end
local toggle = box(root, true, "OPS", 0.795, 0.88, 0.18, 0.097)
local desk = obj("Frame", root, {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.45),
	Size = UDim2.fromScale(0.92, 0.79),
	BackgroundColor3 = dark,
	Active = true,
	Visible = false,
})
obj("UISizeConstraint", desk, { MaxSize = Vector2.new(520, 350) })
obj("UICorner", desk, { CornerRadius = UDim.new(0, 15) })
local title = box(desk, false, "", 0.04, 0.04, 0.92, 0.13)
local timing = box(desk, false, "", 0.04, 0.2, 0.92, 0.27)
local hint = box(desk, false, "Actualizando…", 0.04, 0.48, 0.92, 0.22)
local pause = box(desk, true, "Pausar 30 s", 0.04, 0.76, 0.44, 0.16)
local resume = box(desk, true, "Reanudar", 0.52, 0.76, 0.44, 0.16)
local snapshot, last, untilAt = nil, -10, 0
local function close()
	desk.Visible = false
	toggle.Text = "OPS"
end
local function ask()
	last = os.clock()
	wire:FireServer("read")
end
toggle.Activated:Connect(function()
	if desk.Visible then
		close()
	else
		desk.Visible = true
		toggle.Text = "Volver"
		if os.clock() - last > 0.55 then
			ask()
		end
	end
end)
local function send(verb)
	if not snapshot or snapshot.role ~= "operator" then
		return
	end
	if os.clock() - last < 0.55 then
		hint.Text = "Espera un momento y vuelve a pulsar."
		return
	end
	last = os.clock()
	hint.Text = "Esperando al servidor…"
	wire:FireServer(verb, snapshot.rev)
end
pause.Activated:Connect(function()
	send("pause")
end)
resume.Activated:Connect(function()
	send("resume")
end)
local function line(label, m)
	if m.n == 0 then
		return label .. " · sin muestras"
	end
	return string.format("%s · n=%d · P50 %.1f · P95 %.1f · P99 %.1f ms", label, m.n, m.p50, m.p95, m.p99)
end
wire.OnClientEvent:Connect(function(s)
	if s.role == "none" then
		close()
		root.Enabled = false
		snapshot = nil
		return
	end
	root.Enabled = true
	snapshot = s
	untilAt = os.clock() + s.access
	title.Text = "SALA LOCAL   /   " .. (s.role == "operator" and "Operaciones" or "Observación")
	timing.Text = line("Heartbeat", s.stats) .. "\n" .. line("Cliente", M.read(meter))
	local message = if s.result == "stale"
		then "Estado cambiado. Revisa antes de repetir."
		elseif s.remaining > 0 then "Pausa de capturas · " .. s.remaining .. " s"
		else "Sin pausa de operaciones"
	hint.Text = message .. (s.base and "" or " · Entrada base cerrada")
	pause.Visible = s.role == "operator" and s.remaining == 0
	resume.Visible = s.role == "operator" and s.remaining > 0
end)
Run.RenderStepped:Connect(function(dt)
	if not root.Enabled then
		return
	end
	M.push(meter, dt)
	if os.clock() >= untilAt then
		close()
		root.Enabled = false
		snapshot = nil
	elseif desk.Visible and os.clock() - last >= 3 then
		ask()
	end
end)
ask()
