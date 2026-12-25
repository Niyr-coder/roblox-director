---
name: data
description: "Roblox · Orientar una petición de guardado o recuperación. Alcance y titular del dato."
---
# Datos y recuperación

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 11 · [Índice](../studio/references/indice.md)

**Entrega.** Alcance y titular del dato. Entrada para guardado y recuperación. Un único esquema vigente por juego.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Esquema → [data-persistence](../data-persistence/SKILL.md).
- Disputa de propiedad → [trade-integrity](../trade-integrity/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, data y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Contrato
Define clave estable por UserId, versión de esquema, revisión, monedas enteras, inventario por ID y operaciones ya aplicadas. Separa datos persistentes de efectos visuales y caché. Para cada campo define valor inicial, límites, migración y propietario. Solo una lectura válida sin registro permite crear un perfil nuevo. Ante error de carga bloquea gasto y guardado del perfil hasta reconciliar.
## Escritura
Usa pcall, reintentos limitados con espera creciente y variación, presupuesto de solicitudes y cola por perfil. En UpdateAsync comprueba versión, propietario de sesión y operación previa. Su transformación puede repetirse, por ello no esperes, envíes eventos ni concedas efectos externos dentro. Si implementas arrendamiento de sesión, usa token único, renovación y caducidad. Un servidor antiguo debe rechazar una escritura tras perder el token.
## Recuperación
Escalona autoguardado y conserva la marca de cambios si hubo otra edición mientras se guardaba. Coordina PlayerRemoving y BindToClose para no competir. No dependas del cierre para el único guardado. Antes de migrar, conserva versión anterior y prueba restauración aislada. Ejemplo v1 a v2, transformar lista de objetos en cantidades por ID conservando duplicados. Repetir v2 no debe volver a sumar.
## Pruebas
Usa una experiencia de pruebas separada. Simula lectura fallida, conflicto entre dos servidores, respuesta perdida tras escritura, desconexión y versión futura desconocida. Compara inventario y revisión antes y después. Nunca restaures una versión completa sobre compras posteriores sin conciliarlas.

## Referencias de Roblox
- [cloud-services/data-stores](https://create.roblox.com/docs/cloud-services/data-stores)
- [cloud-services/data-stores/versioning-listing-and-caching](https://create.roblox.com/docs/cloud-services/data-stores/versioning-listing-and-caching)
- [studio/testing-modes](https://create.roblox.com/docs/studio/testing-modes)
