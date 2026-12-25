---
name: combat-engineering
description: "Roblox · Combate, habilidades, proyectiles y resolución de daño. Ventanas, autoridad, crédito y cancelación por vida."
---
# Combat Systems, Abilities, Physics & Interaction Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 30 · [Índice](../studio/references/indice.md)

**Entrega.** Ventanas, autoridad, crédito y cancelación por vida. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Predicción → [network-replication](../network-replication/SKILL.md).
- Marcador → [advanced-animation](../advanced-animation/SKILL.md).
- Botín → [reward-systems](../reward-systems/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera versión de habilidad, fase, autoridad, objetivo, cobertura y consumo.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, combat-engineering y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Completa el [contrato](assets/Contrato.md). Coordina con [IA](../npc-intelligence/SKILL.md) y consulta el [núcleo de combate](../npc-intelligence/assets/Vigia/Combat.luau). Distingue alcance de ejemplo, reglas del juego y límites de producción. Según el encargo enlaza [redes](../network-replication/SKILL.md), [seguridad](../security-admin/SKILL.md), [rendimiento](../performance-engineering/SKILL.md), [personajes](../character-design/SKILL.md), [mundo](../world-building/SKILL.md), [movimiento](../advanced-animation/SKILL.md), [efectos](../effects-audio/SKILL.md), [sprites](../sprite-engineering/SKILL.md), [cine](../cinematic-production/SKILL.md), [interfaz](../interface-systems/SKILL.md), [arte](../art-direction/SKILL.md), [Blender](../blender-engineering/SKILL.md), [marca](../visual-marketing/SKILL.md), [analítica](../game-analytics/SKILL.md) y [entregas](../release-engineering/SKILL.md).

- [B01 · Contrato de combate y autoridad](references/B01.md)
- [B02 · Entrada, combos y máquina de habilidades](references/B02.md)
- [B03 · Datos de habilidades y efectos persistentes](references/B03.md)
- [B04 · Cuerpo a cuerpo, hitboxes y hurtboxes](references/B04.md)
- [B05 · Rayos, proyectiles y balística](references/B05.md)
- [B06 · Defensa, daño y balance](references/B06.md)
- [B07 · Física, ensamblajes e impulsos](references/B07.md)
- [B08 · Interacciones, objetos y destrucción](references/B08.md)
- [B09 · Red, predicción y compensación](references/B09.md)
- [B10 · Animación, señales y sensación de impacto](references/B10.md)
- [B11 · Escala, simulación y operación](references/B11.md)
- [B12 · Pruebas preparadas y criterios de aceptación](references/B12.md)
