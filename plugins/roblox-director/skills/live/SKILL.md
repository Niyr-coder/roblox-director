---
name: live
description: "Roblox · Distinguir operaciones de contenido y medición. Tipo de evento y calendario."
---
# Analítica y operaciones

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Operación · 08, 18 · [Índice](../studio/references/indice.md)

**Entrega.** Tipo de evento y calendario. Distinguir evento de producto de evento de telemetría.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Contenido temporal → [liveops-content](../liveops-content/SKILL.md).
- Telemetría → [game-analytics](../game-analytics/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, live y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Plan de eventos
Asigna a cada evento una pregunta, disparador de servidor, unidad de conteo y campos acotados. Para primera sesión usa pasos ordenados de aparición, primera baliza, extracción y primera mejora. Para expediciones repetibles usa un identificador de embudo por intento según la API. No confundas una reaparición con usuario nuevo. Evita texto libre y datos personales.
## Diagnóstico
Ejemplo con 100 inicios, 80 balizas, 40 extracciones y 30 mejoras. La conversión total es 30 %. La mayor pérdida relativa se da de baliza a extracción, con 50 %. Segmenta por dispositivo y versión. Contrasta con fallos de ruta y desconexiones antes de reducir la dificultad. Mide retención por cohortes con igual ventana de observación.
## Operación
Para un evento temporal define inicio y cierre en UTC, versión de configuración, comportamiento al entrar tarde, premios pendientes y apagado seguro. Usa tiempo de servidor y una clave por edición y jugador para evitar duplicados. Si llegan dos mensajes de inicio, conserva una sola edición. Prueba antes, durante y después del cierre. Define por adelantado métricas de éxito y límites de errores, abandono y pérdida de rendimiento que disparan reversión.

## Referencias de Roblox
- [production/analytics/funnel-events](https://create.roblox.com/docs/production/analytics/funnel-events)
- [production/analytics/economy-events](https://create.roblox.com/docs/production/analytics/economy-events)
- [production/analytics/custom-events](https://create.roblox.com/docs/production/analytics/custom-events)
- [production/game-design/onboarding](https://create.roblox.com/docs/production/game-design/onboarding)
