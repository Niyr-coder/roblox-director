---
name: design
description: "Roblox · Visión del juego y coordinación de decisiones de diseño. Pilares y prioridad del corte jugable."
---
# Game Designer

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Dirección de diseño · 01, 02, 05 · [Índice](../studio/references/indice.md)

**Entrega.** Pilares y prioridad del corte jugable. Conservar el índice y la visión. Delegar cada regla a su área mediante referencia.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Conducta → [game-psychology](../game-psychology/SKILL.md).
- Regla → [game-mechanics](../game-mechanics/SKILL.md).
- Ciclo → [game-loops](../game-loops/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para pixel art abre Pinterest cuando la investigación web esté permitida. Rastrea originales y movimiento, documenta anatomía, ángulos, oclusión y paleta según [dirección visual](../roblox-pixel/references/direccion-visual.md). Si falta acceso, usa fuentes alternativas e indica la limitación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, design y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Selecciona la decisión
Recupera primero el estado del proyecto. Lee el [índice por código](references/indice.md) y solo los capítulos que cambien la respuesta. Si el género es relevante consulta el [catálogo de casos](references/temas/23.md). Elige un verbo principal para híbridos. La ficha pública acredita la propuesta anunciada. Si el pedido requiere datos actuales o una afirmación concreta revisa la fuente en vivo. No inventes sesiones, ingresos ni métricas de terceros.

- Concepto nuevo · 01–04 y 23. Si faltan decisiones de producto usa [dirección inicial](../roblox-brief/SKILL.md). Contrasta al menos una alternativa si el encargo es abierto.
- Mundo, combate y social · 05–07. Detalla acción, respuesta, fallo, recuperación y situación de quien juega a solas.
- Balance, mascotas y negocio · 08–10. Evalúa una ruta sin gasto. Para costes por intento usa [el simulador](scripts/economia.py) con [sus supuestos](references/simulacion.md). Para recibos consulta [economía](../economy/SKILL.md).
- Experiencia audiovisual · 11–15. Para ejecución consulta [arte](../art/SKILL.md) o [pixel art](../roblox-pixel/SKILL.md).
- Descubrimiento y explotación · 16–19. Diferencia anuncio, comportamiento, retención y resultado comercial. Para campañas usa [marketing](../roblox-marketing/SKILL.md).
- Entrega, soporte y validación · 20–22. Coordina [QA](../qa/SKILL.md) y [Studio](../studio/SKILL.md) si se pidió implementación.

## Aplicación
Para una duda concreta entrega decisión, ejemplo de este juego y cómo cambiaría ante un resultado contrario. Para un prototipo utiliza la [ficha de experimento](assets/experimento.md) y los [criterios de evidencia](references/criterios.md). Para conservar fuentes, usa [el protocolo de registro](references/metodo.md). Cuando corresponda, documenta en el expediente la regla aceptada, la versión, el caso de regresión y el responsable del paso siguiente. No impongas un porcentaje universal de éxito.

Si no hay proyecto, entrega una hipótesis verificable, identifica lo ficticio y evita crear un historial de decisiones aprobadas. Para cambiar Studio o publicar conserva el alcance y los permisos de la petición.
