---
name: ui
description: "Roblox · Orientar una petición de interfaz o usabilidad. Acción principal, salida y dispositivo."
---
# UI, UX y controles

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 25, 36 · [Índice](../studio/references/indice.md)

**Entrega.** Acción principal, salida y dispositivo. Reunir criterios de uso y dispositivo. Remitir a los componentes vigentes.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Componente → [interface-systems](../interface-systems/SKILL.md).
- Acceso → [global-access](../global-access/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, ui y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Contrato por pantalla
Define intención, datos del servidor, acción primaria, salida, foco inicial y destino al cerrar. Dibuja estados vacío, cargando, disponible, pendiente, confirmado, rechazado, sin conexión y reintento. Conserva contexto si el inventario cambia durante la interacción. Separa HUD, menús y avisos por DisplayOrder y controla la entrada al abrir un modal.
## Implementación
- Ordena información por frecuencia. En exploración muestra brújula y objetivo. Al extraer muestra progreso y riesgo. Reserva desglose y comparación para el campamento. Mantén un único componente por patrón de botón, tarjeta y aviso.
- Usa AnchorPoint y Scale para posición relativa, Offset para espaciado, UIListLayout o UIGridLayout para flujo, AutomaticSize para contenido y UISizeConstraint para extremos. Evita fijar y autoajustar el mismo eje. Si usas TextScaled, limita tamaños y prueba textos largos. Respeta áreas seguras y controles de Roblox.
- Define acciones semánticas. Vincula interactuar a tecla, botón de mando y botón táctil según conflictos reales. Usa Activated para botones. Actualiza indicaciones al cambiar PreferredInput. Evita que una pulsación cierre el menú y dispare la herramienta. Desvincula acciones al salir.
- Para mando, establece SelectedObject cuando corresponda y comprueba las cuatro direcciones, regreso y restauración del foco. Para táctil, separa pulgar de movimiento, salto y cámara. Para teclado, respeta escritura en chat.
## Prueba de compra
Al pulsar deshabilita el envío repetido, muestra el producto y espera respuesta autoritativa. Si agota tiempo, reconcilia el estado antes de reenviar. Al perder saldo mientras se ve la ficha, conserva la selección y explica el importe que falta. No comuniques fallo solo con rojo o sonido.
## Evidencia
Compara teléfono estrecho, tableta, escritorio y televisor con textos expandidos, tamaño de texto aumentado y movimiento reducido. Verifica lectura sin audio, foco sin ratón, cambio de entrada en caliente y reapertura tras respawn. Adjunta captura y secuencia de acciones por fallo.

## Referencias de Roblox
- [ui/size-modifiers](https://create.roblox.com/docs/ui/size-modifiers)
- [ui/positioning-and-sizing](https://create.roblox.com/docs/ui/positioning-and-sizing)
- [input](https://create.roblox.com/docs/input)
- [input/gamepad](https://create.roblox.com/docs/input/gamepad)
- [input/mobile](https://create.roblox.com/docs/input/mobile)
- [production/localization](https://create.roblox.com/docs/production/localization)
