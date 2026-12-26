---
name: block-forge
description: "Roblox · Objetos por bloques, armas, mascotas y props con texeles pintados por código. Modelo, textura, fotos y GLB."
---
# Forja de bloques

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

**Excepción de esta guía.** Un encargo de crear o cambiar un objeto incluye generar el modelo y mirar sus fotos, porque sin mirarlas no hay diseño. No incluye abrir Studio, jugar ni subir archivos.

## Responsabilidad y consultas

Técnica especializada · 21 · [Índice](../studio/references/indice.md)

**Entrega.** Modelo en código, textura, fotos revisadas y GLB con piezas separadas. Decide el diseño del objeto. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Mundo y paleta del juego → [art-direction](../art-direction/SKILL.md).
- Cuerpos con esqueleto → [blender-engineering](../blender-engineering/SKILL.md).
- Importación → [content-pipeline](../content-pipeline/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera los gustos anotados, las rampas, el tamaño del texel, la escala y las piezas que se mueven.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, block-forge y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento

Estos pasos son fijos. Se siguen completos y en este orden en cada objeto.

1. **Recupera los gustos.** Lee `gustos.md` del proyecto. Si no existe, créalo desde la [plantilla](assets/gustos.md) cuando tengas permiso de escritura.
2. **Decide la idea en una frase.** Un material que lo lleva, una cosa viva o que se mueve y un color al que todo se inclina. Si la frase sirve para cualquier otro objeto, busca otra. No copies un objeto existente.
3. **Construye como la cosa real.** Haz cada parte por separado y júntala como lo haría quien la fabrica. Sigue el [método](references/metodo.md).
4. **Pinta.** Aplica las reglas de [pintura](references/pintura.md).
5. **Genera y mira.** Ejecuta la [forja](references/forja.md) y abre `fotos/hoja.png`. Debe mostrar el objeto entero por delante y por detrás, y de cerca cada zona importante.
6. **Nombra lo más débil.** Mira la hoja como si fuera de otra persona. Escribe los tres defectos que más se notan, corrígelos y vuelve a generar. Haz al menos dos vueltas. Termina cuando lo que queda ya no se ve al tamaño del juego.
7. **Llévalo a Roblox.** Sigue [Studio](references/studio.md) cuando el usuario lo pida.
8. **Muévelo.** Si el objeto se anima, usa los tiempos de [movimiento](references/movimiento.md).
9. **Anota.** Guarda en `gustos.md` lo que gustó, lo que se descartó y los valores finales.

El ejemplo completo es [Katana Jade](assets/KatanaJade/README.md). Úsalo para entender el código. No repitas su dragón ni su paleta en otro objeto.

El método de diseño viene de [dotta-experiments](https://github.com/aimrdy/dotta-experiments), de aimrdy, con licencia MIT. El [aviso](LICENCIA-dotta.txt) acompaña a esta guía.
