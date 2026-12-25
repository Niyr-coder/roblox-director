---
name: luau
description: "Roblox · Convenciones de scripts y organización inicial. Ubicación y responsabilidad del módulo."
---
# Arquitectura Luau

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 09 · [Índice](../studio/references/indice.md)

**Entrega.** Ubicación y responsabilidad del módulo. Conservar convenciones mínimas y derivar al diseño de módulos.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Ciclo de vida → [advanced-luau](../advanced-luau/SKILL.md).
- Remoto → [network-replication](../network-replication/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, luau y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Plano de responsabilidades
Traza primero el flujo desde entrada hasta respuesta. Conserva convenciones existentes. En proyectos nuevos usa --!strict, tipos exportados para contratos y módulos de dominio que reciban reloj, configuración y persistencia como dependencias.
- ServerScriptService contiene arranque, servicios y validadores. ServerStorage conserva plantillas privadas. ReplicatedStorage expone remotos, tipos y configuración pública. StarterPlayerScripts controla entrada y cámara. StarterGui guarda las interfaces iniciales. No guardes secretos ni lógica privilegiada compartida.
- En arranque crea dependencias, conecta receptores y por último habilita acciones. Registra disponibilidad y errores. Evita ciclos de require y efectos al importar un módulo. Cada conexión, tarea, animación y enlace de entrada tiene dueño y método de limpieza.
## Ejemplo de extracción
El cliente envía nodeId y requestId. MiningService valida el contexto y reserva el nodo antes de cualquier espera. InventoryService aplica la recompensa una vez y devuelve revisión y nuevo total. El cliente descarta revisiones antiguas y pide instantánea si falta una actualización. Si falla la operación, libera solo la reserva propia. Define cómo reconciliar un resultado incierto antes de reintentar.
## Revisión
Dibuja dependencias y anota para cada remoto dirección, forma, límites, permiso y error. Prepara un caso de arranque con módulo faltante, doble inicialización, respawn y salida durante una espera. El segundo arranque no debe duplicar listeners ni recompensas. Prueba el dominio sin servicios de Roblox y luego la integración en Studio.

## Referencias de Roblox
- [projects/data-model](https://create.roblox.com/docs/projects/data-model)
- [scripting/luau](https://create.roblox.com/docs/scripting/luau)
- [scripting/locations](https://create.roblox.com/docs/scripting/locations)
- [scripting/events/remote](https://create.roblox.com/docs/scripting/events/remote)
