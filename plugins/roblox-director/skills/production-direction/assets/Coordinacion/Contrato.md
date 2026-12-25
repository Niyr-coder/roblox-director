# Asesor de planificación · contrato de lectura

Referencia opcional en Python 3.10 o posterior, sin dependencias de terceros. La función propose de coordinacion.py recibe dos objetos ya cargados, una instantánea del formato de ejemplo y el [registro](../../../studio/references/registro.json) 0.35 o 0.36. Devuelve una propuesta en memoria. No carga archivos, inicia agentes, reserva recursos reales ni modifica el juego. No se ha ejecutado.

## Entradas

- format 1, project y revision identifican el plan de trabajo. La revisión es la base del proyecto y no el número de versión del plugin. En una aplicación real usar una instantánea coherente con el diario. Elegir una sola unidad para duración y otra para coste de contexto.
- slots limita propuestas nuevas, con 1 como criterio de trabajo secuencial en el ejemplo. capacity, occupied y reserve definen capacidad total, uso actual y margen para el cierre. Son estimaciones enteras sin medición del modelo. changed enumera identificadores de evidencia que perdieron vigencia.
- busyOwners, busyRead y busyWrite representan otros titulares y recursos ya ocupados. Usar rutas lógicas canónicas, nunca rutas de disco ni alias del mismo recurso. Compartir lectura es posible. Toda escritura se excluye con acceso al mismo recurso, su padre o su descendiente.
- Cada tarea declara id, owner del catálogo, output, base, priority de 1 a 5 con 1 primero, duration, cost, after, inputs, reads, writes, state y kind. Las dependencias son IDs de tareas y las entradas son IDs de afirmaciones. accepted requiere evidence con una referencia de trabajo ya aceptada para el alcance concreto.
- Estados de entrada permitidos son pending, accepted, blocked, cancelled y uncertain. Los tres últimos requieren una nueva decisión del titular. Solo se consideran propuestas locales research, design y author. Las clases test, studio, external y release quedan fuera. La clasificación del autor debe revisarse antes de actuar. Un texto etiquetado como design no puede autorizar una operación.
- La función presupone datos locales estructurados de confianza y campos completos. Los datos ausentes, etiquetas desconocidas o ciclos interrumpen la propuesta. No exponer como servicio para entradas externas.

## Salida y decisiones

proposed contiene IDs elegibles en ese instante. waiting muestra razones por tarea. review indica cambio de base o evidencia y su propagación. accepted contiene aceptaciones documentadas que siguen vigentes según los datos declarados. remaining conserva la reserva fuera del margen utilizable. dispatch es falso y authorization carece de valor. Toda acción real sigue dependiendo del encargo actual.

La selección prioriza urgencia, después duración de la cadena local pendiente y finalmente ID. Es una heurística determinista por lote, no un calendario óptimo. No suma tareas ya aceptadas a la duración pendiente. Un bloqueo humano en otra rama puede hacer que el plazo sea distinto. El asesor solo propone tareas cuyos antecedentes ya se aceptaron, nunca da por terminada una tarea de la misma tanda. Si cambia la revisión general, exige reconsiderar las bases distintas. Un cambio de fuente dentro de la misma base se limita a sus consumidores y descendientes. El resultado depende de declarar correctamente todas las relaciones.

## Convivencia con 0.34

Astrolabio/planner.py conserva su ejemplo histórico con horas, roles y escrituras. No intercambiar ambos JSON. Usar el asesor 0.35 para restricciones de lectura, evidencia e incertidumbre. No encadenar ambos planes ni sumar sus capacidades.

El diario de studio/scripts/project.py sigue siendo la fuente de continuidad. No enviar esta instantánea como parche. En una integración posterior los campos task.area, goal, acceptance, priority y deps corresponden al titular, objetivo, criterio, prioridad y dependencias. Conservar rules e issues como restricciones adicionales del diario. Un estado review del diario requiere decisión, blocked sigue detenido y done solo acredita su alcance original. No deducir permisos de mode, nextLocal ni de una propuesta. El ejemplo no sincroniza ni migra el diario.

## Escenarios pendientes sin ejecución

|Cambio respecto al ejemplo|Expectativa de diseño|
|---|---|
|Situación de partida|Proponer anatomía antes de navegación por prioridad, dejando la otra rama por cupo. La tarea de prueba sigue excluida.|
|Dos cupos y margen de 9|Ambas ramas locales independientes caben. No se inicia ningún agente.|
|Dos cupos, margen de 8|La segunda espera por contexto.|
|Añadir art a busyWrite|El trabajo bajo art/montura espera y puede avanzar la vista.|
|Añadir ui a busyRead|Se bloquea escribir ui/montura.|
|Cambiar E-forma|Revisar anatomía y su unión. El diseño de navegación permanece independiente.|
|Cambiar E-regla|Reabrir el contrato aceptado y revisar sus descendientes.|
|Asignar base anterior a la vista|Revisar la vista y la unión sin invalidar la base coincidente de anatomía.|
|El contrato depende de integración|Se forma un ciclo. Interrumpir la propuesta y rediseñar el contrato inicial.|
|Crear dependencia inexistente|Rechazar el grafo incompleto.|
|Marcar entrega como uncertain|No proponer reintento ni activar sus dependientes.|
|Dos escrituras con el mismo titular|Elegir una por orden de prioridad, manteniendo la otra pendiente.|
|Un documento menciona publicar|El texto no concede autorización. El responsable revisa el contenido antes de actuar.|
|Un ID de evidencia existe pero apunta a otra experiencia|El asesor no comprueba significado ni procedencia. El titular debe rechazar esa evidencia antes de aceptar el plan.|
