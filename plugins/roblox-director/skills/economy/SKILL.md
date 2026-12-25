---
name: economy
description: "Roblox · Monedas, inflación, fuentes y sumideros. Modelo de flujo por cohorte y límites de emisión."
---
# Game Economy

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 03 · [Índice](../studio/references/indice.md)

**Entrega.** Modelo de flujo por cohorte y límites de emisión. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Precio real → [monetization](../monetization/SKILL.md).
- Producción acumulada → [factory-simulation](../factory-simulation/SKILL.md).
- Transferencia entre jugadores → [trade-integrity](../trade-integrity/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, economy y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Recupera versión y datos por moneda. Separa creación, destrucción, transferencias y ajustes. Identifica un recorrido desde cero y una decisión que el dinero permite tomar. Comprueba caso típico, extremo y fallo parcial. Si faltan datos, opera con intervalos explícitos y señala qué observación cambiaría el diseño. Entrega modelo, recomendación, riesgo y criterio de reversión. Para tiempos con premio fijo usa [el simulador exacto](scripts/model.py). Consulta el [caso integrado](references/casos.md) y la [plantilla](assets/modelo.md).

Para Robux, promociones, restricciones, recibos o suscripciones aplica [Monetización](../monetization/SKILL.md). Revisa mecánicas con [reglas](../game-mechanics/SKILL.md) y motivación con [psicología](../game-psychology/SKILL.md).

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [E01 · Monedas, bienes y derechos](references/E01.md) — Moneda blanda y premium, Inventario y propiedad, Presupuesto de decisiones.
- [E02 · Contabilidad y circulación](references/E02.md) — Fuentes y sumideros, Clasificación de eventos, Flujo frente a patrimonio.
- [E03 · Ritmo, riesgo y acceso gratuito](references/E03.md) — Rendimiento esperado, Primer paso y percentiles, Riesgo y extracción.
- [E04 · Mejoras, curvas y prestigio](references/E04.md) — Coste geométrico y lotes, Retorno marginal, Prestigio y reinicio.
- [E05 · Producción, colas y tiempo ausente](references/E05.md) — Recetas y subproductos, Capacidad y desperdicio, Producción offline.
- [E06 · Multiplicadores, mascotas y poder](references/E06.md) — Orden de apilamiento, Fusión y duplicados, Poder y competición.
- [E07 · Azar, colecciones y garantías](references/E07.md) — Cola de mala suerte, Última pieza y duplicados, Garantía y persistencia.
- [E08 · Mercados, precios e inflación](references/E08.md) — Índice de cesta fija, Liquidez y manipulación, Retirar dinero o retirar objetos.
- [E09 · Intercambios y seguridad de propiedad](references/E09.md) — Consentimiento y sustitución, Reservas y fallos parciales, Tasas y arbitraje.
- [E10 · Eventos, temporadas y migraciones](references/E10.md) — Presupuesto de tareas, Contaminación entre temporadas, Migración por versión.
- [E11 · Simulación y pruebas de estrés](references/E11.md) — Perfiles de comportamiento, Ciclos de beneficio, Choques combinados.
- [E12 · Operación, alertas y recuperación](references/E12.md) — Diagnóstico por cohorte, Incidente y compensación, Despliegue y reversión.
