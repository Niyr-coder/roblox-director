---
name: content-pipeline
description: "Roblox · Catálogo, importación, derechos y versiones de activos. Registro de origen, variante, permiso, consumidor y sustituto."
---
# Content Pipeline & Asset Management

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 16 · [Índice](../studio/references/indice.md)

**Entrega.** Registro de origen, variante, permiso, consumidor y sustituto. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Detalle → [technical-art](../technical-art/SKILL.md).
- Exportación → [blender-engineering](../blender-engineering/SKILL.md).
- Promoción entre entornos → [release-engineering](../release-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera clave, revisión, origen, dependencias y aprobaciones.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, content-pipeline y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Sigue cada recurso desde el original hasta el cliente. Contrasta propiedad, presupuesto y comportamiento cuando no está disponible. Consulta el [laboratorio](../automated-qa/assets/PrismaLab/README.md) y la [matriz](../automated-qa/assets/PrismaLab/aceptacion.csv). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [C01 · Catálogo y dependencias](references/C01.md) — Identidad estable, Procedencia, Grafo.
- [C02 · Dirección artística y lectura](references/C02.md) — Referencias, Lenguaje de formas, Contrato entre equipos.
- [C03 · Geometría de producción](references/C03.md) — Bloqueo y escala, Topología, Colisión.
- [C04 · Materiales, UV y texturas](references/C04.md) — UV, PBR, Memoria.
- [C05 · Exportación y recepción en Studio](references/C05.md) — Escena limpia, Importador, Representación alternativa.
- [C06 · Esqueletos y animación](references/C06.md) — Rig, Pesos y mezcla, Marcadores.
- [C07 · Pixel art, atlas y UI](references/C07.md) — Reconstrucción, Atlas, Escalado.
- [C08 · VFX, iluminación y audio](references/C08.md) — Partículas, Luz, Mezcla.
- [C09 · Publicación y permisos](references/C09.md) — Entornos, Operaciones, Moderación.
- [C10 · Carga y streaming](references/C10.md) — Camino crítico, Instancias transitorias, Caché.
- [C11 · Escala y niveles de detalle](references/C11.md) — Presupuesto, Histéresis, Planificación.
- [C12 · Paquetes, versiones y retirada](references/C12.md) — Paquetes, Despliegue, Retirada.

## Escenarios para ejecución solo si se solicita expresamente
Consulta el [flujo de Blender](../content-pipeline/assets/README.md) y el [ejecutor de pruebas](../automated-qa/scripts/run.py).
