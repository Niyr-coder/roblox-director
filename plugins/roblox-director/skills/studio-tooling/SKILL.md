---
name: studio-tooling
description: "Roblox · Studio MCP, Rojo, herramientas y compatibilidad entre clientes. Ficha de capacidades, raíz, lugar, modo y recuperación."
---
# 40 · Roblox Studio MCP, Tooling, Automation & Cross-Platform Integration

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 40 · [Índice](../studio/references/indice.md)

**Entrega.** Ficha de capacidades, raíz, lugar, modo y recuperación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Cambio de alcance → [production-direction](../production-direction/SKILL.md).
- Publicación → [release-engineering](../release-engineering/SKILL.md).
- Permisos del proyecto → [security-admin](../security-admin/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera raíz, cliente, versión, fuente de verdad y límites sin credenciales.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, studio-tooling y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Completa [Herramientas](assets/Herramientas.md). Consulta T01–T05 para configuración, T06–T11 para integración y T12–T14 para evidencias y mantenimiento. [Guía y ejemplo](../production-direction/assets/Astrolabio/README.md), [política propuesta](../production-direction/assets/Astrolabio/studio_policy.py) y [dirección](../production-direction/SKILL.md). Para planificación usa documentación. No conectes servicios ni instales configuración al leer estas instrucciones.


## Capítulos

- [T01 · Arquitectura de herramientas y fuentes de verdad](references/T01.md)
- [T02 · Servidor oficial de Studio y conexión local](references/T02.md)
- [T03 · Compatibilidad de Codex, Claude Code y Antigravity](references/T03.md)
- [T04 · Contrato MCP, versiones y capacidades](references/T04.md)
- [T05 · Identidad de instancia, lugar y contexto](references/T05.md)
- [T06 · Inspección y contexto mínimo](references/T06.md)
- [T07 · Edición controlada y prevención de conflictos](references/T07.md)
- [T08 · Rojo, estructura y sincronización](references/T08.md)
- [T09 · Blender, importación y catálogo de assets](references/T09.md)
- [T10 · Generación, inserción y trabajos asíncronos](references/T10.md)
- [T11 · Permisos, automatización y separación de efectos](references/T11.md)
- [T12 · Pruebas preparadas y evidencia futura](references/T12.md)
- [T13 · Guardado, colaboración y recuperación](references/T13.md)
- [T14 · Portabilidad y mantenimiento del plugin](references/T14.md)
