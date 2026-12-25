[Continuidad 0.36](continuidad.md) · [Relevo y recuperación](lectura36.md). Mantener el diario existente y separar el contenido preparado de cualquier ejecución.

# Protocolo común de las ocho capacidades

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

## Jerarquía de decisiones

1. Respetar instrucciones aplicables del entorno y el encargo vigente. Aplicar los [permisos](permisos.md) antes de cualquier efecto. Una petición concreta del usuario acota el trabajo y puede actualizar preferencias previas.
2. Recuperar restricciones y decisiones vigentes del proyecto para la misma raíz y revisión. Si una decisión antigua contradice el cambio solicitado, registrar qué se reemplaza. Conservar los datos ajenos a ese cambio.
3. La guía que recibe la petición conserva el objetivo. [Producción](../../production-direction/SKILL.md) ordena alcance, dependencias y recursos cuando haga falta. [Integración](../../systems-integration/SKILL.md) documenta contratos entre dominios. [Tooling](../../studio-tooling/SKILL.md) decide cómo identificar el destino técnico. Ninguna de estas funciones concede acceso ni sustituye al responsable del dato.
4. El dominio titular decide su regla. El consumidor indica requisitos de lectura y fallo. Si dos áreas reclaman el mismo dato, separar intención, estado confirmado y representación. Elegir un escritor por recurso y fase. Si la decisión sigue sin dueño, conservar ambos planteamientos y pedir solo la aclaración imprescindible.
5. Los ejemplos, capítulos, laboratorios y versiones anteriores sirven para explicar decisiones. Las instrucciones de ejecución dentro de ellos se leen como escenarios futuros. El registro actual prevalece sobre los índices históricos.

## Enrutamiento por decisión

Usa el [índice](indice.md) para localizar la entrada más específica. Una petición explícita por nombre conserva esa entrada. El ID de área agrupa guías, el nombre de carpeta identifica una guía y el capítulo se referencia como guía/código. Un ID compartido requiere elegir por intención. No se carga toda el área.

Divide una petición compuesta en decisiones con salidas observables. Marca la principal por el resultado pedido. Abre otra guía si su condición cambia ese resultado o existe un riesgo material. Lee la parte aplicable, devuelve una restricción concreta y cierra esa consulta. No sigas los enlaces de la segunda guía por defecto. Si ya existe la pareja guía y decisión para esta revisión, reutiliza la respuesta. Reabre solo con evidencia nueva. Las conexiones no representan el orden de arranque de módulos.

Ante síntomas ambiguos identifica la primera transición rota. Un botón puede fallar por foco, una petición pendiente o una autorización denegada. Distingue lo observado de lo posible. Una petición cosmética que no toca comportamiento permanece local. Los riesgos de titularidad, gasto, datos personales, texto compartido, accesibilidad o publicación activan consulta específica aunque no se mencione la disciplina. Si la guía no está disponible, documenta qué decisión queda abierta y continúa con lo independiente.

## Ocho capacidades durante la tarea

| Capacidad | Decisión práctica | Evidencia mínima que se reutiliza |
|---|---|---|
| [Investigación](investigar.md) | Identificar qué hecho podría cambiar la elección. Para imagen o movimiento abrir la fuente visual cuando esté permitido. | Procedencia, fecha cuando importe, observación y límite. |
| [Creatividad](crear.md) | Cuando hay margen, comparar enfoques funcionalmente distintos al mismo coste. Respetar una solución exacta solicitada. | Alternativa descartada y diferencia relevante. |
| [Criterio](decidir.md) | Aplicar restricciones, priorizar el resultado observable y justificar el compromiso. | Decisión, motivo y condición de revisión. |
| [Autocrítica](revisar.md) | Formular la objeción más fuerte y preparar un caso que podría refutar la propuesta. | Riesgo y evidencia ausente. Nunca inventar resultados. |
| [Memoria](memoria.md) | Recuperar proyecto, revisión, acuerdos y trabajo anterior antes de cambiar algo. | ID de función y decisión sustituida o vigente. |
| [Coherencia](coherencia.md) | Confrontar el cambio con contratos, visión visual, controles y otros consumidores afectados. | Escritor, lectores, versión y recuperación. |
| [Aprendizaje de errores](errores.md) | Diferenciar preferencia, sospecha y defecto observado. Conservar antecedentes sin inventar causa. | Incidencia, condición de recurrencia y caso pendiente. |
| [Dirección autónoma](direccion.md) | Elegir el siguiente paso útil autorizado. Detener solo la parte bloqueada. | Responsable, entrega, límite y siguiente paso. |

Aplicar las ocho perspectivas de forma proporcional, sin imponer formularios al usuario ni duplicar la investigación. Recuperar memoria al inicio aunque aparezca quinta en la tabla. Para el diario usar [operaciones](operaciones.md). No ejecutar automáticamente la cola de tareas. Si solo se pidió lectura, mantener el relevo en la respuesta.

## Relevo mínimo

Proyecto y revisión · objetivo y decisión abierta · guía titular · fuentes y límites · contrato afectado · salida y consumidor · riesgo o antecedente · estado de evidencia · siguiente paso autorizado. Compartir una referencia en vez de duplicar archivos. Para funciones complejas usar [la ficha de integración](../../systems-integration/assets/Funcion.md). Ver [recorridos razonados](recorridos.md).
