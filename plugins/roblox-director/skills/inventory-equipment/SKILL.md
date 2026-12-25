---
name: inventory-equipment
description: "Roblox · Inventario, equipar, pilas y copias. Identidad de copia, disponibilidad y estado equipado."
---
# Inventory, Items & Equipment Architecture

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 12 · [Índice](../studio/references/indice.md)

**Entrega.** Identidad de copia, disponibilidad y estado equipado. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Guardado → [data-persistence](../data-persistence/SKILL.md).
- Reserva o transferencia → [trade-integrity](../trade-integrity/SKILL.md).
- Apariencia → [character-design](../character-design/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera catálogo, instancias, capacidad y cambios de propiedad.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, inventory-equipment y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Distingue definición, ejemplar y representación. Entrega reglas de conservación, interacción, pruebas de capacidad y recuperación de propiedad. Consulta el [laboratorio](../data-persistence/assets/PrismaVault/README.md) y sus [pruebas](../data-persistence/assets/PrismaVault/test.luau). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [I01 · Catálogo e identidad](references/I01.md) — Definición, Ejemplar único, Versiones y compatibilidad.
- [I02 · Pilas, cantidades y límites](references/I02.md) — Equivalencia, Capacidad y desbordamiento, Dividir y combinar.
- [I03 · Propiedad, obtención y concesión](references/I03.md) — Fuentes autorizadas, Estados del objeto, Auditoría.
- [I04 · Almacenamiento y experiencia de mochila](references/I04.md) — Consulta y orden, Grandes colecciones, Información y recuperación.
- [I05 · Equipamiento, ranuras y efectos](references/I05.md) — Reglas de ranuras, Estado frente a instancia, Herramientas y estadísticas.
- [I06 · Cosméticos, avatar y conjuntos](references/I06.md) — Presentación y poder, Accesorios y compatibilidad, Conjuntos guardados.
- [I07 · Mascotas, variantes y evolución](references/I07.md) — Identidad y vínculo, Seguimiento y rendimiento, Fusión y evolución.
- [I08 · Fabricación, recetas y reciclaje](references/I08.md) — Receta versionada, Confirmación indivisible, Reciclaje y economía circular.
- [I09 · Intercambios, regalos y reservas](references/I09.md) — Consentimiento, Reserva y transferencia, Regalos y restricciones.
- [I10 · Comercio, rareza y derechos](references/I10.md) — Derechos y capacidad, Resultados aleatorios, Recibos y restauración.
- [I11 · Sincronización y explotación a escala](references/I11.md) — Vistas privadas, Instantáneas y cambios, Actualizaciones de contenido.
- [I12 · Pruebas de conservación y operación](references/I12.md) — Invariantes, Secuencias adversas, Soporte y seguimiento.
