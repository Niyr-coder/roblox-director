---
name: release-engineering
description: "Roblox · CI/CD, versiones, despliegue y reversión. Plan por lugar, compatibilidad, responsable y retorno."
---
# DevOps, CI/CD & Release Engineering

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 17 · [Índice](../studio/references/indice.md)

**Entrega.** Plan por lugar, compatibilidad, responsable y retorno. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Evidencia → [automated-qa](../automated-qa/SKILL.md).
- Migración → [data-persistence](../data-persistence/SKILL.md).
- Retirada de evento → [liveops-content](../liveops-content/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera revisión, entorno, lugar, candidato y reversión.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, release-engineering y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Usa el [laboratorio](assets/PrismaPulse/README.md), [CI](scripts/ci.py), [expediente](scripts/release.py) y [matriz](assets/PrismaPulse/aceptacion.csv). Aplica [QA](../automated-qa/SKILL.md) y contrasta con [Analítica](../game-analytics/SKILL.md). Identifica qué ha sido ejecutado y qué permanece pendiente. Preparar un plan no autoriza publicar. Para cambios visuales consulta [Arte técnico](../technical-art/SKILL.md). En pruebas de motor usa [Studio](../studio/SKILL.md). Registra límites, evidencia y siguiente paso.

- [D01 · Entornos y mapa de propiedad](references/D01.md)
- [D02 · Git, Studio y Rojo](references/D02.md)
- [D03 · Construcción y artefactos](references/D03.md)
- [D04 · Integración continua](references/D04.md)
- [D05 · Permisos y cadena de suministro](references/D05.md)
- [D06 · Open Cloud y publicación por lugar](references/D06.md)
- [D07 · Configuración dinámica y apagado](references/D07.md)
- [D08 · Migraciones y servidores mixtos](references/D08.md)
- [D09 · Despliegue gradual](references/D09.md)
- [D10 · Observabilidad y guardias](references/D10.md)
- [D11 · Recuperación y continuidad](references/D11.md)
- [D12 · Cierre y mejora continua](references/D12.md)
