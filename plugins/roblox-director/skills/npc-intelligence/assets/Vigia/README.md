# Vigía · código de referencia para Roblox
El material se entrega como fuente. No implica abrir Studio ni construir el lugar. Los módulos se pueden consultar por separado.

- [Brain.luau](Brain.luau) decide entre patrulla, persecución, búsqueda, preparación, golpe, recuperación y derrota. Incluye selección con preferencia por objetivo previo y decisiones de la mascota.
- [Combat.luau](Combat.luau) define cuotas, secuencias, acceso a acciones, ventanas de defensa, ayuda y barrido geométrico independiente.
- [Arena.server.luau](Arena.server.luau) conecta ambos con PathfindingService, movimiento plano, percepción, la baliza y el impulso. La geometría consultable está en Workspace.Map. No añadir coberturas fuera de ese conjunto sin actualizar el filtro.
- [Controls.client.luau](Controls.client.luau) define los controles y la interfaz. La presentación del agente se limita a volúmenes de color y rótulos. Los nombres Bruma y Vigía son identificadores ilustrativos.
- [default.project.json](default.project.json) describe la jerarquía Rojo. [test.luau](test.luau) y [verify.luau](verify.luau) son pruebas opcionales sin activación automática.

## Parámetros del ejemplo
Corte Q o X, máximo 10 studs, 26 de daño. Rayo E o Y, máximo 40, 14 de daño. Guardia F o B, 0,8 s y bloqueo de acción de 1,25 s. Baliza R o R1, 30 de vida y recarga global de 8 s. ContextActionService crea los botones táctiles. El rayo se dirige al centro del único jefe si entra en el cono. No se incluye apuntado libre.

## Límites de integración
La demostración plana usa esferas ancladas y no simula navegación vertical. Recalcula rutas con solicitudes concurrentes limitadas, sin garantías de equidad de cola. La percepción de un jefe recorre los jugadores, no es una solución para cientos de jefes. Las cantidades son ejemplos de diseño. La integración con personajes finales, autoridad de movimiento, compensación de red, escalado y dispositivos sigue abierta.

## Estado de revisión
Durante una sesión anterior a la aclaración del usuario, las piezas de la primera escena aparecieron en el origen en Studio. Se cambió la definición de posición a CFrame en la fuente. El resultado de esa corrección está pendiente. No distribuir el binario de la primera versión.

## Ejecución opcional, solo si el usuario la solicita
Desde esta carpeta, las órdenes disponibles son `lune run test.luau` para lógica, `rojo build . -o Vigia.rbxl` para generar una copia de laboratorio y `lune run verify.luau Vigia.rbxl` para inspeccionar esa copia. Son alcances diferentes. Abrir Studio, MCP, sesiones multijugador o CI requiere que la solicitud lo incluya. No hay publicación automática.
