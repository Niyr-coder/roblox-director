---
name: network-replication
description: "Roblox · Remotos, latencia, predicción y replicación. Protocolo de intención, revisión, reconciliación y descarte."
---
# Networking & Replication Systems

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 10 · [Índice](../studio/references/indice.md)

**Entrega.** Protocolo de intención, revisión, reconciliación y descarte. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Validación de actor → [security-admin](../security-admin/SKILL.md).
- Cambio de servidor → [session-routing](../session-routing/SKILL.md).
- Propiedad física → [vehicle-physics](../vehicle-physics/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera contrato por dirección, revisión, audiencia y perfil de red.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, network-replication y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Documenta emisor, audiencia, unidades, autoridad, frecuencia, límite, semántica al repetir y recuperación por mensaje. Calcula coste por sala, modela pérdida y latencia y comprueba dos vistas. Distingue servidor de juego, comunicación entre servidores y MCP de edición. Consulta el [laboratorio](../advanced-luau/assets/PrismaRed/README.md) y la [matriz](../advanced-luau/assets/PrismaRed/aceptacion.csv). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [N01 · Autoridad y modelo de replicación](references/N01.md) — Propiedad del estado, Estado frente a evento, Audiencia y privacidad.
- [N02 · Transportes y semántica](references/N02.md) — RemoteEvent, UnreliableRemoteEvent, RemoteFunction.
- [N03 · Esquemas y serialización](references/N03.md) — Forma y límites, Codificación binaria, Evolución.
- [N04 · Validación y coste por jugador](references/N04.md) — Validación contextual, Cubo de fichas, Contrapresión.
- [N05 · Secuencias, confirmaciones y reconciliación](references/N05.md) — Tres coordenadas, Idempotencia acotada, Consulta y resolución.
- [N06 · Instantáneas y diferencias](references/N06.md) — Entrada tardía, Fusión por dominio, Deltas y huecos.
- [N07 · Relojes y justicia temporal](references/N07.md) — Ventana geométrica, Tolerancia acotada, Diseño de comparación.
- [N08 · Interpolación, predicción y corrección](references/N08.md) — Interpolar, Predicción local, Autoridad de simulación del motor.
- [N09 · Física, propiedad y personajes](references/N09.md) — Network ownership, Interacción física, Animación replicada.
- [N10 · Streaming y relevancia espacial](references/N10.md) — Streaming de instancias, Interés por zona, Cambio de ubicación.
- [N11 · Presupuesto de tráfico y servidores](references/N11.md) — Coste de difusión, Entre servidores, Traslado y reingreso.
- [N12 · Observabilidad y preparación operativa](references/N12.md) — Señales y denominadores, Laboratorio de fallos, Reversión.
