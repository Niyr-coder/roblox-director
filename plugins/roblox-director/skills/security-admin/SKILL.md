---
name: security-admin
description: "Roblox · Autoridad del servidor, roles y auditoría. Matriz de capacidades por actor, recurso, alcance y caducidad."
---
# Security, Permissions & Administration

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 13 · [Índice](../studio/references/indice.md)

**Entrega.** Matriz de capacidades por actor, recurso, alcance y caducidad. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Política de sanción → [player-safety](../player-safety/SKILL.md).
- Restitución → [trade-integrity](../trade-integrity/SKILL.md).
- Panel operativo → [admin](../admin/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera política, roles, alcance, decisiones y revocaciones.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, security-admin y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Documenta autoridad, actor, capacidad, recurso y alcance. Comprueba denegación, revocación, repetición, trazabilidad y reversión sobre el proyecto autorizado. No apliques sanciones ni permisos reales por preparar un ejemplo. Consulta el [laboratorio](../security-admin/assets/PrismaOps/README.md) y la [matriz](../security-admin/assets/PrismaOps/aceptacion.csv). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [S01 · Modelo de confianza y alcance](references/S01.md) — Activos y consecuencias, Límites de confianza, Riesgo y aceptación.
- [S02 · Identidad, grupos y revocación](references/S02.md) — Identidad estable, Política de grupos, Caducidad.
- [S03 · Matriz de permisos y separación de funciones](references/S03.md) — Capacidades explícitas, Separación de funciones, Acceso excepcional.
- [S04 · Contratos de entrada y autoridad de juego](references/S04.md) — Forma y dominio, Contexto de mundo, Respuesta segura.
- [S05 · Frecuencia, concurrencia y reintentos](references/S05.md) — Presupuestos por coste, Revisión y repetición, Operaciones que esperan.
- [S06 · Administración de partidas y paneles](references/S06.md) — Alcance visible, Composición de restricciones, Estados y sincronización.
- [S07 · Moderación, evidencias y apelación](references/S07.md) — Señales y confianza, Escalado y alcance, Revisión y reparación.
- [S08 · Comunicación segura y contenido de jugadores](references/S08.md) — Chat y elegibilidad, Texto editable, Mensajes de administración.
- [S09 · Propiedad, economía y soporte](references/S09.md) — Inventario, Comercio y pagos, Restauración.
- [S10 · Acceso del estudio, dependencias y secretos](references/S10.md) — Colaboración y agentes, Terceros y dependencias, Secretos y servicios.
- [S11 · Auditoría y respuesta a incidentes](references/S11.md) — Registro mínimo, Contención, Recuperación.
- [S12 · Verificación defensiva y escala](references/S12.md) — Matriz de autorización, Presión y disponibilidad, Criterio de aprobación.
