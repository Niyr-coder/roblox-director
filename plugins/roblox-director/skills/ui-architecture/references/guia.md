# Arquitectura de UI y UX

Pantallas, rutas, componentes, foco, controles, adaptación y pruebas de interfaz en Roblox.

## Jerarquía y navegación

Dibuja el flujo de una persona nueva, una habitual y otra que vuelve de un traslado. Para cada ruta registra entrada, estado necesario, salida segura y qué hacer si el objeto desapareció. Distingue página, modal que detiene interacción, aviso no bloqueante y HUD permanente. Solo la capa superior consume Volver.

**Aplicación.** En un vestidor inspirado por Dress to Impress, elegir prenda abre edición, no elimina el conjunto. Atrás cancela vista previa y restaura la tarjeta. Si la prenda ya no existe vuelve a la categoría y explica el cambio.

**Prueba.** Recorre diez veces categoría → detalle → editar → atrás, también con inventario vacío. Cuenta conexiones de eventos, foco y selecciones. Deben volver a la línea base.

[GuiService](https://create.roblox.com/docs/reference/engine/classes/GuiService) · [InputContext](https://create.roblox.com/docs/reference/engine/classes/InputContext) · [Dress to Impress](https://www.roblox.com/games/11982772375/Dress-to-Impress)

## Estado y propiedad

Modela cargar, vacío, listo, pendiente, parcial, error, sin permiso y retirado. Separa inventario confirmado, borrador, petición en vuelo y animación. El controlador reduce eventos a estado y la vista representa ese estado completo sin invertir banderas por cada mensaje.

**Aplicación.** Al cosechar, marca una parcela pendiente. Si otra se actualiza, combina por ID y revisión. Si llega un inventario completo más nuevo sustituye los datos y conserva solo borradores compatibles.

**Prueba.** Inyecta confirmaciones en orden inverso, dos pulsaciones y cambio de personaje. Compara estado final y número de premios con el registro del servidor. Ante revisión ausente solicita instantánea.

[Client-server runtime](https://create.roblox.com/docs/projects/client-server) · [Remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote) · [Securing the client-server boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary) · [Grow a Garden](https://www.roblox.com/games/9254131015/Grow-a-Garden)

## Componentes y sistema visual

Define roles de color para superficie, texto, acción, peligro y selección. Anota tipografía, icono, relleno, radio y contraste por estado. Separa tokens de tema y tamaño del componente. Define predeterminado, foco, presión, pendiente, desactivado con razón y error. No dependas de hover.

**Aplicación.** Tarjeta de pez con ilustración, nombre, tamaño y acción. Conserva silueta al cargar. Pon la rareza como etiqueta e icono, reserva altura para dos líneas y evita que el brillo sustituya el foco.

**Prueba.** Entrega una lámina con todas las variantes, incluida una sin imagen y otra sin color. Compara posición de acción, pesos, esquinas y visibilidad con fondo claro y oscuro.

[Accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility) · [Adaptive design guidelines](https://create.roblox.com/docs/production/publishing/adaptive-design) · [Fisch](https://www.roblox.com/games/9050835756/Fisch)

## Grid y tipografía adaptable

Mide el contenedor final tras insets, márgenes y desplazamiento. Con ancho A, mínimo M y hueco G usa máximo de 1 y piso de (A+G)/(M+G). Distribuye sobrante entre bordes. Grid para celdas iguales, lista para alturas variables. Limita TextScaled con restricciones y prueba tamaños preferidos.

**Aplicación.** A=332, M=160, G=12 da dos tarjetas. A=331 pasa a una. Si una traducción crece, permite altura variable o rediseña la fila. Para inventarios grandes recicla celdas y desvincula la selección del índice físico.

**Prueba.** Prueba 331, 332, 333, rotación, barra de desplazamiento y teclado virtual. Exige primera y última celda accesibles, objetivo táctil fuera de los controles nativos y nada oculto bajo el recorte.

[UIGridLayout](https://create.roblox.com/docs/reference/engine/classes/UIGridLayout) · [List and flex layouts](https://create.roblox.com/docs/ui/list-flex-layouts) · [ScreenInsets](https://create.roblox.com/docs/reference/engine/enums/ScreenInsets) · [Manual translations](https://create.roblox.com/docs/production/localization/manual-translations) · [Wireframe your layouts](https://create.roblox.com/docs/tutorials/curriculums/user-interface-design/wireframe-your-layouts)

## Entrada y accesibilidad

Usa Activated para acción común, contexto para atajos y una guarda antes de cualquier espera. Al abrir un modal guarda selección, bloquea acciones incompatibles, establece destino válido y devuelve el foco al cierre. No sustraigas el teclado mientras alguien escribe.

**Aplicación.** En un constructor de barcos, pulsar A sobre una pieza del catálogo la previsualiza. Colocarla requiere otra acción cuando el mundo recupere el control. Marca posición válida con contorno, símbolo y texto.

**Prueba.** Alterna ratón, mando y tacto sin reiniciar. Desconecta el mando en confirmación. Comprueba que no se coloca ninguna pieza por accidente y que cancelar sigue disponible con movimiento reducido.

[GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton) · [GuiService](https://create.roblox.com/docs/reference/engine/classes/GuiService) · [InputBinding](https://create.roblox.com/docs/reference/engine/classes/InputBinding) · [Build A Boat For Treasure](https://www.roblox.com/games/537413528/Build-A-Boat-For-Treasure) · [Accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility)

## Errores y QA de interfaz

Traza apertura, activación, envío, aceptación, render y cierre por ID. Mide tiempo hasta respuesta local y hasta confirmación por separado. Si el primero crece revisa trabajo de render, si crece el segundo distingue red, cola y escritura. Registra también quienes nunca llegaron al final.

**Aplicación.** En un selector de minijuegos, si se pierde la votación muestra el mapa elegido por el servidor. No mantengas una ventana esperando para siempre un voto que ya caducó.

**Prueba.** Prueba servidor lento, objeto ausente, foco perdido y veinte reaperturas. Captura vídeo y traza antes y después. Escala cualquier operación sin salida, resultado falso o control inaccesible.

[Studio testing modes](https://create.roblox.com/docs/studio/testing-modes) · [Network Simulator](https://create.roblox.com/docs/studio/network-simulator) · [Device Simulator](https://create.roblox.com/docs/studio/device-simulator) · [Epic Minigames](https://www.roblox.com/games/277751860/Epic-Minigames) · [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
