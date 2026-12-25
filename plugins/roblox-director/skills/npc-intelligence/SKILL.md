---
name: npc-intelligence
description: "Roblox · IA, enemigos, mascotas autónomas y navegación. Modelo de percepción, elección y recuperación."
---
# Advanced AI, NPCs, Enemies & Companion Intelligence

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 29 · [Índice](../studio/references/indice.md)

**Entrega.** Modelo de percepción, elección y recuperación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Ataque → [combat-engineering](../combat-engineering/SKILL.md).
- Ruta → [world-building](../world-building/SKILL.md).
- Simulación masiva → [performance-engineering](../performance-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera rol, percepción, reloj, fase, objetivo, presupuesto y reservas.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, npc-intelligence y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Define el rol y sus sentidos antes de elegir un algoritmo. Diseña una alternativa sencilla y explica su límite. Consulta [fuentes de Vigía](assets/Vigia/README.md) y [Combate](../combat-engineering/SKILL.md). Según el encargo enlaza [redes](../network-replication/SKILL.md), [seguridad](../security-admin/SKILL.md), [rendimiento](../performance-engineering/SKILL.md), [personajes](../character-design/SKILL.md), [mundo](../world-building/SKILL.md), [movimiento](../advanced-animation/SKILL.md), [efectos](../effects-audio/SKILL.md), [sprites](../sprite-engineering/SKILL.md), [cine](../cinematic-production/SKILL.md), [interfaz](../interface-systems/SKILL.md), [arte](../art-direction/SKILL.md), [Blender](../blender-engineering/SKILL.md), [marca](../visual-marketing/SKILL.md), [analítica](../game-analytics/SKILL.md) y [entregas](../release-engineering/SKILL.md).

- [N01 · Contrato de conducta y fantasía](references/N01.md)
- [N02 · Arquitectura de agentes y memoria](references/N02.md)
- [N03 · Percepción, ruido y sospecha](references/N03.md)
- [N04 · Máquinas de estados y árboles de comportamiento](references/N04.md)
- [N05 · Utility AI, planificación y decisiones explicables](references/N05.md)
- [N06 · Navegación global y rutas en Roblox](references/N06.md)
- [N07 · Movimiento local, multitudes y recuperación](references/N07.md)
- [N08 · Enemigos, coberturas y coordinación](references/N08.md)
- [N09 · Jefes, fases y director de encuentros](references/N09.md)
- [N10 · Compañeros, mascotas y autonomía](references/N10.md)
- [N11 · NPC sociales, rutinas y mundo persistente](references/N11.md)
- [N12 · Escala, depuración y evolución de IA](references/N12.md)
