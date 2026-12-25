---
name: world-building
description: "Roblox · Mapa, escala, recorrido y orientación. Plano de recorridos, accesos y límites de cámara."
---
# World Building, Level Design & Environmental Design

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 19 · [Índice](../studio/references/indice.md)

**Entrega.** Plano de recorridos, accesos y límites de cámara. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Generación → [procedural-worlds](../procedural-worlds/SKILL.md).
- Edición del jugador → [persistent-building](../persistent-building/SKILL.md).
- Paso de vehículos → [vehicle-physics](../vehicle-physics/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera escala, rutas, cámara, obstáculos y tiempo de recuperación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, world-building y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Dibuja conexiones y visibilidad. Propón bloques y una ruta de medición pendiente antes de decorar. Consulta [Puerto Nácar](assets/PuertoNacar/README.md) y [Dirección artística](../art-direction/SKILL.md). Devuelve mapa, medidas, lugares de decisión, plan de crecimiento y pruebas pendientes. Para medir rutas y revisar cambios aplica [Analítica](../game-analytics/SKILL.md) y [Entregas](../release-engineering/SKILL.md). Consulta el [atlas visual](../art-direction/assets/Atlas.md). Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [W01 · Fantasía, público y geografía](references/W01.md)
- [W02 · Mapas, nodos y circulación](references/W02.md)
- [W03 · Escala, bloqueo y cámara](references/W03.md)
- [W04 · Aparición, lobby y aprendizaje](references/W04.md)
- [W05 · Orientación, hitos y revelación](references/W05.md)
- [W06 · Ritmo, encuentros y dificultad espacial](references/W06.md)
- [W07 · Terreno, agua y biomas](references/W07.md)
- [W08 · Arquitectura modular y construcción](references/W08.md)
- [W09 · Narrativa ambiental y detalle](references/W09.md)
- [W10 · Modalidades y convivencia](references/W10.md)
- [W11 · Escala, streaming y navegación de NPC](references/W11.md)
- [W12 · Pruebas de juego y evolución del mapa](references/W12.md)
