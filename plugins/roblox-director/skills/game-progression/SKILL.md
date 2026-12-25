---
name: game-progression
description: "Roblox · Experiencia, desbloqueos y prestigio. Curva, hitos y regla de migración."
---
# Game Progression

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 04 · [Índice](../studio/references/indice.md)

**Entrega.** Curva, hitos y regla de migración. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Guardado → [data-persistence](../data-persistence/SKILL.md).
- Objetivo narrativo → [quest-design](../quest-design/SKILL.md).
- Curva de reto → [game-balance](../game-balance/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera curva, generación del perfil, ramas y premios permanentes.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, game-progression y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Traza lo que puede decidir al inicio, tras el primer logro, en otra sesión y al máximo. Separa XP, habilidad, poder, colección y estatus. Define requisitos, rutas sin compras, condiciones de fallo y conservación. Si se trata de una sola regla, limita el análisis a las dependencias afectadas.

Entrega recorrido jugable, tabla de umbrales con unidades, ejemplo de perfil breve y largo, alternativa, criterio de revisión y prueba de reconexión. Consulta [ficha de progresión](assets/ruta.md), [modelo puro de hitos](assets/Progress.luau) y [pruebas](scripts/test_progress.luau). Los ejemplos locales no escriben en Roblox.

Para investigar si vuelven, usa [Player Retention](../player-retention/SKILL.md). Para ritmo de compra cruza con [Economía](../economy/SKILL.md). Para una interacción verifica [Mecánicas](../game-mechanics/SKILL.md).

Consulta el [caso integrado y sus fuentes](../game-progression/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [G01 · Qué cambia al progresar](references/G01.md) — Progreso vertical, horizontal y expresivo, Dominio real y progreso del avatar, Escala de ronda, sesión y cuenta.
- [G02 · Primera vuelta y desbloqueo de verbos](references/G02.md) — Primer resultado con sentido, Ayuda gradual y retirada, Momento de desbloqueo.
- [G03 · XP, curvas y duración real](references/G03.md) — Coste marginal y acumulado, Curva geométrica y tasa de ingreso, Ventanas de sesión y percentiles.
- [G04 · Rutas, clases y árboles de habilidades](references/G04.md) — Dependencias AND, OR y alternativas, Elecciones con coste real, Reasignación y contenido retirado.
- [G05 · Misiones, narrativa y continuidad](references/G05.md) — Objetivo principal y opcionales, Contadores de estado y de evento, Ramificación, renuncia y cobro.
- [G06 · Práctica, dificultad y maestría](references/G06.md) — Escalera de dificultad, Práctica espaciada y variación, Ayudas y certificación.
- [G07 · Recompensas, colección y vínculo](references/G07.md) — Compañeros al máximo, Colección y último hueco, Insignias y reconocimiento.
- [G08 · Especialización por género](references/G08.md) — RPG, mazmorra y equipamiento, Idle, incremental y tycoon, Social, creación y competición.
- [G09 · Progresión compartida y recuperación de distancia](references/G09.md) — Nivel efectivo y mentoría, Crédito cooperativo, Incorporación tardía.
- [G10 · Prestigio, reinicio y juego avanzado](references/G10.md) — Contrato de rebirth, Aceleración con límites, Endgame y desafíos laterales.
- [G11 · Temporadas, expansión y continuidad de catálogo](references/G11.md) — Ritmo semanal y acumulación, Expansiones y poder heredado, Migración de umbrales.
- [G12 · Guardado, teletransporte y entrega de hitos](references/G12.md) — Persistencia y conflicto, Progreso entre lugares, Matriz de validación.
