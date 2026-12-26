---
name: technical-art
description: "Roblox · Optimizar geometría, materiales y variantes LOD. Coste por escena y detalle mínimo legible."
---
# Technical Art & Asset Optimization

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Disciplina transversal · 14, 16, 21 · [Índice](../studio/references/indice.md)

**Entrega.** Coste por escena y detalle mínimo legible. Preservar variantes, silueta y medición por escena. No reducir a atajo.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Presupuesto global → [performance-engineering](../performance-engineering/SKILL.md).
- Versión del activo → [content-pipeline](../content-pipeline/SKILL.md).
- Objetos por bloques → [block-forge](../block-forge/SKILL.md).
- Retopología → [blender-engineering](../blender-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera variante, población, cámara, perfil y presupuesto.

Para pixel art abre Pinterest cuando la investigación web esté permitida. Rastrea originales y movimiento, documenta anatomía, ángulos, oclusión y paleta según [dirección visual](../roblox-pixel/references/direccion-visual.md). Si falta acceso, usa fuentes alternativas e indica la limitación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, technical-art y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
1. Antes de modelar identifica el uso, las copias visibles, el dispositivo mínimo, las vistas críticas y el rasgo que debe sobrevivir. Si faltan mediciones registra hipótesis revisables. Para cambios literales respeta el alcance.
2. Consulta solo los capítulos pertinentes. Conserva el original y compara variantes con cámara fija. Elige la menos costosa que cumpla el criterio visual y funcional.
3. En GLB compatible usa el [auditor](scripts/audit.py) con una copia del [presupuesto](assets/budget.json) ajustada al juego. Sigue el [laboratorio](assets/README.md). El plan incluido mide únicamente Lumen. Para otros formatos registra costes con la herramienta original y el importador.
4. Vincula derivados al [catálogo](../content-pipeline/SKILL.md). Aplica [QA](../automated-qa/SKILL.md) y el [protocolo de perfilado](../performance-engineering/assets/README.md). Comprueba el resultado en [Studio](../studio/SKILL.md) si está disponible. No publiques por ejecutar la auditoría.
5. Devuelve una ficha con antes y después, coste de la familia completa, pérdida visual, mediciones y límites de la evidencia. Si una métrica falla, conserva el sustituto, registra una regresión y revisa el cuello de botella antes de elevar el presupuesto.

- [T01 · Presupuesto antes de modelar](references/T01.md)
- [T02 · Topología y silueta](references/T02.md)
- [T03 · Horneado y transferencia de detalle](references/T03.md)
- [T04 · UV, atlas y memoria](references/T04.md)
- [T05 · Materiales y envíos de render](references/T05.md)
- [T06 · Detalle, visibilidad y streaming](references/T06.md)
- [T07 · Colisión, física y consultas](references/T07.md)
- [T08 · VFX, luces y transparencias](references/T08.md)
- [T09 · Rigs y animación](references/T09.md)
- [T10 · UI, retratos y tiendas](references/T10.md)
- [T11 · Perfilado y regresión visual](references/T11.md)
- [T12 · Validación y entrega](references/T12.md)
