# Del clic a la partida

## Tres conexiones que conviene comprobar por separado

1. **Codex y Studio.** Ambos manifiestos MCP de Director declaran Roblox_Studio mediante cmd.exe y el lanzador local de Roblox. Comprueba la existencia de %LOCALAPPDATA%\Roblox\mcp.bat, abre la experiencia de prueba, habilita MCP en Studio, revisa las herramientas expuestas y enumera las sesiones con list_roblox_studios si está disponible. Confirma el studio_id y el lugar antes de actuar. Verifica una lectura del árbol de UI y registra su ruta. Si falta el lanzador, revisa instalación y configuración oficial. Una entrada en JSON solo acredita configuración. [MCP](https://create.roblox.com/docs/studio/mcp)
2. **Jugador y servidor.** Dibuja la secuencia entrada → intención → validación → mutación → respuesta → vista. El cliente envía la acción con ID de operación y revisión conocida. El servidor determina identidad por el emisor, comprueba permisos, cupo, fase y límites de frecuencia. Serializa cambios sobre la misma plaza. Guarda el resultado por jugador y operación durante la ventana de repetición, rechazando reutilización con otros parámetros. Devuelve estado y revisión. [Remotos](https://create.roblox.com/docs/scripting/events/remote)
3. **Servidor y destino.** Diferencia invitación aceptada, plaza reservada, traslado iniciado y llegada confirmada. Mantén un identificador de viaje y expiración. Tras un fallo parcial muestra quién llegó y ofrece reagruparse o volver. Para probar teleports hace falta una experiencia de prueba publicada y el cliente Roblox. [Traslados](https://create.roblox.com/docs/reference/engine/classes/TeleportService)

## Contrato de navegación

Mantén por separado ruta, capa modal, operación, revisión del dominio y generación de vista. Un único controlador proyecta esos datos a Enabled, Visible, Interactable, selección, texto, sonido y estado de animación. Evita que cada evento alterne la visibilidad de forma independiente. Al montar recibe la instantánea actual. Al desmontar incrementa la generación, desconecta eventos locales, cancela tweens y libera contextos. La lógica de operación vive fuera de la ventana.

| Estado | Qué ve y puede hacer | Salida comprobable |
|---|---|---|
| Sin datos | Esqueleto y volver. Sin cartel de evento hasta validar fase | Instantánea válida o error recuperable |
| Disponible | Unirse y volver. Motivo si falta permiso | Activar una vez pasa a pendiente antes de enviar |
| Pendiente | Entrando, salida y detalle. Sin segundo envío | Respuesta del mismo ID o vencimiento local |
| Incierto | Comprobando plaza, consultar y salir | Consultar ID original. Si sigue incierto, limitar sondeo y ofrecer reabrir |
| Denegado | Sala llena, buscar otra o volver | Refrescar lista y permitir nueva operación |
| Confirmado | Tu plaza, lista y abandonar | Abandonar exige su propia confirmación de servidor |
| Cerrado | Juego visible y foco restaurado | Solo entrada explícita abre de nuevo |
| Evento finalizado | Resumen si procede, sin entrada nueva | Resolver partidas admitidas según regla de edición |

Cerrar oculta la vista. Para cancelar realmente una cola envía intención separada y resuelve la carrera con la asignación en servidor. Tras reconectar pide instantánea y estado de operaciones pendientes. Si llega una diferencia de revisión 9 tras la 7, solicita instantánea y descarta diferencias hasta recuperar continuidad. Usa época de sesión para revisiones que reinician. Una respuesta de otra generación puede actualizar datos del dominio si sigue siendo válida, jamás tomar el foco.

## Botón trabado y elementos fantasma

- **No recibe entrada.** Inspecciona ScreenGui.Enabled, Visible en ancestros, tamaño absoluto, recorte, DisplayOrder, ZIndex y capas transparentes. Revisa Interactable del botón y Active para activación y absorción de entrada. Selectable controla navegación con mando. Ocultar solo el fondo deja posibles zonas de interacción. Añade un contador de Activated y compara con intenciones enviadas. [GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton) · [GuiObject](https://create.roblox.com/docs/reference/engine/classes/GuiObject)
- **Se activa dos veces.** Usa Activated como vía común cuando proceda. No dupliques la acción por MouseButton1Click y atajos. Si hay teclado directo o varias vistas, todas pasan por la misma guarda síncrona. Conecta una vez por montaje. Tras veinte aperturas una pulsación debe generar una solicitud. [Entrada](https://create.roblox.com/docs/input)
- **El mando queda atrapado.** Guarda GuiService.SelectedObject. Al abrir selecciona una opción visible, restringe navegación al modal, desactiva las acciones del mundo que compiten y conserva volver. Al cerrar restaura el elemento anterior si sigue montado o selecciona un destino seguro. Comprueba también el cambio de táctil a mando y el teclado de chat. [GuiService](https://create.roblox.com/docs/reference/engine/classes/GuiService) · [Contextos](https://create.roblox.com/docs/reference/engine/classes/InputContext) · [Enlaces](https://create.roblox.com/docs/reference/engine/classes/InputBinding)
- **Aparece antes de tiempo.** Inicia capas opcionales cerradas, incluso en StarterGui. Verifica ResetOnSpawn y el propietario de cada pantalla en PlayerGui. Prueba muerte con panel abierto, carga lenta y llegada sin escenario local aún disponible. Usa límite de espera y salida. [Carga](https://create.roblox.com/docs/players/loading-screens)
- **Se congela al enviar.** Registra activación, envío, recepción, decisión, respuesta y render con el mismo ID. Localiza el primer salto ausente. Distingue servidor lento de control bloqueado. No supongas fracaso por un temporizador local. Para una mutación crítica busca su resultado antes de ofrecer repetir.

## Motion y feedback sincronizados

Una presión puede iluminar el borde inmediatamente. La plaza, la fanfarria y el saldo requieren confirmación. Un aviso de fallo explica la causa y ofrece una acción. El audio añade información redundante con forma y texto. Prueba sin sonido, con movimiento reducido y durante otro modal. [Accesibilidad](https://create.roblox.com/docs/production/publishing/accessibility) · [Animación de UI](https://create.roblox.com/docs/ui/animation)

Antes de sustituir un tween invalida su generación y retira su conexión. Cancel puede disparar Completed con Cancelled y deja las propiedades en su posición intermedia. En el callback exige PlaybackState.Completed, generación vigente, destino todavía solicitado e instancia montada. Al invertir dirección arranca desde el estado visual actual. Al desmontar fija el estado canónico. Una sola escritura por propiedad. [TweenBase](https://create.roblox.com/docs/reference/engine/classes/TweenBase) · [PlaybackState](https://create.roblox.com/docs/reference/engine/enums/PlaybackState)

Para una escena compartida distribuye ID de escena, revisión, inicio según reloj del servidor y duración. Calcula progreso local limitado entre 0 y 1 con (GetServerTimeNow() − inicio) / duración positiva. Antes del inicio espera. Quien llega tarde entra en fase y omite sonidos pasados. Tras el final aplica la pose final. Nunca otorgues crédito desde un marcador local. [Reloj](https://create.roblox.com/docs/reference/engine/classes/Workspace)

Crea Animator en el servidor para replicación. Para criaturas ajenas al personaje del jugador inicia la pista en servidor. En rig comprueba anclajes, prioridades, mezcla, velocidad, pie plantado y marcadores de contacto. Asocia destello y SFX al mismo marcador por reproducción, desconecta al interrumpir. Captura dos clientes y servidor, alinea por instante compartido y mide desfase de contacto, inicio y cierre por separado. [Animator](https://create.roblox.com/docs/reference/engine/classes/Animator) · [Eventos](https://create.roblox.com/docs/animation/events)

## Grid, espaciado y coherencia visual

Propuesta de prototipo en píxeles de interfaz. Define tokens de 4 para icono y detalle, 8 dentro de grupos, 12 entre tarjetas, 16 en bordes y 24 entre secciones. Escoge una jerarquía de títulos, cuerpo y datos. Usa la misma forma, nombre, color semántico y orden para cada acción en lobby, HUD y resumen. Un estado desactivado debe seguir explicando la causa. No uses solo color para indicar rareza o disponibilidad.

Calcula A a partir del ancho útil tras insets, márgenes y barra de scroll, evitando restar dos veces lo ya descontado. Para ancho mínimo M y espacio G usa N = máximo(1, piso((A + G) / (M + G))). El ancho entero es piso((A − (N − 1) × G) / N). Distribuye el sobrante en los bordes. Con A = 344, M = 160 y G = 12 salen dos columnas de 166. Si A es menor que M, usa una tarjeta compacta con texto a varias líneas y acciones debajo. [Áreas seguras](https://create.roblox.com/docs/reference/engine/enums/ScreenInsets) · [Posición](https://create.roblox.com/docs/ui/position-and-size)

Usa UIGridLayout cuando todas las celdas compartan medidas. Ajusta CellPadding, CellSize y FillDirectionMaxCells al cambiar AbsoluteSize del contenedor. Valida AbsoluteContentSize y el último elemento desplazable. Para filas de texto variable prueba UIListLayout y AutomaticSize en el eje de lectura. Evita que tween y layout controlen Position del mismo hijo, anima el interior. [Grid](https://create.roblox.com/docs/reference/engine/classes/UIGridLayout) · [Tablas](https://create.roblox.com/docs/ui/grid-table-layouts) · [Listas](https://create.roblox.com/docs/ui/list-flex-layouts)

## Prueba de aceptación

| Ensayo | Evidencia mínima | Bloquea entrega si |
|---|---|---|
| Dos clientes reclaman el último hueco | Dos decisiones y recuento final | Hay sobrecupo o rechazo sin salida |
| Doble toque, demora, cerrar, volver, respuesta tardía | Una operación, grabación y revisión | Reaparece la capa, queda un bloqueo o se duplica el efecto |
| Atrás durante apertura, reapertura durante cierre | Estado y generación por callback | Se oculta la vista nueva o se pierde el foco |
| Cambio de fase, muerte, nueva conexión | Vista inicial y final por cliente | Se ofrece una entrada vencida o se pierde un derecho |
| Pantalla estrecha, panorámica, mando y texto largo | Capturas de primera y última fila y recorrido de foco | Hay recorte, solapamiento o control inalcanzable |
| Red simulada, sonido apagado, FPS desigual | Trazas y vídeo con marcadores | Se altera la regla o falta una señal esencial |

Prueba ancho útil de 331, 332 y 333 con mínimo 160 y espacio 12. Alterna idioma y abre el teclado virtual. Repite en dispositivo físico. Registra versión, entrada, perfil de red, esperado, observado y prueba tras corregir. Mantén los casos sin ejecutar como pendientes. [Studio](https://create.roblox.com/docs/studio/testing-modes) · [Red](https://create.roblox.com/docs/studio/network-simulator) · [Dispositivos](https://create.roblox.com/docs/studio/device-simulator) · [Diseño adaptable](https://create.roblox.com/docs/production/publishing/adaptive-design) · [Traducciones](https://create.roblox.com/docs/production/localization/manual-translations)
