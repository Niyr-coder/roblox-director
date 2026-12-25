---
name: world
description: "Roblox · Decidir cómo abordar el espacio jugable. Escala y forma del mapa."
---
# World Builder

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 19, 34 · [Índice](../studio/references/indice.md)

**Entrega.** Escala y forma del mapa. Elegir nivel diseñado, generación o ambos. Compartir escala y navegación.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Nivel diseñado → [world-building](../world-building/SKILL.md).
- Generación → [procedural-worlds](../procedural-worlds/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, world y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Plano antes de decoración
Entrega vista superior con coordenadas en studs, alturas, sentido de aparición, líneas de visión, puntos de concentración, rutas de retorno y zonas de carga. Mide la velocidad real del avatar antes de fijar distancias. A 16 studs/s, un trayecto recto de 5 s parte de 80 studs. Cronometra con giros, cámara táctil y obstáculos.
## Construcción
1. Crea un bloqueado con piezas ancladas en un modelo propio. Separa suelo jugable, límites, decoración, puntos de interacción y navegación. Usa etiquetas para comportamiento y atributos para parámetros locales. Conserva pivotes y usa módulos que cierren sin huecos.
2. Ejemplo en X,Z con Y de suelo 0. Aparición (0,0), faro (0,-48), bifurcación (0,-80), ruta iluminada (-40,-120), paso elevado (32,-120), reunión (0,-176). Orienta la cámara al faro. Señala la vía larga con silueta y la rápida con movimiento anticipado. Comprueba desde altura de cámara que se entiende la vuelta.
3. Mide saltos con el controlador real, posibles avatares y latencia. Reserva margen de aterrizaje. Prueba dos avatares cruzándose, techos bajos y cámara contra paredes. Usa volúmenes simples para colisión de rocas. Documenta grupos jugador, NPC y decoración y la interacción de cada par. Verifica por separado raycasts y contacto.
4. Modela terreno y materiales tras validar rutas. Revisa pendientes, uniones, salientes invisibles, agua, huecos y escapatorias. Contrasta objetivos con fondo antes de añadir niebla. Identifica cada bioma con forma además de color.
## Aceptación
Con streaming activo, entra rápidamente, vuelve y reaparece lejos. El servidor conserva objetivos y el cliente vuelve a vincular indicadores cuando regresan instancias. Evita esperas indefinidas sobre regiones ausentes. Compara capturas desde aparición, cruce y regreso en móvil y escritorio. Registra atascos y tiempo por ruta. No marques todo el mapa como persistente para arreglar un indicador.

## Referencias de Roblox
- [workspace/streaming](https://create.roblox.com/docs/workspace/streaming)
- [workspace/collisions](https://create.roblox.com/docs/workspace/collisions)
- [characters/pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [studio/testing-modes](https://create.roblox.com/docs/studio/testing-modes)
