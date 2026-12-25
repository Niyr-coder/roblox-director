---
name: quest-design
description: "Roblox · Misiones, diálogos, objetivos y consecuencias. Grafo narrativo versionado, crédito y migración."
---
# 33 · Narrative Design, Quest Systems & Dialogue Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 33 · [Índice](../studio/references/indice.md)

**Entrega.** Grafo narrativo versionado, crédito y migración. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Traducción → [global-access](../global-access/SKILL.md).
- Guardado → [data-persistence](../data-persistence/SKILL.md).
- Premio → [reward-systems](../reward-systems/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera ID de misión, versión, rama, fase, mundo y crédito.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, quest-design y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Completa [Misión](assets/Mision.md) con las ocho capacidades. Define primero qué cambia para quién. Deriva las transiciones desde hechos del servidor. Consulta [Deriva](assets/Deriva/README.md) y [Generación](../procedural-worlds/SKILL.md) si cambia la ruta.


## Capítulos

- [Q01 · Promesa, género y verbo narrativo](references/Q01.md)
- [Q02 · Lore, facciones y narrativa ambiental](references/Q02.md)
- [Q03 · Voces, personajes y memoria del NPC](references/Q03.md)
- [Q04 · Diálogos y grafos de decisiones](references/Q04.md)
- [Q05 · Consecuencias, ramas y reconvergencia](references/Q05.md)
- [Q06 · Objetivos, prerrequisitos y estados](references/Q06.md)
- [Q07 · Misiones secundarias, dinámicas y repetibles](references/Q07.md)
- [Q08 · Cooperación y atribución de crédito](references/Q08.md)
- [Q09 · Campañas, capítulos y continuidad](references/Q09.md)
- [Q10 · Persistencia, premios y migraciones](references/Q10.md)
- [Q11 · Autoría por datos, localización y accesibilidad](references/Q11.md)
- [Q12 · Integración, telemetría y soporte](references/Q12.md)
