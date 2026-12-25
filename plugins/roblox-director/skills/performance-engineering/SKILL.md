---
name: performance-engineering
description: "Roblox · Presupuesto de CPU, memoria, renderizado y red. Presupuesto por escena y dispositivo con degradación priorizada."
---
# Performance Engineering & Optimization

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 14 · [Índice](../studio/references/indice.md)

**Entrega.** Presupuesto por escena y dispositivo con degradación priorizada. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Geometría o materiales → [technical-art](../technical-art/SKILL.md).
- Coste de agentes → [npc-intelligence](../npc-intelligence/SKILL.md).
- Ancho de banda → [network-replication](../network-replication/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera escena, hardware, población, versión y tiempos de referencia.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, performance-engineering y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Define escena, población, hardware y presupuesto. Mide una base, cambia un factor y comprueba también regresiones de experiencia y datos. Para CSV usa [el comparador](scripts/frames.py) y [el protocolo de medición](assets/README.md). Consulta el [laboratorio](../security-admin/assets/PrismaOps/README.md) y la [matriz](../security-admin/assets/PrismaOps/aceptacion.csv). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [P01 · Objetivos, presupuesto y alcance](references/P01.md) — Escenarios, Presupuesto por intervalo, Coste por unidad.
- [P02 · Diagnóstico y medición reproducible](references/P02.md) — Instrumentos, Percentiles y pausas, Atribución.
- [P03 · CPU de Luau, planificador y paralelismo](references/P03.md) — Frecuencia y eventos, Algoritmos y asignaciones, Paralelismo y nativo.
- [P04 · Memoria, cachés y ciclo de vida](references/P04.md) — Propiedad y limpieza, Cachés y retención, Presión de memoria.
- [P05 · Renderizado, geometría y materiales](references/P05.md) — Envíos de dibujo, Distancia y detalle, Texturas.
- [P06 · Iluminación, VFX, audio y feedback](references/P06.md) — Luz y sombras, Partículas y transparencias, Audio y saturación.
- [P07 · Física, ensamblajes y propiedad](references/P07.md) — Presupuesto de simulación, Colisión y consultas, Propiedad de red.
- [P08 · Streaming, carga inicial y mapas grandes](references/P08.md) — Ruta crítica, Streaming de instancias, Desplazamiento y recuperación.
- [P09 · Red, replicación e interés](references/P09.md) — Audiencia y frecuencia, Interés y canales, Coste de diagnóstico.
- [P10 · NPC, mascotas, UI y animación](references/P10.md) — IA y rutas, Inventario y texto, Animación y niveles de calidad.
- [P11 · Servicios, colas y saturación](references/P11.md) — Límites independientes, Prioridad y espera, Recuperación y capacidad.
- [P12 · Pruebas de regresión y operación continua](references/P12.md) — Comparación controlada, Prueba prolongada, Decisión y retirada.


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).
