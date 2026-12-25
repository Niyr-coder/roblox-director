---
name: interface-systems
description: "Roblox · Componentes, navegación, botones, estados, grid y spacing. Tabla de vistas, foco, espera, error, salida y tokens."
---
# Advanced UI/UX, Interface Architecture & Design Systems

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 25 · [Índice](../studio/references/indice.md)

**Entrega.** Tabla de vistas, foco, espera, error, salida y tokens. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Captura de entrada → [player-controller](../player-controller/SKILL.md).
- Idioma o accesibilidad → [global-access](../global-access/SKILL.md).
- Respuesta tardía → [network-replication](../network-replication/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera ruta, foco, revisión del servidor, tokens y dispositivo.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, interface-systems y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Traza la ruta crítica con [arquitectura](../ui-architecture/SKILL.md), prueba [Faro](assets/Faro/README.md) y revisa [transiciones](../advanced-animation/SKILL.md). Consulta el [tablero](../visual-marketing/assets/Tablero.md) y [marca](../visual-marketing/SKILL.md) al comparar con la portada. Si cambia la representación, revisa [personajes](../character-design/SKILL.md), [mundo](../world-building/SKILL.md), [movimiento](../advanced-animation/SKILL.md) y [efectos](../effects-audio/SKILL.md). Verifica la versión con [entregas](../release-engineering/SKILL.md). Consulta [Blender](../blender-engineering/SKILL.md), [dirección artística](../art-direction/SKILL.md) y [analítica](../game-analytics/SKILL.md) cuando corresponda. Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [U01 · Del objetivo a la primera pantalla](references/U01.md)
- [U02 · Arquitectura de interfaz y propiedad del estado](references/U02.md)
- [U03 · Navegación, foco y superposición](references/U03.md)
- [U04 · Grid, spacing y adaptación](references/U04.md)
- [U05 · Sistema de diseño operativo](references/U05.md)
- [U06 · Tipografía, idioma y lectura](references/U06.md)
- [U07 · Entrada multimodal y accesibilidad](references/U07.md)
- [U08 · Inventario, equipos y tiendas](references/U08.md)
- [U09 · HUD, mundo y géneros](references/U09.md)
- [U10 · Feedback, transiciones y recuperación](references/U10.md)
- [U11 · Rendimiento y escalabilidad](references/U11.md)
- [U12 · Investigación UX, instrumentación y entrega](references/U12.md)


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).
