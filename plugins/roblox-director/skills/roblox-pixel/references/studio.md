# Hoja regular en Roblox

El ejemplo [grid.json](../assets/grid.json) describe una hoja hipotética de 136 × 68 píxeles. Cuatro columnas y dos filas de 32 × 32, margen simétrico de un píxel, separación de dos y pivote común (16,29) dentro de la celda. Coordenadas desde arriba a la izquierda. Los cuadros se numeran desde 1. No se incluye una textura.

Desde la carpeta de la skill ejecuta `python scripts/check_atlas.py hoja.png assets/grid.json` con el archivo y la configuración correspondientes. El inspector solo lee. Código 0 indica geometría válida con posibles avisos, 1 indica cuadros vacíos y 2 indica entrada incompatible. Un borde ocupado puede ser deliberado. El inspector no deduce si el pivote artístico es correcto. Si los márgenes son asimétricos usa un manifiesto individual o normaliza primero.

## Vista previa en Studio
En un lugar de prueba, usa una imagen propia disponible en la experiencia. Crea un ImageLabel dentro de un ScreenGui, asigna Image y coloca como hijos el ModuleScript Atlas y un LocalScript con este ejemplo. El pivote del dibujo se sitúa en el centro del padre. Verifica las dimensiones de la textura disponible en Roblox antes de asumir que coinciden con el original.

```luau
local ui = script.Parent
local Atlas = require(ui.Atlas)
local g = {width=32,height=32,columns=4,rows=2,margin=1,gap=2,frames=8}
ui.BackgroundTransparency = 1
ui.ResampleMode = Enum.ResamplerMode.Pixelated
ui.Size = UDim2.fromOffset(96,96)
ui.AnchorPoint = Vector2.new(16/32,29/32)
ui.Position = UDim2.fromScale(0.5,0.5)
local start = os.clock()
local last = 0
local connection = game:GetService("RunService").PreRender:Connect(function()
    local frame = Atlas.frameAt(os.clock()-start,8,g.frames)
    if frame == last then return end
    local x,y,w,h = Atlas.rect(g,frame)
    ui.ImageRectSize = Vector2.new(w,h)
    ui.ImageRectOffset = Vector2.new(x,y)
    last = frame
end)
script.Destroying:Connect(function() connection:Disconnect() end)
```

Para producción pausa la actualización cuando no sea visible y agrupa muchas animaciones bajo un controlador. Un ciclo de 8 fps es una propuesta. Para anticipación larga e impacto breve define duraciones individuales. Comprueba visualmente el salto del cuadro 4 al 5 y del 8 al 1. Prueba a 1× y 3× con posiciones enteras y revisa el tamaño final tras UIScale. Si aparece el cuadro vecino, revisa desplazamientos, dimensiones y separación antes de retocar el dibujo. Para el mundo 3D comprueba profundidad, perspectiva y oclusión por separado. No supongas que la configuración de una interfaz controla materiales 3D.

[ImageLabel](https://create.roblox.com/docs/reference/engine/classes/ImageLabel) · [ResamplerMode](https://create.roblox.com/docs/reference/engine/enums/ResamplerMode)
