---
name: roblox-ftue
description: "Roblox · Tutorial, primera acción y salto de guía. Ruta de inicio, omisión, fallo y reanudación."
---
# Onboarding & First Time User Experience

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 05 · [Índice](../studio/references/indice.md)

**Entrega.** Ruta de inicio, omisión, fallo y reanudación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Ayuda en pantalla → [interface-systems](../interface-systems/SKILL.md).
- Primer gesto → [player-controller](../player-controller/SKILL.md).
- Embudo → [game-analytics](../game-analytics/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera objetivo estable, versión, ayuda recibida y cobertura de eventos.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, roblox-ftue y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Traza desde la promesa hasta una decisión sin guía. Distingue servidor, perfil, disponibilidad local, oportunidad, intento, resolución, comprensión y segunda elección. Si una marca no se observa, declárala desconocida. No atribuyas intención a una pulsación ni un salto a una habilidad. Prioriza entrada segura, control y recuperación. Mantén salida y ayudas accesibles.

Entrega guion con señales observables, ruta alternativa, criterio de retirada de ayuda, tarea de transferencia, contrato de eventos y prueba por dispositivo. Las duraciones son hipótesis de diseño. Para una incidencia acota el trabajo al paso afectado. Usa [ficha FTUE](assets/entrada.md), [máquina Luau de ejemplo](assets/Guide.luau) y [pruebas](scripts/test_guide.luau). El modelo local no escribe perfiles ni publica eventos.

Cruza con [Game Loops](../game-loops/SKILL.md) si la primera acción carece de continuación, con [UI](../ui/SKILL.md) si el problema es el control, con [Rendimiento](../performance/SKILL.md) si falta disponibilidad y con [Retención](../player-retention/SKILL.md) si el problema ocurre al regresar.

Consulta el [caso integrado y sus fuentes](../game-loops/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [F01 · De la portada al primer resultado](references/F01.md) — Audiencia y expectativa, Mapa temporal de la primera sesión, Complejidad y dosis de tutorial.
- [F02 · Carga, control y primera imagen utilizable](references/F02.md) — Conjunto mínimo de arranque, Streaming y disponibilidad espacial, Estado parcial y recuperación.
- [F03 · Spawn, cámara y lectura del espacio](references/F03.md) — Posición inicial y protección, Encuadre, avatar y oclusión, Diseño ambiental frente a flechas.
- [F04 · Primer control por dispositivo](references/F04.md) — Acciones, contextos y prioridad, Táctil y mando, Interacciones de proximidad.
- [F05 · Interfaz, accesibilidad y localización](references/F05.md) — Jerarquía y zonas seguras, Texto, movimiento y canales redundantes, Traducción y vocabulario contextual.
- [F06 · Enseñar por acción y retirar ayudas](references/F06.md) — Demostración y práctica segura, Ayuda contextual y carga cognitiva, Transferencia cercana y lejana.
- [F07 · Primer fracaso y asistencia adaptativa](references/F07.md) — Clasificar fallos, Escalera de pistas, Reintento con información.
- [F08 · Primer éxito, premio y autonomía](references/F08.md) — Propiedad del resultado, Primera recompensa aplicable, Paso a juego libre.
- [F09 · Saltar, repetir y recuperar el tutorial](references/F09.md) — Persona nueva, veterana o recurrente, Máquina de estados y repetición, Migración y recuperación.
- [F10 · Entrada social, partida en curso y traslado](references/F10.md) — Integración con amistades, Unión tardía y espera, Teletransporte y continuidad.
- [F11 · Embudo lineal, Journeys y eventos](references/F11.md) — Embudo obligatorio, Ramas y reunión en Journeys, Diccionario de eventos y coberturas.
- [F12 · Validación de la primera experiencia](references/F12.md) — Prueba en frío y observación, Matriz técnica y sesiones reales, Experimento y aprobación de salida.
