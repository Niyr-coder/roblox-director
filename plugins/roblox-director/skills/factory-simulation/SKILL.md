---
name: factory-simulation
description: "Roblox · Idle, tycoon, producción offline, máquinas e incrementales. Intervalos, receta versionada, límites y liquidación."
---
# 42 · Advanced Simulation, Idle, Tycoon & Incremental Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 42 · [Índice](../studio/references/indice.md)

**Entrega.** Intervalos, receta versionada, límites y liquidación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Conversión → [economy](../economy/SKILL.md).
- Persistencia → [data-persistence](../data-persistence/SKILL.md).
- Viaje → [session-routing](../session-routing/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera versión de receta, cursor, residuo, capacidad, generación y último recibo.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, factory-simulation y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Completa [Fábrica](assets/Fabrica.md). F01–F05 definen reglas, F06–F09 tiempo y logística, F10–F13 matemáticas y persistencia, F14–F16 escala y aceptación. Consulta [Prensa](../session-routing/assets/Darsena/Press.luau), [Precios](../session-routing/assets/Darsena/Prices.luau), [Dársena](../session-routing/assets/Darsena/README.md) y [Sesiones](../session-routing/SKILL.md). Distingue saldos reales de visualización y datos sintéticos.


## Capítulos

- [F01 · Diseño de la fantasía industrial y del ciclo de juego](references/F01.md)
- [F02 · Modelo de recursos, unidades e invariantes](references/F02.md)
- [F03 · Recetas, máquinas y colas de producción](references/F03.md)
- [F04 · Grafo industrial, rutas y ciclos](references/F04.md)
- [F05 · Capacidad, congestión y reparto justo](references/F05.md)
- [F06 · Relojes y estrategias de simulación](references/F06.md)
- [F07 · Transportadores, logística y representación visual](references/F07.md)
- [F08 · Energía, mantenimiento y trabajo humano](references/F08.md)
- [F09 · Producción ausente y retorno entre servidores](references/F09.md)
- [F10 · Curvas, compra por lotes y coste marginal](references/F10.md)
- [F11 · Incrementales, multiplicadores y prestigio](references/F11.md)
- [F12 · Números grandes, precisión y serialización](references/F12.md)
- [F13 · Persistencia, migración y transacciones de fábrica](references/F13.md)
- [F14 · Escala, replicación y rendimiento](references/F14.md)
- [F15 · Diseño comercial y telemetría industrial](references/F15.md)
- [F16 · Caso Dársena, límites y criterios futuros](references/F16.md)
