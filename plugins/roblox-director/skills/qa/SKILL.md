---
name: qa
description: "Roblox · Organizar criterios de aceptación y revisión de lanzamiento. Riesgos y casos pendientes."
---
# QA y publicación

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 15, 17 · [Índice](../studio/references/indice.md)

**Entrega.** Riesgos y casos pendientes. Separar preparación de casos y autorización de salida.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Infraestructura → [automated-qa](../automated-qa/SKILL.md).
- Salida → [release-engineering](../release-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, qa y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Matriz mínima por riesgo
| Escenario | Acción | Resultado comprobable |
|---|---|---|
| Primer ingreso | Entrar con perfil vacío y sin guía verbal | Completa una acción y reconoce su efecto |
| Dos clientes | Reclamar el mismo recurso | Una concesión y estado consistente en ambos |
| Reconexión | Salir al confirmar una recompensa | Un único cambio persistente |
| Mando y táctil | Abrir menú, cambiar entrada y volver | Foco válido y control del avatar recuperado |
| Streaming | Alejarse y regresar | Objetivo accesible sin duplicados |
| Permisos | Intentar operación con rol básico | Sin mutación y rechazo verificable |
| Actualización | Cargar copia de esquema previo | Migración repetible y saldo conservado |

## Escenarios para ejecución solo si se solicita expresamente
Separa pruebas de módulos, Play individual, Server & Clients, emulación y dispositivo real. No marques como multijugador un solo cliente alternado con la vista del servidor. Registra versión, lugar, modo, datos iniciales, secuencia, esperado, observado y evidencia. Repite fallos con pasos mínimos y añade prueba de regresión.
## Lanzamiento
Antes de publicar revisa propiedad y permisos de activos, lugares de destino, privacidad, metadatos, dispositivos habilitados y configuración de datos. Conserva una versión recuperable. Bloquea lanzamiento si hay pérdida de progreso, permisos indebidos, compras sin conceder o bloqueo del bucle principal. Prepara cómo desactivar la función y cómo leer perfiles nuevos desde la versión anterior. Publica solo por encargo. Tras desplegar, contrasta errores y embudo con la versión previa.

## Referencias de Roblox
- [studio/testing-modes](https://create.roblox.com/docs/studio/testing-modes)
- [production/publishing/publish-experiences-and-places](https://create.roblox.com/docs/production/publishing/publish-experiences-and-places)
- [studio/mcp](https://create.roblox.com/docs/studio/mcp)
- [cloud-services/data-stores](https://create.roblox.com/docs/cloud-services/data-stores)
