---
name: roblox-pixel
description: "Roblox · Crear o reconstruir pixel art desde referencias. Silueta anatómica, oclusión, paleta y pivotes."
---
# Pixel art de referencia a juego

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Técnica especializada · 27 · [Índice](../studio/references/indice.md)

**Entrega.** Silueta anatómica, oclusión, paleta y pivotes. Conservar búsqueda visual, reconstrucción, paleta y anatomía. Compartir pivotes con sprites.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Buscar fuentes → [roblox-references](../roblox-references/SKILL.md).
- Atlas → [sprite-engineering](../sprite-engineering/SKILL.md).
- Apoyos → [advanced-animation](../advanced-animation/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para pixel art abre Pinterest cuando la investigación web esté permitida. Rastrea originales y movimiento, documenta anatomía, ángulos, oclusión y paleta según [dirección visual](../roblox-pixel/references/direccion-visual.md). Si falta acceso, usa fuentes alternativas e indica la limitación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, roblox-pixel y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Identifica la intención
Al leer «snipping» distingue un recorte único, la separación de cuadros de una hoja (slicing), la separación de articulaciones dentro de una pose (cutout) y el redibujo de una imagen con píxeles aparentes. Si la referencia falta y es imprescindible para reproducirla, solicita el original de mayor calidad disponible. Si se ve el objetivo, elige la técnica y comunica el supuesto sin exigir vocabulario especializado.

1. Inspecciona el archivo real y su transparencia. Conserva el original. Identifica escala de uso, perspectiva, orientación, rasgos que deben conservarse, destino en UI o mundo y acciones previstas. Consulta [dirección de arte](../roblox-references/SKILL.md) para investigar mecanismos o anatomía.
2. Aplica el [procedimiento de dibujo y recorte](references/pintura.md). Si se pidió crear o editar una pieza, usa las herramientas de imagen habilitadas. No llames sprite terminado a un concepto sin verificar. Para edición pixel a pixel que exija un editor especializado, distingue lo realizado de lo que queda por comprobar.
3. Prepara un PNG con transparencia cuando corresponda y un mapa de cuadros. En un atlas regular usa el [inspector de lectura](scripts/check_atlas.py) con el [ejemplo de configuración](assets/grid.json) adaptado a las dimensiones reales. Requiere Python y Pillow. Para hojas irregulares documenta rectángulos individuales antes de normalizar. No impongas una cuadrícula que atraviese el dibujo.
4. Para integrar una hoja regular en ImageLabel sigue la [guía Roblox](references/studio.md) y el [módulo Luau](assets/Atlas.luau). Si se pide cambiar un lugar, sigue el [protocolo de Studio](../studio/SKILL.md). Para una pieza volumétrica, separa la textura de la geometría y verifica el mapeado desde la cámara de juego.
5. Comprueba a escala nativa, ampliada y en la escena. Para clips revisa primer cuadro, anticipación, contacto, extremo, último y vuelta al primero. Comprueba color de fondo opuesto, transparencia, alineación, deslizamiento y coste. Si algo falla, corrige y repite. Reporta los límites de lo realmente probado.
