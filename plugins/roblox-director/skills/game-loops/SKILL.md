---
name: game-loops
description: "Roblox · Ciclo de juego, ritmo y repetición. Secuencia de decisión, consecuencia y próxima vuelta."
---
# Game Loops & Engagement Design

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 05 · [Índice](../studio/references/indice.md)

**Entrega.** Secuencia de decisión, consecuencia y próxima vuelta. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Primera vuelta → [roblox-ftue](../roblox-ftue/SKILL.md).
- Cadencia → [reward-systems](../reward-systems/SKILL.md).
- Presión o fatiga → [game-psychology](../game-psychology/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera verbo, condiciones, tiempos por fase y motivo de repetición.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, game-loops y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Expresa en una línea la cadena intención → decisión → acción → respuesta → cambio → nueva elección o salida. Identifica qué vuelve diferente la siguiente oportunidad. Si falta una elección, decide si el género necesita dominio, expresión, exploración o cooperación. Evita retener mediante pérdida, presión o imposibilidad de cerrar.

Para una solicitud amplia, entrega diagrama breve de acción, ronda, sesión y cuenta, un recorrido exitoso y uno interrumpido, dos alternativas y el experimento mínimo que las distinga. Para una corrección local mantén el alcance. Usa la [ficha del ciclo](assets/ciclo.md) y el [analizador local](scripts/loops.py). Separa personas, intentos y tiempo sin control. No confundas horas conectadas con disfrute.

Para enseñar el verbo aplica [FTUE](../roblox-ftue/SKILL.md), para reglas de estado [Mecánicas](../game-mechanics/SKILL.md), para avance persistente [Progresión](../game-progression/SKILL.md) y para regresos entre días [Retención](../player-retention/SKILL.md).

Consulta el [caso integrado y sus fuentes](../game-loops/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [L01 · La promesa y el núcleo jugable](references/L01.md) — De fantasía a verbo, Regla, comportamiento y emoción, Prueba del núcleo sin metajuego.
- [L02 · Microbucle y sensación de control](references/L02.md) — Pulsación y respuesta local, Anticipación, contacto y recuperación, Tolerancia y cancelación.
- [L03 · Retroalimentación visual, sonora y táctil](references/L03.md) — Jerarquía y simultaneidad, Sonido, háptica y material, Intensidad y rendimiento perceptivo.
- [L04 · Decisiones, riesgo y estrategias](references/L04.md) — Dominancia y coste de oportunidad, Riesgo legible y compromiso, Decisión reversible e irreversible.
- [L05 · Bucles anidados y metajuego](references/L05.md) — Acción, encuentro y sesión, Metabucle y reinversión, Bucles auxiliares y canibalización.
- [L06 · Ritmo, tensión y pausas](references/L06.md) — Presupuesto temporal, Tensión, alivio y clímax, Interrupción y salida limpia.
- [L07 · Curiosidad, exploración y sorpresa](references/L07.md) — Promesa y descubrimiento, Pistas espaciales y orientación, Sorpresa, humor y causalidad.
- [L08 · Dificultad, fracaso y recuperación](references/L08.md) — Diagnóstico por oportunidad, Precio temporal del reintento, Ayuda que preserva agencia.
- [L09 · Recompensa y segunda vuelta voluntaria](references/L09.md) — Utilidad y celebración, Anticipación y variedad de resultados, Elección observable de continuar.
- [L10 · Rejugabilidad y variación sistémica](references/L10.md) — Generación y garantías, Mutadores y estrategias, Creación y expresión como bucle.
- [L11 · Cooperación, competición y densidad](references/L11.md) — Cooperación y crédito, Competición y recuperación, Expresión social sin dependencia.
- [L12 · Prototipado y diagnóstico de engagement](references/L12.md) — Prototipo gris y capas, Métricas y diagnóstico, Ensayo, reversión y aprendizaje.
