---
name: blender-engineering
description: "Roblox · Modelado, rig, UV y exportación Blender. Malla fuente, pivote, pesos y variantes."
---
# Advanced 3D Modeling, Asset Creation & Blender Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 21 · [Índice](../studio/references/indice.md)

**Entrega.** Malla fuente, pivote, pesos y variantes. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Anatomía → [character-design](../character-design/SKILL.md).
- Deformación → [advanced-animation](../advanced-animation/SKILL.md).
- Objetos por bloques → [block-forge](../block-forge/SKILL.md).
- Importación → [content-pipeline](../content-pipeline/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera unidades, topología, materiales, pesos y contrato de animación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, blender-engineering y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Conserva el original y trabaja en copias. Clasifica el destino, fija unidades, construye por capas y comprueba cuerpos y accesorios con [Personajes](../character-design/SKILL.md). Ensaya el [laboratorio Bruma](assets/Bruma/README.md). Distingue verificación de archivo, recepción en Studio y aceptación en hardware. Consulta [atlas de estudio](../character-design/assets/Atlas.md), [dirección artística](../art-direction/SKILL.md) y [escenario](../world-building/SKILL.md). Para medición y distribución coordina [analítica](../game-analytics/SKILL.md) y [entregas](../release-engineering/SKILL.md). Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [B01 · Del concepto 2D al volumen](references/B01.md)
- [B02 · Escena, unidades y bloqueo](references/B02.md)
- [B03 · Superficies duras y fabricación](references/B03.md)
- [B04 · Escultura y anatomía de formas orgánicas](references/B04.md)
- [B05 · Retopología y control de geometría](references/B05.md)
- [B06 · UV, pintura y paletas](references/B06.md)
- [B07 · Horneado y materiales](references/B07.md)
- [B08 · Rig, pesos y deformación](references/B08.md)
- [B09 · Animación, acciones y transferencia](references/B09.md)
- [B10 · Geometry Nodes y sistemas paramétricos](references/B10.md)
- [B11 · Ingeniería con Blender Python](references/B11.md)
- [B12 · Importación, diagnóstico y distribución](references/B12.md)
