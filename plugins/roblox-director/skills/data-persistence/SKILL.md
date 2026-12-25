---
name: data-persistence
description: "Roblox · Guardado, DataStore, migración y recuperación. Esquema, escritor exclusivo, revisión y política de recuperación."
---
# Data Architecture & Persistence

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 11 · [Índice](../studio/references/indice.md)

**Entrega.** Esquema, escritor exclusivo, revisión y política de recuperación. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Relevo → [session-routing](../session-routing/SKILL.md).
- Operación económica → [trade-integrity](../trade-integrity/SKILL.md).
- Datos personales → [player-safety](../player-safety/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera esquema, versión, límites, incidencias y propietario de sesión.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, data-persistence y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Define datos por duración y propietario. Documenta las transiciones, límites, migración y recuperación. Prueba la escritura repetida y el cierre. Consulta el [laboratorio](../data-persistence/assets/PrismaVault/README.md) y sus [pruebas](../data-persistence/assets/PrismaVault/test.luau). Para trabajar en Studio aplica [MCP](../studio/SKILL.md). Mantén la arquitectura existente salvo evidencia que justifique cambiarla. No sustituyas el proyecto por el ejemplo.

- [D01 · Mapa de datos y contratos](references/D01.md) — Autoridad y duración, Claves y agregados, Escala del universo.
- [D02 · Esquema, validación y serialización](references/D02.md) — Formato canónico, Presupuesto de tamaño, Datos dañados.
- [D03 · Carga y estados de sesión](references/D03.md) — Arranque, Ausencia frente a error, Caché y lectura fresca.
- [D04 · Sesiones exclusivas y relevo](references/D04.md) — Arrendamiento, Escritor obsoleto, Ventanas de fallo.
- [D05 · Actualizaciones condicionales](references/D05.md) — Transición repetible, Revisión y metadatos, Operaciones incompatibles.
- [D06 · Idempotencia y resultados inciertos](references/D06.md) — Identidad de operación, Respuesta ambigua, Productos y recibos.
- [D07 · Autoguardado, salida y apagado](references/D07.md) — Clasificación por valor, Cambios simultáneos, Cierre coordinado.
- [D08 · Presupuestos y carga sostenida](references/D08.md) — Demanda, Control de presión, Claves calientes.
- [D09 · Migración y versiones compatibles](references/D09.md) — Cambios de forma, Despliegue, Catálogo retirado.
- [D10 · Copias, restauración y soporte](references/D10.md) — Versiones y instantáneas, Restauración selectiva, Privacidad y acceso.
- [D11 · Coordinación entre servidores](references/D11.md) — Datos temporales, Mensajería y repetición, Varias claves.
- [D12 · Observabilidad y autorización de entrega](references/D12.md) — Indicadores, Pruebas negativas, Entrega gradual.


[Contrato de los ejemplos de esta edición](assets/LaboratoriosRC.md)
