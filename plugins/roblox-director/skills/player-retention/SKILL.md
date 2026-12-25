---
name: player-retention
description: "Roblox · Regreso, cohortes y abandono. Ventana elegible, hipótesis y motivo sano para volver."
---
# Player Retention

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 04 · [Índice](../studio/references/indice.md)

**Entrega.** Ventana elegible, hipótesis y motivo sano para volver. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Denominador → [game-analytics](../game-analytics/SKILL.md).
- Reactivación → [liveops-content](../liveops-content/SKILL.md).
- Pérdida inicial → [roblox-ftue](../roblox-ftue/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera fecha de corte, denominador, origen, versión y supuestos.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, player-retention y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Fija evento inicial, persona única, grupo, día, exposición y corte completo. Distingue abandono técnico, cierre satisfactorio, desajuste de audiencia y falta de una próxima acción. No confundas minutos con satisfacción. Evita presión social, pérdidas por ausencia y avisos sin consentimiento. No envíes comunicaciones sin autorización.

Entrega recuentos y tasas maduras, límites de cobertura y una hipótesis rival. Propón una prueba reversible con criterio de decisión y señal de daño. Si faltan datos entrega diseño de medición o simulación etiquetada. Usa [ficha de análisis](assets/retorno.md) y [cálculo reproducible](scripts/retention.py) para CSV local mínimo seudonimizado. No des por hecho que el panel exporta actividad individual.

Si el cuello está en un hito consulta [Game Progression](../game-progression/SKILL.md). Para motivación contrasta [Psicología](../game-psychology/SKILL.md) y para despliegue [LiveOps](../live/SKILL.md).

Consulta el [caso integrado y sus fuentes](../game-progression/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [R01 · Retención saludable y propósito de retorno](references/R01.md) — Motivación y elección, Final satisfactorio y salida, Calidad de sesión y tiempo conectado.
- [R02 · Cohortes y definición de D1, D7 y D30](references/R02.md) — Retorno puntual y acumulado, Madurez y ponderación, Precisión y bandas de incertidumbre.
- [R03 · Del anuncio a la primera partida](references/R03.md) — Promesa y selección, Carga, control y rendimiento, Tutorial y transferencia.
- [R04 · Segunda visita y memoria de sesión](references/R04.md) — Cierre y siguiente intención, Reentrada contextual, Recuerdo y ayuda opcional.
- [R05 · Semana inicial, variedad y proyectos](references/R05.md) — Metas anidadas, Variedad significativa, Diagnóstico de caída semanal.
- [R06 · Hábitos, misiones recurrentes y rachas](references/R06.md) — Misiones diarias y semanales, Racha flexible y recuperación, Calendario e incidencias.
- [R07 · Retención a largo plazo y final del contenido](references/R07.md) — Agotamiento y cobertura, Identidad y legado, D30 y retornos episódicos.
- [R08 · Retención social y redes de amistad](references/R08.md) — Invitación con propósito, Emparejamiento y densidad, Compromiso social sin deuda.
- [R09 · LiveOps, contenido y novedad](references/R09.md) — Capacidad de producción, Evento conectado al juego base, Efecto posterior y desplazamiento.
- [R10 · Reactivación y regreso después de una pausa](references/R10.md) — Inactividad y censura, Resumen y recuperación de contexto, Notificaciones y consentimiento.
- [R11 · Instrumentación, atribución y diagnóstico](references/R11.md) — Embudo lineal y rutas alternativas, Mezcla de adquisición y paradoja de Simpson, Discovery y visitas cualificadas.
- [R12 · Experimentos, alertas y decisiones](references/R12.md) — Diseño A/B y contaminación, Calidad de muestra y lectura, Alertas y reversión operativa.
