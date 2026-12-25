---
name: player-controller
description: "Roblox · Movimiento, controles, foco de entrada y cámara. Prioridad por canal, concesión y liberación por contexto."
---
# 32 · Player Controller, Locomotion & Gameplay Camera Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 32 · [Índice](../studio/references/indice.md)

**Entrega.** Prioridad por canal, concesión y liberación por contexto. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Modal → [interface-systems](../interface-systems/SKILL.md).
- Asiento → [vehicle-physics](../vehicle-physics/SKILL.md).
- Cinemática → [cinematic-production](../cinematic-production/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera escala, soporte, modo, preferencias, propietario de cámara y generación de vida.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, player-controller y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Define primero la [ficha de control](assets/Control.md). Distingue comportamiento predeterminado de motor personalizado. Consulta [Integración](../systems-integration/SKILL.md), [Puente](../systems-integration/assets/Puente/README.md) y [escenarios](../systems-integration/assets/Puente/Escenarios.md). Evita dos escritores para una propiedad.


## Capítulos

- [J01 · Sensación de control y elección del motor](references/J01.md)
- [J02 · Intención, dispositivos y arbitraje de entrada](references/J02.md)
- [J03 · Estados del jugador y propiedad compartida](references/J03.md)
- [J04 · Movimiento base, orientación y pendientes](references/J04.md)
- [J05 · Salto, tolerancias y caída](references/J05.md)
- [J06 · Plataformas, obstáculos y modos ambientales](references/J06.md)
- [J07 · Carrera, dash, esquiva y fuerzas externas](references/J07.md)
- [J08 · Cámara jugable, encuadre y oclusión](references/J08.md)
- [J09 · Puntería, selección y asistencia](references/J09.md)
- [J10 · Animación, contacto y locomoción física](references/J10.md)
- [J11 · Red, predicción y recuperación del jugador](references/J11.md)
- [J12 · Accesibilidad, perfiles y continuidad del control](references/J12.md)
