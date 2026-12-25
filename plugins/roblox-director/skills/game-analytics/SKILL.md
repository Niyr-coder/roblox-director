---
name: game-analytics
description: "Roblox · Eventos, embudos, cohortes y experimentos. Diccionario de eventos, unidad, denominador y exclusiones."
---
# Analytics, Telemetry & Data-Driven Game Design

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 18 · [Índice](../studio/references/indice.md)

**Entrega.** Diccionario de eventos, unidad, denominador y exclusiones. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Privacidad → [player-safety](../player-safety/SKILL.md).
- Retorno → [player-retention](../player-retention/SKILL.md).
- Atribución → [growth-intelligence](../growth-intelligence/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera contrato, población, versión de datos, brazo y corte.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, game-analytics y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Define pregunta y denominador. Consulta el [contrato sintético](assets/README.md), [analizador](scripts/cohorts.py) y [módulo de servidor](../release-engineering/assets/PrismaPulse/Pulse.luau). Separa medición simulada, envío y recepción. Vincula la decisión a [Entregas](../release-engineering/SKILL.md). Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [A01 · Plan de medición y decisiones](references/A01.md)
- [A02 · Contrato de eventos](references/A02.md)
- [A03 · Instrumentación en Roblox](references/A03.md)
- [A04 · Escala, fiabilidad y privacidad](references/A04.md)
- [A05 · Calidad, ingesta y reconciliación](references/A05.md)
- [A06 · Embudos y primera sesión](references/A06.md)
- [A07 · Retención y cohortes](references/A07.md)
- [A08 · Adquisición y participación](references/A08.md)
- [A09 · Economía, ingresos y derechos](references/A09.md)
- [A10 · Experimentos y causalidad](references/A10.md)
- [A11 · Paneles y alertas accionables](references/A11.md)
- [A12 · Decisiones de diseño y aprendizaje](references/A12.md)


[Contrato de los ejemplos de esta edición](references/UnidadesRC.md)
