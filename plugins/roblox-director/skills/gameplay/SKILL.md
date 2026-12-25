---
name: gameplay
description: "Roblox · Orientar una interacción todavía sin dominio. Verbo e intención dominante."
---
# Gameplay y NPC

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 02, 29, 30 · [Índice](../studio/references/indice.md)

**Entrega.** Verbo e intención dominante. Distribuir según verbo, decisión del agente o golpe. No replicar reglas del servidor.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Regla → [game-mechanics](../game-mechanics/SKILL.md).
- Elección npc → [npc-intelligence](../npc-intelligence/SKILL.md).
- Daño → [combat-engineering](../combat-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, gameplay y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Máquina de estados
Para cada acción entrega estado previo, evento, guardas, efecto, duración y cancelación. Ejemplo de pico, equipado → preparación → impacto → recuperación. Antes del impacto, desequipar cancela. Después del impacto cancela la presentación y conserva el coste. Al morir invalida identificadores de acciones pendientes. El servidor usa su propio reloj y calcula un solo impacto por acción.
## Sensación de control
Inicia animación local de preparación sin esperar el viaje de red. Confirma daño, botín y destrucción solo al recibir el resultado. Si hay rechazo, devuelve interfaz a reposo. Ajusta anticipación y recuperación viendo una grabación lenta. Prueba pulsación corta, mantener, cancelar y alternar herramienta. Para ataques de área deduplica por entidad, excluye al emisor y verifica equipos y cobertura.
## Navegación
Define percepción, patrulla, investigación, persecución, ataque, retirada y retorno. Usa distancia y línea de visión antes de calcular rutas. Ajusta radio y altura del agente a la geometría. Recalcula ante bloqueo por delante o destino desplazado, desconecta eventos del camino anterior y escalona trabajo entre NPC. Ante ruta imposible deja de perseguir tras un límite definido. Usa umbrales distintos de entrada y salida para evitar oscilación.
## Prueba
Dos jugadores reclaman el último mineral, uno se desconecta durante preparación y un NPC pierde su objetivo al reaparecer. Registra orden, estado final y número de concesiones. Repite con latencia y una puerta que se cierra durante la ruta.

## Referencias de Roblox
- [characters/pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [scripting/security/network-ownership](https://create.roblox.com/docs/scripting/security/network-ownership)
- [scripting/events/remote](https://create.roblox.com/docs/scripting/events/remote)
- [workspace/collisions](https://create.roblox.com/docs/workspace/collisions)
