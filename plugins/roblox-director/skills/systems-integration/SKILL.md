---
name: systems-integration
description: "Roblox · Conectar sistemas y resolver propiedad de estados. Ficha por función con escritor, consumidores, versión y recuperación."
---
# 31 · Game Systems Integration & Production Orchestration

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 31 · [Índice](../studio/references/indice.md)

**Entrega.** Ficha por función con escritor, consumidores, versión y recuperación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Conflicto de alcance → [production-direction](../production-direction/SKILL.md).
- Composición → [advanced-luau](../advanced-luau/SKILL.md).
- Caso de integración → [automated-qa](../automated-qa/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera ID de función, versión, escritor, dependencias, derechos y decisión vigente.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, systems-integration y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Empieza por la [ficha de función](assets/Funcion.md). Deriva una matriz de conexiones específica del juego. Usa [Puente](assets/Puente/README.md) como ejemplo, no como requisito. Para conflictos de foco y cámara consulta [Control](../player-controller/SKILL.md). Registra qué se ha escrito y qué sigue siendo una propuesta.


## Capítulos

- [I01 · Del deseo a una función entregable](references/I01.md)
- [I02 · Dirección de producción y relevos entre agentes](references/I02.md)
- [I03 · Mapa de dependencias y arranque](references/I03.md)
- [I04 · Autoridad y propiedad de estado](references/I04.md)
- [I05 · Contratos de integración y compatibilidad](references/I05.md)
- [I06 · Ciclo de sesión, traslados y reaparición](references/I06.md)
- [I07 · Una función conectada de principio a fin](references/I07.md)
- [I08 · Concurrencia, duplicados y fallos parciales](references/I08.md)
- [I09 · Contenido, permisos y presentación](references/I09.md)
- [I10 · Capacidad, coste y crecimiento](references/I10.md)
- [I11 · Actualizaciones, migraciones y retirada](references/I11.md)
- [I12 · Memoria, entrega y aprendizaje](references/I12.md)
