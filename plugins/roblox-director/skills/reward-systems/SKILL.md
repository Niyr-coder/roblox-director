---
name: reward-systems
description: "Roblox · Premios, botín, rareza y garantía. Tabla versionada y regla de crédito por acción."
---
# Reward Systems & Game Satisfaction

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 06 · [Índice](../studio/references/indice.md)

**Entrega.** Tabla versionada y regla de crédito por acción. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Copia de objeto → [inventory-equipment](../inventory-equipment/SKILL.md).
- Azar pagado → [monetization](../monetization/SKILL.md).
- Concesión dudosa → [trade-integrity](../trade-integrity/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera tabla, versión, elegibilidad, estado del contador y evidencia de entrega.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, reward-systems y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Identifica qué se reconoce y quién puede obtenerlo. Separa derecho, presentación y uso. Para azar calcula resultados finales, tiempo de espera y probabilidad de no recibir la pieza. Indica si se protege categoría o pieza. Contrasta con una ruta determinista. Evita presión de compra y pérdidas por ausencia. Si hay coste, moneda comprable, suerte pagada, anuncios o intercambio, aplica W11, [Monetización](../monetization/SKILL.md) y verifica las reglas actuales de Roblox antes de ejecutar.

Entrega tabla y alternativa, ejemplo cuantitativo, guion de feedback, regla de recuperación, evidencia y siguiente prueba. Usa el [contrato](assets/premio.md), el [modelo local gratuito](assets/Reward.luau) y sus [pruebas](scripts/test_reward.luau). Para dificultad usa [Game Balance](../game-balance/SKILL.md) y para emisión [Economía](../economy/SKILL.md). No midas disfrute solo por aperturas ni por gasto.

Consulta el [caso integrado y sus fuentes](../game-balance/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [W01 · Qué recompensa merece la acción](references/W01.md) — Dominio y feedback informativo, Autonomía, identidad y vínculo, Cantidad, calidad y desplazamiento.
- [W02 · Catálogo de beneficios y valor percibido](references/W02.md) — Poder, acceso y comodidad, Consumibles y permanentes, Visibilidad, recuerdos y autoría.
- [W03 · Cadencia y coste de alcanzar la recompensa](references/W03.md) — Resultado inmediato e hito, Ritmo fijo y elección de ruta, Proyectos semanales y recuperación.
- [W04 · Tablas de botín y valor esperado](references/W04.md) — Pesos exclusivos y selección, Tablas anidadas y múltiples entregas, Media, dispersión y presupuesto.
- [W05 · Rarezas, mala suerte y garantías](references/W05.md) — Distribución del primer éxito, Garantía dura y progresiva, Derrotar a un jefe y elegir premio.
- [W06 · Crédito, cooperación y reconocimiento](references/W06.md) — Daño, apoyo y objetivos, Botín individual o compartido, Insignias y evidencia de logro.
- [W07 · Colección, duplicados y fabricación](references/W07.md) — Completar un conjunto, Reciclaje y protección de favoritos, Recetas y bucles de valor.
- [W08 · Satisfacción, identidad y cierre emocional](references/W08.md) — Orgullo y competencia, Sorpresa, alivio y descanso, Reconocimiento social y privacidad.
- [W09 · Presentación audiovisual y apertura](references/W09.md) — Guion de apertura y control, VFX, iluminación y composición, SFX, háptica y múltiples premios.
- [W10 · Misiones, temporadas y continuidad](references/W10.md) — Cadena de recompensas y misiones, Pistas gratuita y adicional, Regreso y cierre de temporada.
- [W11 · Azar pagado, publicidad y restricciones](references/W11.md) — Permiso y procedencia, Probabilidades finales y cambios, Vídeo recompensado y percepción de presión.
- [W12 · Entrega fiable, conciliación y evaluación](references/W12.md) — Concesión idempotente y reintento, Inventario lleno y compensación, Medir satisfacción y uso.
