---
name: automated-qa
description: "Roblox · Infraestructura de pruebas y regresiones. Plan de casos por riesgo, datos aislados y evidencia pendiente."
---
# Automated QA & Testing Infrastructure

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 15 · [Índice](../studio/references/indice.md)

**Entrega.** Plan de casos por riesgo, datos aislados y evidencia pendiente. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Condición de salida → [release-engineering](../release-engineering/SKILL.md).
- Entorno studio → [studio-tooling](../studio-tooling/SKILL.md).
- Contrato entre sistemas → [systems-integration](../systems-integration/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera versión, semilla, entorno y resultado observado.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, automated-qa y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Define el fallo observable, reproduce con semilla, comprueba el candidato y separa el resultado local de la aceptación en Studio. Consulta el [laboratorio](../automated-qa/assets/PrismaLab/README.md) y la [matriz](../automated-qa/assets/PrismaLab/aceptacion.csv). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [Q01 · Riesgo, alcance y criterios](references/Q01.md) — Contrato observable, Prioridad y dueño, Matriz de cobertura.
- [Q02 · Unitarias, tipos y contratos](references/Q02.md) — Separación de reglas, Particiones y bordes, Análisis y construcción.
- [Q03 · Propiedades, semillas y mutaciones](references/Q03.md) — Invariantes, Secuencias reproducibles, Prueba de mutación.
- [Q04 · Integración y dobles del motor](references/Q04.md) — Dobles explícitos, Contratos cruzados, Montaje y desmontaje.
- [Q05 · Partida completa y automatización con Studio](references/Q05.md) — Selección del entorno, Orquestación, Resultado verificable.
- [Q06 · Multijugador, orden y reconexión](references/Q06.md) — Actores y visibilidad, Condiciones de red, Streaming e interés.
- [Q07 · Persistencia, economía y permisos](references/Q07.md) — Escritores, Concesiones y compras, Personal y revocación.
- [Q08 · Regresión visual, navegación y accesibilidad](references/Q08.md) — Línea base, Estados y navegación, Accesibilidad.
- [Q09 · Animación, efectos y sincronización](references/Q09.md) — Línea temporal, Interrupción, Calidad perceptual.
- [Q10 · Escala, carga y sesiones prolongadas](references/Q10.md) — Modelo de carga, Trabajo en vuelo, Sesión prolongada.
- [Q11 · Integración continua y evidencia](references/Q11.md) — Ejecución reproducible, Informes, Pruebas intermitentes.
- [Q12 · Lanzamiento, retirada y aprendizaje](references/Q12.md) — Candidato de entrega, Despliegue y retirada, Cierre de incidente.

## Escenarios para ejecución solo si se solicita expresamente
Consulta el [flujo de Blender](../content-pipeline/assets/README.md) y el [ejecutor de pruebas](../automated-qa/scripts/run.py).
