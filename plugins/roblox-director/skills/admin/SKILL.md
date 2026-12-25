---
name: admin
description: "Roblox · Panel de administración y operación de soporte. Acciones visibles, confirmación y registro."
---
# Administración y soporte

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Operación · 13, 43 · [Índice](../studio/references/indice.md)

**Entrega.** Acciones visibles, confirmación y registro. Panel y soporte invocan comandos con autorización y auditoría del dominio.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Permiso efectivo → [security-admin](../security-admin/SKILL.md).
- Sanción → [player-safety](../player-safety/SKILL.md).
- Restitución → [trade-integrity](../trade-integrity/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, admin y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Permisos propuestos
| Rol | Lectura | Operación | Límites |
|---|---|---|---|
| Jugador | Estado público | Jugar | Sin acceso al panel |
| Soporte | Diagnóstico mínimo | Abrir incidencia | Sin cambios de saldo |
| Moderación | Incidencias asignadas | Expulsión motivada si se habilita | Sin actuar sobre iguales o superiores |
| Operaciones | Estado de partida | Pausar nuevas rondas en este servidor | Sin afectar partidas activas |
| Propietario | Auditoría | Configurar política en servidor | Sin consola de ejecución arbitraria |

Define permisos individuales por acción. Evita heredar todos por número de rango. Resuelve identidad por UserId en servidor. Si usas grupos, documenta correspondencia, caducidad y revocación y deniega si falla la consulta. Panel y TextChatCommand deben invocar al mismo servicio. Nunca aceptes el rol enviado por cliente.
## Flujo de moderación para una ampliación
Selecciona por UserId mostrando también nombre. Revalida al confirmar. Muestra alcance, efecto, duración, motivo de catálogo y reversión. Distingue expulsión de sesión, suspensión y bloqueo en toda la experiencia. Antes de habilitar sanciones revisa Players:BanAsync y UnbanAsync, sus opciones de alcance y cuentas relacionadas. Registra actor, destino, acción, motivo, instante, JobId, resultado e identificador. Separa explicación pública de notas internas. Para acciones persistentes define revisión, apelación y recuperación ante fallo. No expongas historiales al resto.
## Ejemplo incluido
Lee [montaje y pruebas](example/README.md). Implementa únicamente pausar y reanudar la admisión a rondas. El permiso se verifica en cada solicitud. La acción establece un valor explícito para que dos clics iguales no inviertan el resultado. El registro es temporal en Output. No uses este ejemplo como registro persistente. No añade sanciones ni modifica perfiles.
## Aceptación
Comprueba operador, jugador normal, revocación, repetición, salida y reinicio. Si el juego tiene varios servidores, demuestra que solo cambia el actual. Para operaciones destructivas exige confirmación específica, previsualización del alcance y plan de recuperación antes de habilitarlas.

## Referencias de Roblox
- [reference/engine/classes/Players](https://create.roblox.com/docs/reference/engine/classes/Players)
- [reference/engine/classes/TextChatCommand](https://create.roblox.com/docs/reference/engine/classes/TextChatCommand)
- [scripting/security/client-server-boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary)
- [studio/testing-modes](https://create.roblox.com/docs/studio/testing-modes)
