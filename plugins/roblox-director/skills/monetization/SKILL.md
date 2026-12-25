---
name: monetization
description: "Roblox · Oferta, Robux, suscripciones y recibos. Oferta versionada, elegibilidad y derecho prometido."
---
# Monetización

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 03 · [Índice](../studio/references/indice.md)

**Entrega.** Oferta versionada, elegibilidad y derecho prometido. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Impacto sobre saldo → [economy](../economy/SKILL.md).
- Recibo o restitución → [trade-integrity](../trade-integrity/SKILL.md).
- Protección comercial → [player-safety](../player-safety/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, monetization y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Identifica quién paga, en qué unidad, por qué derecho, durante cuánto tiempo y cómo se recupera. Verifica documentación oficial vigente según canal y restricciones del jugador. Sin acceso a políticas actuales marca pendiente la validación afectada. Evita ofertas de presión y venta de la salida a una frustración fabricada. No solicites compras reales para probar un flujo.

Para productos repetibles lee V09. Ante moneda adquirible, suerte, azar o intercambio consulta V08 y V10. Si la oferta cambia el rendimiento, usa [Economía](../economy/SKILL.md). Entrega ficha de producto, alternativa, impacto en juego gratuito, estados de fallo, criterio de reversión y pruebas ejecutadas. Usa [contrato de oferta](assets/oferta.md), [modelo Luau de recibos](assets/Receipt.luau) y [pruebas locales](scripts/test_receipt.luau). El modelo puro no conecta con MarketplaceService ni sustituye un almacén durable.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [V01 · Qué vender y para quién](references/V01.md) — Mapa de motivaciones, Límites del juego gratuito, Arquitectura de catálogo.
- [V02 · Cosméticos, mascotas y expresión](references/V02.md) — Lenguaje visual y colecciones, Mascotas y vínculo, Propiedad local o avatar.
- [V03 · Tienda, oferta inicial y promociones](references/V03.md) — Arquitectura de compra, Paquetes y solapamiento, Primera oferta y urgencia.
- [V04 · Pases y productos repetibles](references/V04.md) — Pase de acceso permanente, Consumible y capacidad, Catálogo externo y legado.
- [V05 · Precios regionales, paquetes y elasticidad](references/V05.md) — Precio dinámico, Valor por unidad y sobrante, Sensibilidad y canibalización.
- [V06 · Suscripciones y pases de temporada](references/V06.md) — Diseño de membresía, Estado y concesión por ciclo, Temporada y compra tardía.
- [V07 · Acceso, servidores y canales alternativos](references/V07.md) — Acceso en Robux o moneda local, Servidores privados, Avatar, comercio y programas.
- [V08 · Azar pagado y restricciones individuales](references/V08.md) — Clasificación y PolicyService, Resultados finales y suerte, Garantías y alternativas.
- [V09 · Recibos, persistencia y conciliación](references/V09.md) — Despacho y rechazo seguro, Concesión indivisible, Operación y soporte.
- [V10 · Regalos, transferencias y publicidad](references/V10.md) — Regalos y diferencias regionales, Transferencias de Robux, Vídeo recompensado.
- [V11 · Métricas, cohortes y rentabilidad](references/V11.md) — Conversión y concentración, LTV observado y adquisición, Liquidación y margen.
- [V12 · Experimentos y gobierno comercial](references/V12.md) — Embudo y reconciliación, Comparación causal, Lanzamiento y retirada.


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).
