---
name: game-psychology
description: "Roblox · Motivación, carga mental y comprensión. Hipótesis de conducta, explicación alternativa y salida voluntaria."
---
# Game Psychology · Roblox

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 01 · [Índice](../studio/references/indice.md)

**Entrega.** Hipótesis de conducta, explicación alternativa y salida voluntaria. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Abandono al empezar → [roblox-ftue](../roblox-ftue/SKILL.md).
- Medir comprensión → [game-analytics](../game-analytics/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera hipótesis, segmento, ayudas y definición de éxito.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, game-psychology y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

Usa esta Skill para comprender una conducta en contexto. Formula hipótesis sobre la experiencia y evita etiquetar a una persona a partir de clics, horas conectada o compras. No diseñes presiones de gasto ni castigos por ausencia. Para personas jóvenes prioriza comprensión, privacidad, elección y salida segura.

## Diagnóstico
Localiza la primera transición que falla. ¿Tuvo acceso? ¿Percibió la señal? ¿Entendió el objetivo? ¿Pudo ejecutar el control? ¿El servidor aceptó? ¿Vio la consecuencia? ¿Quiso repetir voluntariamente? No atribuyas desmotivación a una acción que no podía ejecutarse. Revisa el método [de observación y comparación](references/laboratorio.md). Si el problema es una regla, concreta la transición con [Game Mechanics](../game-mechanics/SKILL.md).

Para dos recorridos anidados de cinco etapas usa [cohort.py](scripts/cohort.py) cuando existan cantidades comparables. No presupongas que un embudo arbitrario es anidado. Explica selección, denominadores, abandono y límites. Para investigación compara [casos documentados por Roblox](references/casos.md) y fichas de capítulo. Para una prueba usa la [plantilla](assets/ensayo.md).

Entrega una hipótesis principal y una alternativa rival si hay incertidumbre, la observación que las distingue y una acción acotada. Si se pide ejecutar, comprueba todo lo disponible. No inventes testimonios, tamaños de muestra universales ni resultados.

## Guías de decisión
Lee solo los capítulos relevantes. Los comparables proceden de descripciones públicas. Las intervenciones son ejemplos originales, no afirmaciones sobre las reglas internas o el rendimiento de esos juegos. Si se necesitan datos actuales, verifica las fuentes antes de responder. Evita llamadas circulares entre especialidades.

- [P01 · Motivación y libertad de elección](references/P01.md) — Autonomía y opciones reales, Competencia percibida, Pertenencia sin obligación.
- [P02 · Curiosidad, sorpresa e incertidumbre](references/P02.md) — Laguna de información, Incertidumbre productiva y confusión, Sorpresa con reglas estables.
- [P03 · Atención, carga mental y comprensión](references/P03.md) — Atención selectiva, Memoria de trabajo y apoyos externos, Elección y estructura del catálogo.
- [P04 · Aprendizaje y transferencia](references/P04.md) — Descubrir, practicar y retirar ayuda, Retroalimentación que enseña, Transferencia y recuerdo diferido.
- [P05 · Dificultad, flujo y frustración](references/P05.md) — Descomposición del reto, Ansiedad, aburrimiento y desafío optativo, Atribución y recuperación del fracaso.
- [P06 · Control, cuerpo y respuesta percibida](references/P06.md) — Intención y efecto inmediato, Sensación de peso y agencia, Interrupciones y accesibilidad motora.
- [P07 · Recompensa, progreso y valor](references/P07.md) — Interés por la actividad e incentivo, Progreso visible y progreso funcional, Recompensa social y contribución.
- [P08 · Identidad, apego y expresión](references/P08.md) — Identidad elegida, Apego a un compañero, Expresión y comparación.
- [P09 · Cooperación, confianza y competencia](references/P09.md) — Interdependencia positiva, Confianza y recuperación, Competición y justicia percibida.
- [P10 · Tensión, emoción y ritmo](references/P10.md) — Suspense y anticipación, Alivio y ventana de planificación, Humor y consecuencias seguras.
- [P11 · Retorno voluntario, hábitos y protección](references/P11.md) — Intención de regresar, Límites y salida digna, Compra transparente y azar.
- [P12 · Medición, entrevistas y causalidad](references/P12.md) — Entrevista de recuerdo, Embudo de conducta, Experimentos y decisiones.
