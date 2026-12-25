---
name: session-routing
description: "Roblox · Matchmaking, colas, teleport y admisión multiservidor. Ticket, generación, recuperación parcial y relevo."
---
# 41 · Advanced Matchmaking, Game Sessions & Multi-Server Architecture

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 41 · [Índice](../studio/references/indice.md)

**Entrega.** Ticket, generación, recuperación parcial y relevo. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Promesa al grupo → [social-multiplayer](../social-multiplayer/SKILL.md).
- Perfil → [data-persistence](../data-persistence/SKILL.md).
- Corte temporal → [factory-simulation](../factory-simulation/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera grupo, destino, revisión de sesión, propietario, generación y operación incierta.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, session-routing y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Empieza con la [ficha de sesión](assets/Sesion.md). M01–M05 cubren selección y composición. M06–M10 detallan reserva, traslado y llegada. M11–M14 resuelven propiedad, errores y operación. Consulta [Dársena](assets/Darsena/README.md), [escenarios](assets/Darsena/Escenarios.md) y [Simulación](../factory-simulation/SKILL.md). Prevalece la referencia vigente del motor sobre ejemplos antiguos. No conectes servicios al consultar los módulos.


## Capítulos

- [M01 · Topología de experiencia y propiedad de sesión](references/M01.md)
- [M02 · Matchmaking nativo y configuración de señales](references/M02.md)
- [M03 · Grupos, invitaciones y preparación](references/M03.md)
- [M04 · Calidad competitiva y reparto de equipos](references/M04.md)
- [M05 · Diseño de colas y capacidad bajo demanda](references/M05.md)
- [M06 · MemoryStore, coordinación y exclusión](references/M06.md)
- [M07 · Identidad del ticket y carrera con cancelación](references/M07.md)
- [M08 · Traslado público, reservado y VIP](references/M08.md)
- [M09 · Admisión segura en destino](references/M09.md)
- [M10 · Llegadas parciales, reconexión y relleno](references/M10.md)
- [M11 · Relevo de perfiles y progreso de fábrica](references/M11.md)
- [M12 · Mensajería, fallos y cierre distribuido](references/M12.md)
- [M13 · Observabilidad, experimentos y actualización](references/M13.md)
- [M14 · Matriz de entornos y caso Dársena](references/M14.md)
