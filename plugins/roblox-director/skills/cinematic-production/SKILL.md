---
name: cinematic-production
description: "Roblox · Tráiler, planos, montaje y motion graphics. Guion, tiempos, tomas, derechos y salida."
---
# Cinematics, Trailers, Video Production & Motion Graphics

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 28 · [Índice](../studio/references/indice.md)

**Entrega.** Guion, tiempos, tomas, derechos y salida. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Plano jugable → [player-controller](../player-controller/SKILL.md).
- Mezcla → [interactive-audio](../interactive-audio/SKILL.md).
- Marca → [visual-marketing](../visual-marketing/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera versión, permisos, plano, reloj, propiedad de cámara y canal.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, cinematic-production y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Usa el [montaje](assets/Corte/README.md) y [verificador](assets/Corte/check.py). Para cámara consulta [Marea](../sprite-engineering/assets/Marea/README.md) y para animación dibujada [Sprites](../sprite-engineering/SKILL.md). Coordina con [rodaje](../roblox-marketing/SKILL.md). No publiques sin autorización. Comprueba [interfaz](../interface-systems/SKILL.md) y [marca](../visual-marketing/SKILL.md) cuando proceda. Si cambia la representación, revisa [personajes](../character-design/SKILL.md), [mundo](../world-building/SKILL.md), [movimiento](../advanced-animation/SKILL.md) y [efectos](../effects-audio/SKILL.md). Verifica la versión con [entregas](../release-engineering/SKILL.md). Consulta [Blender](../blender-engineering/SKILL.md), [dirección artística](../art-direction/SKILL.md) y [analítica](../game-analytics/SKILL.md) cuando corresponda. Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [C01 · Estrategia narrativa y contrato de veracidad](references/C01.md)
- [C02 · Guion, storyboard y animatic](references/C02.md)
- [C03 · Lenguaje cinematográfico y continuidad](references/C03.md)
- [C04 · Óptica, trayectorias y dirección de cámara](references/C04.md)
- [C05 · Dirección dentro de Roblox y restauración](references/C05.md)
- [C06 · Sincronización, streaming y multijugador](references/C06.md)
- [C07 · Captura y organización del rodaje](references/C07.md)
- [C08 · Montaje, ritmo y diseño de tráiler](references/C08.md)
- [C09 · Motion graphics y composición](references/C09.md)
- [C10 · Sonido, música, voz y accesibilidad](references/C10.md)
- [C11 · Entrega horizontal, vertical y dentro del juego](references/C11.md)
- [C12 · QA, analítica y continuidad de campaña](references/C12.md)
