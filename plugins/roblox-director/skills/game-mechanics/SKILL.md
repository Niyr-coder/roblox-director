---
name: game-mechanics
description: "Roblox · Reglas y verbos jugables. Condiciones, coste, transición, rechazo y cancelación."
---
# Game Mechanics · Roblox

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 02 · [Índice](../studio/references/indice.md)

**Entrega.** Condiciones, coste, transición, rechazo y cancelación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Gesto o mando → [player-controller](../player-controller/SKILL.md).
- Daño → [combat-engineering](../combat-engineering/SKILL.md).
- Implementación → [advanced-luau](../advanced-luau/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera reglas, unidades, versiones y dueño de cada estado.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, game-mechanics y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

Convierte el objetivo en una interacción ejecutable y verificable. Diferencia regla, conducta emergente y experiencia buscada. Si no se entiende el síntoma, usa [Game Psychology](../game-psychology/SKILL.md) para separar confusión, control, motivación y fricción social. Para diseño global consulta [Game Designer](../design/SKILL.md). Si ya conoces la regla, trabaja directamente.

## Procedimiento
Especifica actor, estado, condición, coste, reloj, transición, resultado, reversión y respuesta. Para una función multijugador declara dueño del dato y qué muestra el cliente mientras espera. Compara al menos un caso permitido, uno rechazado y una interrupción relevante. Si un parámetro es provisional, identifica qué observación justificaría modificarlo.

Usa el [contrato](assets/regla.md) para trabajo de producción. Para ventanas de salto, reservas de construcción o garantías de coleccionables gratuitos consulta [el laboratorio](references/laboratorio.md), [los modelos Luau](assets/Rules.luau) y [las pruebas](scripts/test_rules.luau). No conectes un prototipo de memoria a datos reales sin diseñar autoridad, ciclo de vida y persistencia. Para implementación de movimiento consulta [gameplay](../gameplay/SKILL.md). En Studio aplica el [protocolo MCP](../studio/SKILL.md).

Entrega una regla legible, un ejemplo recorrido de inicio a cierre, una interacción con otros sistemas y cómo detectar una estrategia dominante o un fallo. Si se encargó código, implementa y prueba dentro del alcance. Distingue pruebas lógicas de sesiones reales.

## Guías de decisión
Lee solo los capítulos relevantes. Los comparables proceden de descripciones públicas. Las intervenciones son ejemplos originales, no afirmaciones sobre las reglas internas o el rendimiento de esos juegos. Si se necesitan datos actuales, verifica las fuentes antes de responder. Evita llamadas circulares entre especialidades.

- [M01 · Verbos, reglas y estados](references/M01.md) — Contrato de una acción, Máquina de estados y cancelación, Bucles y dinámica emergente.
- [M02 · Entrada, movimiento y control](references/M02.md) — Contextos y prioridad de entrada, Coyote time y memoria del salto, Aceleración, frenado y cámara.
- [M03 · Espacio, navegación y puzles](references/M03.md) — Saltos, distancias y márgenes, Grafo de llaves, bloqueos y atajos, Hitos y orientación reversible.
- [M04 · Combate, habilidades y respuesta](references/M04.md) — Ventanas y contraataque, Detección y confirmación de impacto, Equilibrio por situación y tiempo útil.
- [M05 · NPC, jefes y ritmo de amenazas](references/M05.md) — Percepción, memoria y persecución, Jefe por fases y espacios seguros, Presupuesto de presión y descanso.
- [M06 · Recursos, producción y progresión](references/M06.md) — Fuentes, conversiones y sumideros, Coste marginal y cuello de botella, Incremental, progreso ausente y reinicio.
- [M07 · Azar, botín y control de variación](references/M07.md) — Independencia y rachas, Bolsas, duplicados y garantías, Elección antes y después de revelar.
- [M08 · Generación procedural y variedad](references/M08.md) — Gramática de encuentros, Validación y mapa de respaldo, Distribución de novedades.
- [M09 · Construcción, inventario y colecciones](references/M09.md) — Construcción y previsualización, Recetas y transformación, Colección, favoritos e intercambio.
- [M10 · Cooperación, competencia y autoridad social](references/M10.md) — Crédito compartido y reservas, Información privada y deducción, Emparejamiento y remontada.
- [M11 · Misiones, eventos y continuidad](references/M11.md) — Misiones por eventos válidos, Entrada tardía y metas de temporada, Cierre y reclamación única.
- [M12 · Composición de sistemas, telemetría y pruebas](references/M12.md) — Emergencia y estrategias dominantes, Telemetría de intención y resolución, Matriz de regresión y red.


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).
