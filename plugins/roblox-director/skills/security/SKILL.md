---
name: security
description: "Roblox · Clasificar un riesgo de seguridad en Roblox. Activos, actores y frontera de confianza."
---
# Seguridad del servidor

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 13, 37 · [Índice](../studio/references/indice.md)

**Entrega.** Activos, actores y frontera de confianza. Separar validación técnica y seguridad de personas.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Validación técnica → [security-admin](../security-admin/SKILL.md).
- Seguridad de personas → [player-safety](../player-safety/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, security y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Matriz de autoridad
Para cada interacción, inventaría origen, recurso protegido, permisos, coste de procesamiento y efecto máximo. Incluye prompts, detectores, contactos físicos y comandos de chat. Una interfaz oculta no concede ni deniega permisos.
1. Identifica al emisor mediante el Player suministrado por el servidor. Aplica límite por usuario y acción antes de operaciones caras. Libera contadores al salir.
2. Valida tipos y tamaños antes de recorrer tablas. Rechaza NaN, infinitos, cantidades no enteras, índices desconocidos y referencias externas al contenedor admitido. Obtén precio, daño, inventario y rol en servidor.
3. Comprueba estado vivo, equipo, fase, alcance y visibilidad según mecánica. Para objetos físicos críticos revisa propiedad de red y posición plausible. Evita confiar solo en Touched o en la posición de una pieza controlada por cliente.
4. Reserva el recurso sin ceder ejecución, vuelve a validar al reanudar y registra resultado por identificador cuando haya efectos repetibles. Limita el tamaño y duración del historial.
## Pruebas de contrato
Con entradas sintéticas en un módulo local, verifica tipo equivocado, cantidad fuera de rango, solicitud repetida, rol revocado y recurso ya consumido. Asegura cero mutaciones en rechazo y una sola en éxito repetido. Separa errores de red de fraude. Registra motivos agregados y revisa falsos positivos antes de sancionar.

## Referencias de Roblox
- [scripting/security/client-server-boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary)
- [scripting/security/network-ownership](https://create.roblox.com/docs/scripting/security/network-ownership)
- [scripting/events/remote](https://create.roblox.com/docs/scripting/events/remote)
