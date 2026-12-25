---
name: social-multiplayer
description: "Roblox · Grupos, cooperación y juego social. Reglas de pertenencia, invitación y salida."
---
# Social Game Design & Multiplayer Systems

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 07 · [Índice](../studio/references/indice.md)

**Entrega.** Reglas de pertenencia, invitación y salida. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Admisión y traslado → [session-routing](../session-routing/SKILL.md).
- Chat o abuso → [player-safety](../player-safety/SKILL.md).
- Intercambio → [trade-integrity](../trade-integrity/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera revisión de la sala, estado y permisos.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, social-multiplayer y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Identifica la relación deseada y el coste de llegar a ella. Recorre solo, con amigos y con desconocidos. Distingue Party de plataforma, grupo interno y plaza confirmada. Documenta qué decide cada servidor y qué ocurre al perder un cliente. Aplica [estados y navegación](../ui/references/estados.md) a toda pantalla implicada. Entrega una [ficha de sesión](assets/sala.md), una traza adversa y una condición de reversión. Usa el [modelo local](assets/Session.luau) y [pruebas](scripts/test_session.luau). Coordina eventos con [LiveOps](../liveops-content/SKILL.md).

Consulta el [caso integrado y sus fuentes](../social-multiplayer/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [S01 · Propósito social y pertenencia](references/S01.md) — Motivaciones diferentes, Del encuentro al vínculo, Pertenencia sin deuda.
- [S02 · Densidad, servidores vacíos y encuentros](references/S02.md) — Arranque en frío, Espacio y densidad útil, Tamaño del grupo y saturación.
- [S03 · Amistades, Party e invitaciones](references/S03.md) — Entrada con propósito, Presencia local y distribuida, Enlace y entrada tardía.
- [S04 · Lobby, cola y formación de partidas](references/S04.md) — Última plaza y reserva, Cola distribuida y reaparición de tareas, Emparejamiento y población baja.
- [S05 · Traslados, reconexión y recuperación](references/S05.md) — Origen y destino, Fallo parcial y recuperación, Reincorporación y estado streaming.
- [S06 · Cooperación, roles y reparto](references/S06.md) — Roles complementarios, Crédito sin último golpe, Botín y conservación.
- [S07 · Competición, ligas y reputación](references/S07.md) — Equipos y asimetría, Ligas y clasificaciones, Reputación y gratitud.
- [S08 · Clanes, gremios y proyectos persistentes](references/S08.md) — Permisos y sucesión, Contribución y límites, Edificios y propiedad compartida.
- [S09 · Trading, regalos y protección](references/S09.md) — Oferta y consentimiento, Liquidación y reparación, Regalos y seguimiento.
- [S10 · Roleplay, expresión y convivencia segura](references/S10.md) — Chat, voz y señales, Texto editable y obras, Herramientas de protección.
- [S11 · Conexión cliente-servidor y estados replicados](references/S11.md) — Solicitud y confirmación, Instantánea, diferencias y resincronización, Coordinación entre servidores.
- [S12 · QA multijugador y salud social](references/S12.md) — Matriz de actores, Embudo de conexión útil, Efectos de red y causalidad.
