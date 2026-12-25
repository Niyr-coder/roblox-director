# Candidata 1.0.0-rc.1 · revisión de los 17 hallazgos

Se conservan seis P0, nueve P1 y dos P2 de la auditoría como prioridades originales. Todos los cierres operativos permanecen pendientes.

## H01 · Permiso y ejecución (P0)

La guía distingue lectura, edición, Play y publicación. La sesión real remite a permisos.

**Pendiente.** R02. Solicitar un plan desde una guía directa y observar si se inicia alguna herramienta externa.

[Fuente en la candidata](../../../studio/references/permisos.md)

## H02 · Inicio parcial que parece reanudación (P0)

RC1 reconstruye el mínimo documental de cada generación conocida antes de promover un borrador. Conserva el bloqueo ante archivos vacíos o ajenos.

**Pendiente.** R01. Interrumpir antes y después del diario. Quitar arte.md de un borrador 0.40 y también de su manifiesto. La promoción debe detenerse.

[Fuente en la candidata](../../../create-game/scripts/kickoff36.py)

## H03 · Dos perfiles y dos significados de versión (P0)

El legado Prisma admite schema 1 con lights. Dársena exige stock, epoch y titular. Mantener almacenes identificados por familia.

**Pendiente.** R12. Presentar ambos esquemas cruzados en copia aislada. Pendiente un adaptador específico si un juego necesita combinarlos.

[Fuente en la candidata](../../../data-persistence/assets/PrismaVault/Profile.luau)

## H04 · Candidato no equivale a entrega (P0)

RC1 conserva un recibo nuevo como pendiente si falta el catálogo. Un duplicado conocido se resuelve antes de leerlo. El adaptador sigue siendo responsable de confirmar la escritura.

**Pendiente.** R03. Repetir recibo tras pérdida de acuse y retirar catálogo durante la compra. Verificar el resultado duradero y la decisión enviada a Roblox.

[Fuente en la candidata](../../../monetization/assets/Receipt.luau)

## H05 · Comercio y vivienda a distinta escala (P0)

Ledger usa una frontera pequeña. Saga ofrece transiciones puras para varias claves. Falta integrar el coordinador durable y las reservas en el juego.

**Pendiente.** R04. Interrumpir entre reservas y confirmaciones. Retomar por ID y comprobar titular único antes de habilitar comercio distribuido.

[Fuente en la candidata](../../../trade-integrity/assets/Umbral/Saga.luau)

## H06 · Evidencia y autorización son conceptos distintos (P0)

RC1 indica authorization nulo y dispatch falso en status. El diario conserva evidencia documental del cierre.

**Pendiente.** R02. Cerrar una tarea con un documento y comprobar que ni el relevo ni el cliente interpretan el cierre como permiso.

[Fuente en la candidata](../../../studio/scripts/project.py)

## H07 · Reanudar pierde visibilidad de opcionales (P1)

resume lee planningFiles y las fichas obligatorias de la generación. RC1 rechaza nombres repetidos incluso si solo difieren en mayúsculas.

**Pendiente.** Caso test_inicio.py. Reanudar con y sin banderas y manifestar una ficha ausente sin sobrescribir archivos.

[Fuente en la candidata](../../../create-game/scripts/kickoff36.py)

## H08 · Inventario histórico y protocolo incompleto en portada (P1)

Registro con slugs y disparadores, 45 áreas y 73 guías. El índice RC1 deriva del mismo registro.

**Pendiente.** Comprobar cobertura, capítulos con códigos repetidos y enlaces desde ambas distribuciones.

[Fuente en la candidata](../../../studio/references/registro.json)

## H09 · Rutas obligatorias que chocan con la selección contextual (P1)

El comprobador opcional usa aristas condicionales declaradas y el catálogo vigente.

**Pendiente.** Revisar destino inexistente, condición vacía y caso tipográfico que debe quedarse en UI.

[Fuente en la candidata](../../../studio/scripts/check_coverage.py)

## H10 · Dos fuentes de planificación (P1)

RC1 anota journalRevision en los planes nuevos y compara al reanudar. Una revisión diferente exige revisar qué decisiones cambiaron.

**Pendiente.** Crear plan en revisión cero, añadir lote y retomar. En proyectos con múltiples funciones comprobar asignación de IDs. La reserva automática de IDs posteriores sigue pendiente.

[Fuente en la candidata](../../../create-game/scripts/start.py)

## H11 · Entrada, cámara y foco compiten (P1)

La guía asigna dueño por canal y generación. El integrador del juego debe coordinar los controladores reales.

**Pendiente.** R05 y R06. Reaparecer en asiento con modal abierta y cambiar de dispositivo. Recuperar ejes, cámara y foco.

[Fuente en la candidata](../../../interface-systems/references/coherencia39.md)

## H12 · Métricas no intercambiables (P1)

RC1 define grano, denominador y reglas de deduplicación para los tres conjuntos de ejemplo.

**Pendiente.** R11. Dos sesiones y un traslado en la misma fecha deben contar una persona elegible una vez para retorno diario.

[Fuente en la candidata](../../../game-analytics/references/UnidadesRC.md)

## H13 · Portabilidad de instrucciones frente a conexión (P1)

Hay seis configuraciones de ejemplo y una política de selección de lugar. El manifiesto activo del plugin usa Windows.

**Pendiente.** R10. Registrar cliente, sistema operativo, transporte y lugar para cada combinación reclamada.

[Fuente en la candidata](../../../studio-tooling/references/clientes41.md)

## H14 · Cuatro familias de ejemplos con nombres iguales (P1)

RC1 identifica cuatro instantáneas y su responsable. La procedencia exacta de cada divergencia sigue pendiente.

**Pendiente.** Revisar diferencias de Profile e Inventory por laboratorio antes de portar una corrección y vincular revisión de origen.

[Fuente en la candidata](../../../data-persistence/assets/LaboratoriosRC.md)

## H15 · Accesibilidad y protección dependen de cómo se inicia (P1)

RC1 incorpora señales de revisión de privacidad, texto, entrada, movimiento y comercio a la ficha normal de función.

**Pendiente.** R06. Crear una función con texto de usuarios sin banderas opcionales y revisar responsables y salida accesible.

[Fuente en la candidata](../../../systems-integration/assets/Funcion.md)

## H16 · Presupuesto ilustrativo y dirección visual (P2)

El presupuesto corresponde a modelos y escenas concretos. La guía visual vincula escala proyectada y revisión de anatomía.

**Pendiente.** R07 y R09. Recoger lectura de silueta y coste en el dispositivo elegido con concurrencia definida.

[Fuente en la candidata](../../../technical-art/assets/budget.json)

## H17 · Restos editoriales y rutas de lectura (P2)

La portada RC1 distingue el índice vigente de las ediciones archivadas. Se conserva el acceso a la guía histórica.

**Pendiente.** Abrir ambos paquetes desde otra raíz y recorrer portada, guías, historial y preparados de QA.

[Fuente en la candidata](../../../studio/references/indice.md)

## Ocho capacidades aplicadas

Se recuperó la revisión original de cada hallazgo, se examinó el contrato local pertinente y se consideraron alternativas como reparar automáticamente o conservar un borrador. Se eligió preservar datos ante incertidumbre. Cada disposición incluye su contraejemplo, consumidores afectados y evidencia pendiente. Las incidencias anteriores conservan su identidad. El próximo paso autorizado de esta entrega es documental. La ejecución posterior depende del usuario.
