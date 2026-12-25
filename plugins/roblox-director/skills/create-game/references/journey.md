# Guided Journey y auditoría del proyecto

Al iniciar o retomar, devuelve etapa, decisiones vigentes, pendientes y siguiente paso. Usa las respuestas anteriores. Para un proyecto nuevo autorizado con escritura, /create-game prepara DirectorPlan/Recorrido.html al terminar el alta. El panel funciona en el navegador local. Tras escribir decisiones en el diario, actualiza el panel dentro del alcance de escritura acordado. Si el contexto es solo lectura, entrega la síntesis en la conversación. En un proyecto existente conserva las tareas previas y vincula las nuevas referencias solo cuando se pida planificar o registrar decisiones.

## Operaciones con el planificador
Desde la edición portátil usa director.py. Desde el plugin usa create-game/scripts/start.py con los mismos argumentos.

    python director.py journey --root MiJuego --write
    python director.py journey --root MiJuego
    python director.py audit --root MiJuego

La primera operación genera o refresca el HTML del proyecto existente. Las otras devuelven un informe JSON en lectura. Los nombres de carpeta son ejemplos. Una instantánea previa conserva la revisión visible hasta actualizarla. Guardar el panel en un repositorio compartido expone las decisiones que contiene. Elegir el alcance de distribución según el proyecto.

## Cómo progresa la conversación
|Etapa e ID del diario|Pregunta que cambia la decisión|Evidencia de aceptación|
|---|---|---|
|journey.vision|¿Qué hará el jugador y quién quiere hacerlo?|Brief acordado con público y acción|
|journey.concepto|¿Qué oportunidad elegimos y qué alternativa descartamos?|Comparables fechados y elección razonada|
|journey.diseno|¿Cómo se entiende la primera vuelta a tamaño de juego?|GDD y biblia visual con criterio de lectura|
|journey.arquitectura|¿Quién confirma el resultado tras reconectar?|Ficha de contrato y recuperación|
|journey.produccion|¿Qué recorrido está implementado y qué falta integrar?|Artefactos vinculados a su revisión|
|journey.calidad|¿Qué riesgos permanecen abiertos y quién los asume?|Expediente con evidencia disponible y pendientes|
|journey.lanzamiento|¿Qué versión llegó al destino acordado?|Referencia de salida observada y revisión|
|journey.operacion|¿Qué pasó tras el lanzamiento y qué actualización sigue?|Decisión de mantenimiento y condiciones de retirada|

Para registrar un hito usa una tarea ordinaria del diario con el ID estable de la tabla. Asigna area al titular, goal al siguiente resultado concreto, acceptance al criterio acordado y deps a tareas ya registradas. Añade rules e issues aplicables. Usa mode external para el hito de lanzamiento. Vincula trabajos existentes mediante deps. No inventes cierres retrospectivos al importar un proyecto. Cuando haya evidencia y el alcance permita actualizar memoria, usa done con build y evidence. El cierre de calidad refleja el criterio realmente acordado. El cierre de lanzamiento requiere evidencia de salida real. Una prueba pendiente o publicación futura conserva su estado. Si una regla vinculada cambia, el diario puede devolver review y el panel reabre el hito. Para un nuevo ciclo, conservar los hitos iniciales como historia y gestionar la siguiente actualización con tareas propias vinculadas al diario.

## Auditoría documental
Lee el manifiesto y la proyección del diario. Identifica archivos esperados ausentes o vacíos, diferencias de proyecto, revisiones distintas, borradores pendientes, bloqueos de escritura, incidencias críticas, revisiones de hitos y cierres fuera de orden. Conserva por separado las preguntas originales del brief. La revisión de origen puede diferir después de un cambio normal. Conciliar solo las decisiones afectadas. Un archivo ilegible o un formato desconocido requiere intervención local. Los resultados reflejan lo registrado. Rendimiento, calidad visual, funcionamiento de Studio y verificación de evidencias externas pertenecen al expediente de pruebas del usuario.

## Ocho capacidades durante el recorrido
Recuperar raíz y revisión. Investigar el dato que falta. Comparar alternativas si hay libertad. Registrar el criterio elegido como regla. Formular la observación que podría invalidarlo. Relacionar tareas con reglas, dependencias y consumidores. Vincular incidencias previas y sus casos de regresión. Elegir la siguiente acción permitida. Frente a una incidencia crítica priorizar su triaje y continuar con tareas independientes cuando proceda.

## Casos preparados sin ejecución
1. Inicio sin tareas de etapa. Esperado: ocho etapas visibles y visión pendiente.
2. Cierre del primer hito con evidencia. Esperado: progreso 1/8 y concepto como siguiente.
3. Cambio posterior de regla vinculada. Esperado: review y retorno al primer hito afectado.
4. Plan y diario distintos. Esperado: alerta y exclusión de decisiones del diario ajeno.
5. Auditoría de solo lectura. Esperado: JSON y archivos intactos.
6. Archivo Recorrido.html ajeno. Esperado: conservarlo y comunicar la colisión.
7. Falta evidencia del lanzamiento. Esperado: permanece pendiente aunque exista el roadmap.


Para convertir los hallazgos en trabajo priorizado, documentar la corrección y mostrar su verificación sigue [el plan de mejoras](../../audit-game/references/mejoras.md). Al auditar con escritura, ambos paneles del proyecto se actualizan.


Para seleccionar una mejora desde el panel, preparar el encargo y registrar su corrección sigue el [recorrido de corrección](../../audit-game/references/taller.md).

## Continuar en otro cliente · RC6

Para conservar el paso activo y sus notas en el proyecto, usar **Guardar avance y preparar relevo** y seleccionar audit-game.review.json de la raíz correcta. La alternativa por descarga genera una revisión completa que debe colocarse en la misma raíz. Este guardado conserva prioridad y estado de corrección. La tarea sigue abierta.

Al recibir «continúa» en un juego con mejoras, recuperar la selección explícita del usuario. A falta de selección, consultar la vista journey y tomar el relevo vigente más reciente entre las mejoras abordables. El campo handoff incluye especialista, paso de 0 a 3, notas, fecha de guardado, fuente, acción y criterio de la revisión. Comparar esos tres últimos datos con el hallazgo actual antes de reutilizar las notas. Una tarea bloqueada conserva el relevo y espera a su dependencia. Si el encargo continúa desde otra máquina se necesita la misma revisión del archivo.

Comunicar el hallazgo y el paso que se retoma. Con autorización para aplicar el cambio, trabajar en los archivos del juego, documentar la revisión y dejar la verificación pendiente. Al guardar la corrección, el panel conserva las notas en repairSteps y retira el relevo activo. Las instantáneas HTML se actualizan al regenerar el panel.

Casos preparados: pasar de navegador con almacenamiento vacío a una revisión compartida, detectar un relevo cambiado desde otra ventana, conservar notas al cambiar de hallazgo y evitar reutilizar un paso si cambió el criterio. Sin ejecutar.


Al acabar la corrección el usuario puede [revisar, verificar o reabrir desde el panel](../../audit-game/references/revision-manual.md) y elegir la siguiente mejora.


Para interpretar progreso, historial y orden de mejoras consulta [criterios del panel](../../audit-game/references/progreso.md).


[Elegir la recomendación y consultar los desbloqueos](../../audit-game/references/desbloqueos.md).
