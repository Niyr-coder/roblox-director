---
name: effects-audio
description: "Roblox · Feedback de impacto, VFX y respuesta sensorial. Señal por fase con intensidad, caducidad y cancelación."
---
# VFX, SFX, Game Feel & Advanced Juiciness

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 24 · [Índice](../studio/references/indice.md)

**Entrega.** Señal por fase con intensidad, caducidad y cancelación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Mezcla → [interactive-audio](../interactive-audio/SKILL.md).
- Sacudida de cámara → [player-controller](../player-controller/SKILL.md).
- Alternativa sensorial → [global-access](../global-access/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera evento, voces, anclaje, coste y alternativa accesible.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, effects-audio y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Coordina con [Movimiento](../advanced-animation/SKILL.md), [sonido](assets/README.md) y [Juiciness](../game-juiciness/SKILL.md). Aísla capas, comprueba el estado que las autoriza y conserva un aviso legible al reducirlas. Consulta [Blender](../blender-engineering/SKILL.md), [personajes](../character-design/SKILL.md), [dirección artística](../art-direction/SKILL.md), [escenario](../world-building/SKILL.md), [analítica](../game-analytics/SKILL.md) y [entregas](../release-engineering/SKILL.md). Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [F01 · Diseñar sensación de control](references/F01.md)
- [F02 · Dirección de VFX y composición](references/F02.md)
- [F03 · ParticleEmitter, ráfagas y flipbooks](references/F03.md)
- [F04 · Trails, beams y proyectiles](references/F04.md)
- [F05 · Recetas para golpes, magia y ambiente](references/F05.md)
- [F06 · Cámara, hit stop y feedback háptico](references/F06.md)
- [F07 · Diseño sonoro y síntesis](references/F07.md)
- [F08 · Audio espacial, conexiones y permisos](references/F08.md)
- [F09 · Mezcla, dinámica y voces simultáneas](references/F09.md)
- [F10 · Recompensas, mascotas y aperturas](references/F10.md)
- [F11 · Pools, presupuestos y degradación](references/F11.md)
- [F12 · Validación de satisfacción y operación](references/F12.md)
