# Marea · arte y cámara en Roblox
Abre Marea.rbxl en una sesión de prueba y usa Play. Pulsa Ver faro para ver tres planos locales de dos segundos. Salta con el mismo botón. La cámara es independiente de los MP4 de doce segundos del manual. No hay red, entrega de objetos ni escritura de datos.

## Atlas opcional
Bruma.png tiene transparencia y mide 400 × 150. Conserva dimensiones y no recortes las celdas. Si el proyecto tiene permiso para importar esta imagen, tras la importación configura Atlas en StarterPlayer > StarterPlayerScripts > Marea con rbxassetid:// seguido del identificador de imagen. La versión distribuida deja Atlas vacío. No se hizo ninguna subida. Si no se carga, la cámara sigue funcionando. En Studio comprueba que la imagen recibida conserve dimensiones y colores. La animación opcional se muestra en la esquina y cambia de clip por plano. El salto se repite como estudio en bucle.

## Regresión de silueta · Bruma
La primera versión trazaba las patas y los pies como piezas cerradas. La revisión forma una sola masa exterior, articula hombro y muslo, dibuja la flexión del corvejón y mantiene las patas lejanas en sombra. No dibujes una línea transversal opaca donde el miembro continúa en el tronco. Si una pieza realmente se superpone, justifica el borde con profundidad. Mira reposo y extremos del trote a 1× y 6× sobre dos fondos y revisa apoyos con una marca en el suelo. El test de continuidad solo detecta cortes completos, el juicio visual sigue siendo necesario.

## Reproducción
En esta carpeta, con Python 3 y Pillow, ejecuta `python -B check.py`. Para regenerar en copia usa `python -B draw.py`. Ejecuta `lune run test.luau`, `rojo build . -o Marea.rbxl` y `lune run verify.luau Marea.rbxl`. Si cambias las exposiciones actualiza Clock.luau y el manifiesto juntos. El test compara los ticks de ambos.

## Pruebas en motor
1. Cancela a los 0,1, 2, 4 y 5,9 s. Repite tras reaparecer. Verifica cámara, FOV, sujeto, controles y botón tras volver.
2. Con movimiento reducido verifica tres encuadres fijos. Prueba mando, tacto, móvil estrecho y texto máximo. Si coinciden otras interfaces adapta el botón y el retrato a su área útil.
3. Confirma que solo hay un propietario. Para integrar en un juego con otros directores de cámara usa un coordinador compartido. El bloqueo local no detecta un segundo sistema que escriba Scriptable a la vez.
4. Registra versión de Studio, dispositivo, resultado y evidencia. Los tests de archivos no sustituyen esta matriz.
