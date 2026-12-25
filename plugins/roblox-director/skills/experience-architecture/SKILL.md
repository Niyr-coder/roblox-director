---
name: experience-architecture
description: "Roblox · Mapa general de sistemas y actualizaciones. Fronteras de producto y dependencias."
---
# Arquitectura de experiencias y actualizaciones

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Arquitectura de producto · 09, 31 · [Índice](../studio/references/indice.md)

**Entrega.** Fronteras de producto y dependencias. Retener mapa de sistemas y actualizaciones. Una sola ficha por conexión.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Módulos → [advanced-luau](../advanced-luau/SKILL.md).
- Contrato → [systems-integration](../systems-integration/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera mapa de dependencias, versiones, modos, pruebas y límites reales.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, experience-architecture y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Consulta la [guía especializada](references/guia.md). Usa la [matriz de conexiones](assets/Conexiones.csv) y el [proyecto de referencia](assets/Prisma/README.md). Revisa dependencias del juego existente antes de reutilizar archivos. No sobrescribas un lugar con el prototipo. Entrega la decisión, alternativa descartada, prueba observada, límite y próximo paso. Para Studio aplica [el protocolo MCP](../studio/SKILL.md).

- Mapa de integración
- Composición y arranque
- Contratos y concurrencia
- Persistencia, propiedad y migración
- Escala y observabilidad
- Ciclo de entrega y reversión
- Plan de evolución
