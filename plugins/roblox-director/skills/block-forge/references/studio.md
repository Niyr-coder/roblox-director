# Llevarlo a Roblox

## Verlo sin subir nada

[Armar.luau](../scripts/Armar.luau) levanta el objeto con mallas e imagen editables. Pon el módulo y la carpeta `studio/` en ReplicatedStorage y ejecuta en Studio:

```lua
local RS = game:GetService("ReplicatedStorage")
local modelo = require(RS.Armar)(RS.KatanaJade)
modelo.Parent = workspace
```

Cada pieza queda unida a `Raiz` con un Motor6D en su pivote. Son uniones del objeto, no del avatar.

Lo editable no se guarda con el lugar. Sirve para mirar, medir y animar. En un juego publicado tiene permisos y presupuesto de memoria propios, así que la versión final usa el GLB.

## Versión final

Importa el GLB. La subida crea archivos permanentes en la cuenta, por eso necesita permiso del usuario. Después compara cantidad de piezas, tamaño, giro y textura con la hoja de fotos.

## Al mirar en Studio

- Míralo por delante, por detrás, de cerca y desde la cámara del jugador.
- Los texeles deben verse cuadrados. Si salen borrosos, sube `ampliar` sin pasar de 1024 píxeles por lado.
- El lado en sombra se oscurece mucho más que en las fotos. Revisa la luz del juego antes de aclarar la pintura.
- Las piezas pequeñas no llevan colisión. Usa una caja invisible para golpear o recoger.
