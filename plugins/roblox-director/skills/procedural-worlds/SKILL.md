---
name: procedural-worlds
description: "Roblox · Generación de mapas, semillas y regiones. Versión de generador, conectividad y cambios persistentes."
---
# 34 · Procedural Generation & Dynamic World Systems

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 34 · [Índice](../studio/references/indice.md)

**Entrega.** Versión de generador, conectividad y cambios persistentes. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Escala → [world-building](../world-building/SKILL.md).
- Parcela → [persistent-building](../persistent-building/SKILL.md).
- Compatibilidad de semilla → [data-persistence](../data-persistence/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera semilla, algoritmo, catálogo, parámetros y modificaciones.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, procedural-worlds y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Completa [Mundo](assets/Mundo.md) con las ocho capacidades. Fija invariantes antes de decorar. Separa plano, instancias y estado de jugador. Consulta [Misiones](../quest-design/SKILL.md), [World](../quest-design/assets/Deriva/World.luau) y [escenarios](../quest-design/assets/Deriva/Escenarios.md).


## Capítulos

- [W01 · Contrato de generación, semillas y reproducción](references/W01.md)
- [W02 · Topología, laberintos y mazmorras](references/W02.md)
- [W03 · Gramáticas, módulos y restricciones](references/W03.md)
- [W04 · Terreno, costas y biomas](references/W04.md)
- [W05 · Recursos, distribución y economía](references/W05.md)
- [W06 · Asentamientos, ciudades y edificios](references/W06.md)
- [W07 · Conectividad, llaves y accesibilidad](references/W07.md)
- [W08 · Encuentros y colocación de enemigos](references/W08.md)
- [W09 · Eventos dinámicos y ciclos de clima](references/W09.md)
- [W10 · Regiones, streaming y rendimiento](references/W10.md)
- [W11 · Persistencia de mundos y versiones](references/W11.md)
- [W12 · Evaluación de variedad y recuperación](references/W12.md)
