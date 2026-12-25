---
name: production-direction
description: "Roblox · Orquestación de agentes, coordinación de producción, evidencia compartida, prioridades, contexto, conflictos y relevos."
---
# 39 · Advanced Game Production, Creative Direction & Autonomous Agent Orchestration

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 39 · [Índice](../studio/references/indice.md)

**Entrega.** Prioridades, dependencias, límites y próximo relevo. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Contrato técnico → [systems-integration](../systems-integration/SKILL.md).
- Destino o herramientas → [studio-tooling](../studio-tooling/SKILL.md).
- Salida → [release-engineering](../release-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera raíz, revisión, decisión creativa, responsable, recursos y restricciones.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, production-direction y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento

Para la versión 0.35 consulta [Orquestación e inteligencia compartida](references/orquestacion.md). En trabajos compuestos conserva la [ficha de relevo](assets/Coordinacion/Relevo.md) y revisa el [ejemplo de decisión](assets/Coordinacion/Caso.md). La [función de propuesta](assets/Coordinacion/coordinacion.py) es opcional, no inicia agentes y no se ejecuta al consultar la guía. Consulta su [contrato](assets/Coordinacion/Contrato.md) antes de reutilizarla. El planificador de Astrolabio sigue como ejemplo anterior con formato propio.

Empieza por [Producción](assets/Produccion.md). P01–P03 definen la visión, P04–P08 organizan el trabajo y P09–P12 conectan producto y entregas. Consulta [Astrolabio](assets/Astrolabio/README.md), [planificador](assets/Astrolabio/planner.py), [cartera](assets/Astrolabio/Cartera.md) y [herramientas](../studio-tooling/SKILL.md). Organiza roles en secuencia dentro de un único asistente si no se ha autorizado delegación. El planificador no se ejecuta por defecto.


## Capítulos

- [P01 · Dirección del proyecto y primer encargo](references/P01.md)
- [P02 · Dirección creativa y coherencia entre disciplinas](references/P02.md)
- [P03 · Ciclo de producción y alcance por etapa](references/P03.md)
- [P04 · Desglose del trabajo y dependencias](references/P04.md)
- [P05 · Presupuesto, capacidad y coste de mantenimiento](references/P05.md)
- [P06 · Selección de especialidades y autonomía](references/P06.md)
- [P07 · Relevos, concurrencia y versiones](references/P07.md)
- [P08 · Memoria, decisiones y aprendizaje de errores](references/P08.md)
- [P09 · Contratos de integración y control de calidad](references/P09.md)
- [P10 · Cambios, riesgo y continuidad del producto](references/P10.md)
- [P11 · Lanzamiento, operaciones y crecimiento responsable](references/P11.md)
- [P12 · Estudio de caso y cierre de producción](references/P12.md)
