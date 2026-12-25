-- Select one imported model in Edit mode and run this read-only check in the Studio Command Bar.
local Selection = game:GetService("Selection")
local objects = Selection:Get()
assert(#objects == 1 and objects[1]:IsA("Model"), "Selecciona un Model importado")
local target = objects[1]
local byName = {}
local count = 0
for _, obj in target:GetDescendants() do
	if obj:IsA("Bone") then
		assert(not byName[obj.Name], "Hueso duplicado " .. obj.Name)
		byName[obj.Name] = obj
	elseif obj:IsA("MeshPart") then
		count += 1
	end
end
assert(count == 1, "Revisa la división de la malla")
for _, id in { "Root", "Torso", "Head", "TailA", "TailB", "TailC" } do
	assert(byName[id], "Falta " .. id)
end
for id, parent in { Torso = "Root", Head = "Torso", TailA = "Torso", TailB = "TailA", TailC = "TailB" } do
	assert(byName[id].Parent == byName[parent], "Revisa la jerarquía de " .. id)
end
local _, size = target:GetBoundingBox()
print("Bruma: jerarquía básica OK. Dimensiones en studs", size)
print("Revisar textura, frente, escala con avatar, pesos y clip en movimiento.")
