# Pausa de admisión a rondas

Muestra para un lugar privado de pruebas. No instala objetos en Studio automáticamente. Conserva una copia de los scripts previos. Si existe RoundAdmin, integra con el servicio existente o usa otro nombre coherente en todos los archivos.

1. En ServerScriptService crea una carpeta RoundOps con el ModuleScript Policy y el Script RoundAdmin a partir de los archivos correspondientes. En StarterPlayerScripts coloca RoundPanel como LocalScript. No copies test.luau al juego.
2. En RoundAdmin sustituye la tabla vacía de operators por una tabla con la forma `{[123456] = true}` usando el UserId real del operador de prueba. En multicliente comprueba el identificador simulado en servidor. Por defecto nadie tiene permisos.
3. En el controlador de rondas del servidor, antes del bucle, resuelve `local gate = game:GetService("ReplicatedStorage"):WaitForChild("RoundAdmin", 10)`. Si falta, registra el error y bloquea el inicio. En cada transición de espera a partida, justo antes de comprometer la transición y sin ceder ejecución, aplica `if gate:GetAttribute("Paused") ~= false then return end` dentro de la función que intenta iniciar la ronda. Reintenta desde el temporizador de espera. Una ronda en curso sigue hasta el final.
4. Ejecuta Server & Clients con dos jugadores. Solo el operador ve el botón. Comprueba el atributo en servidor, el registro en Output y el comportamiento de la ronda. Vuelve a pulsar tras dos segundos. Repite al reaparecer. La pausa no persiste entre servidores. El botón muestra la acción disponible según el atributo replicado. El retardo visual local no garantiza confirmación.
5. Para retirar el ejemplo restaura primero el controlador anterior, retira los tres scripts y reinicia la prueba. La instancia remota solo vive durante la sesión.

En esta carpeta ejecuta `lune run test.luau` para probar la política pura. Las pruebas no cubren replicación, interfaz ni el controlador de rondas. Los rechazos repetidos se agrupan en el registro temporal. Para producción añade auditoría persistente y confirmación visible de errores.
