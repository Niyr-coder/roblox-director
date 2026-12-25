---
name: advanced-luau
description: "Roblox · Arquitectura de módulos, tipos y concurrencia Luau. Grafo de arranque, dependencias y apagado."
---
# Software Architecture & Advanced Luau Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 09 · [Índice](../studio/references/indice.md)

**Entrega.** Grafo de arranque, dependencias y apagado. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Contrato entre sistemas → [systems-integration](../systems-integration/SKILL.md).
- Remotos → [network-replication](../network-replication/SKILL.md).
- Coste de ejecución → [performance-engineering](../performance-engineering/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera grafo de módulos, versión, propietario de cada mutación y trazas de fallos.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, advanced-luau y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Traza dependencias, invariantes y recursos por ámbito. Verifica inicio, transición, fallo, cierre y actualización compatible. Compara el módulo puro con su adaptador. Entrega archivos, comandos y límites de las pruebas. Consulta el [laboratorio](../advanced-luau/assets/PrismaRed/README.md) y la [matriz](../advanced-luau/assets/PrismaRed/aceptacion.csv). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [A01 · Del diseño al código](references/A01.md) — Dominio y límites, Capas y ubicación, Arquitectura evolutiva.
- [A02 · Composición, módulos y arranque](references/A02.md) — Grafo y caché, Inyección de dependencias, Disponibilidad y fallos.
- [A03 · Tipos avanzados de Luau](references/A03.md) — Contratos estructurales, Uniones y refinamiento, Genéricos y opcionales.
- [A04 · Datos, tablas y propiedad](references/A04.md) — Forma y acceso, Aliasing y congelación, Metatablas y modelos.
- [A05 · Estado y transiciones deterministas](references/A05.md) — Transición sin espera, Tiempo y simulación, Reproducción de errores.
- [A06 · Concurrencia y reentrada](references/A06.md) — Planificador, Reservas y exclusión, Eventos diferidos.
- [A07 · Ciclo de vida y memoria](references/A07.md) — Dueños, Cierre ordenado, Memoria sostenida.
- [A08 · Fallos y persistencia](references/A08.md) — Contratos de error, Reintentos y presión, Datos durables.
- [A09 · Rendimiento y estructuras](references/A09.md) — Orden de crecimiento, Asignaciones y GC, Perfilar.
- [A10 · Parallel Luau y ejecución nativa](references/A10.md) — Actors, Seguridad de hilo, Código nativo.
- [A11 · Calidad, pruebas y herramientas](references/A11.md) — Análisis, Pruebas de propiedades, Integración.
- [A12 · Actualizaciones y propiedad operativa](references/A12.md) — Versiones separadas, Entrega gradual, Documento de decisión.


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).
