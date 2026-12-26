--!strict
-- Levanta en Studio un objeto de la forja con mallas e imagen editables. Sirve para mirar y animar:
-- lo editable no se guarda con el lugar. La versión final entra importando el GLB.
local AssetService = game:GetService("AssetService")
local EncodingService = game:GetService("EncodingService")

local AMPLIAR = 2 -- cada texel ocupa varios píxeles, así Roblox no lo difumina

local function leer(carpeta: Instance, nombre: string, partes: number): buffer
	local trozos = table.create(partes)
	for i = 1, partes do
		trozos[i] = (require :: any)(carpeta:FindFirstChild(`{nombre}_{i}`))
	end
	return EncodingService:Base64Decode(buffer.fromstring(table.concat(trozos)))
end

local function imagen(carpeta: Instance, ficha: any): EditableImage
	local paleta = EncodingService:Base64Decode(buffer.fromstring(ficha.paleta))
	local indices = leer(carpeta, "pixeles", ficha.pixeles)
	local ancho, alto = ficha.ancho * AMPLIAR, ficha.alto * AMPLIAR
	local salida = buffer.create(ancho * alto * 4)
	for y = 0, alto - 1 do
		for x = 0, ancho - 1 do
			local n = (y // AMPLIAR) * ficha.ancho + x // AMPLIAR
			local c = if ficha.bytes == 1 then buffer.readu8(indices, n) else buffer.readu16(indices, n * 2)
			local o = (y * ancho + x) * 4
			buffer.copy(salida, o, paleta, c * 3, 3)
			buffer.writeu8(salida, o + 3, 255)
		end
	end
	local img = AssetService:CreateEditableImage({ Size = Vector2.new(ancho, alto) })
	img:WritePixelsBuffer(Vector2.zero, img.Size, salida)
	return img
end

-- Roblox no centra la malla en su parte: se centra aquí y se devuelve cuánto se movió
local function malla(datos: buffer, triangulos: number): (EditableMesh, Vector3)
	local m = AssetService:CreateEditableMesh()
	local function punto(o: number): Vector3
		return Vector3.new(buffer.readf32(datos, o), buffer.readf32(datos, o + 4), buffer.readf32(datos, o + 8))
	end
	local lo, hi = Vector3.one * math.huge, Vector3.one * -math.huge
	for n = 0, triangulos * 3 - 1 do
		local p = punto(n * 20)
		lo, hi = lo:Min(p), hi:Max(p)
	end
	local centro = (lo + hi) / 2
	for t = 0, triangulos - 1 do
		local v, uv, p = {}, {}, {}
		for k = 0, 2 do
			local o = (t * 3 + k) * 20
			p[k + 1] = punto(o) - centro
			v[k + 1] = m:AddVertex(p[k + 1])
			uv[k + 1] = m:AddUV(Vector2.new(buffer.readf32(datos, o + 12), buffer.readf32(datos, o + 16)))
		end
		local cara = m:AddTriangle(v[1], v[2], v[3])
		local n = m:AddNormal((p[2] - p[1]):Cross(p[3] - p[1]).Unit) -- una normal por cara: planos limpios
		m:SetFaceNormals(cara, { n, n, n })
		m:SetFaceUVs(cara, uv)
	end
	return m, centro
end

return function(carpeta: Instance): Model
	local ficha = (require :: any)(carpeta:FindFirstChild("Ficha"))
	local img = imagen(carpeta, ficha)
	local modelo = Instance.new("Model")
	modelo.Name = ficha.nombre
	local raiz = Instance.new("Part")
	raiz.Name, raiz.Size, raiz.Transparency = "Raiz", Vector3.one * 0.2, 1
	raiz.CanCollide, raiz.CanQuery, raiz.CanTouch, raiz.Anchored = false, false, false, true
	raiz.Parent = modelo
	modelo.PrimaryPart = raiz
	for _, pieza in ficha.piezas do
		local em, centro = malla(leer(carpeta, pieza.nombre, pieza.partes), pieza.triangulos)
		local parte = AssetService:CreateMeshPartAsync(Content.fromObject(em), { CollisionFidelity = Enum.CollisionFidelity.Box })
		parte.Name = pieza.nombre
		parte.TextureContent = Content.fromObject(img)
		parte.CanCollide, parte.CanQuery, parte.CanTouch, parte.Massless = false, false, false, true
		parte.PivotOffset = CFrame.new(-centro)
		parte.CFrame = CFrame.new(pieza.pivote + centro)
		parte.Parent = modelo
		local union = Instance.new("Motor6D")
		union.Name = pieza.nombre
		union.Part0, union.Part1 = raiz, parte
		union.C0, union.C1 = CFrame.new(pieza.pivote), CFrame.new(-centro)
		union.Parent = raiz
	end
	return modelo
end
