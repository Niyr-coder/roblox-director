# Elegir y corregir desde el panel

En AuditoriaJuego.html o DirectorPlan/Recorrido.html, abre Plan de mejoras y pulsa **Abordar esta mejora** junto a la intervención elegida. Conserva la prioridad editorial. Las tareas en espera o bloqueadas muestran su estado del diario y requieren resolver la dependencia antes de abordar el arreglo.

1. **Delimitar.** Leer la fuente y registrar qué síntoma se pretende corregir y qué comportamiento se conserva.
2. **Preparar.** El área del hallazgo determina el especialista inicial. Usar la orientación de esa disciplina y anotar la decisión concreta. Para titularidad compartida, acordar un escritor en la ficha de integración.
3. **Aplicar.** Usar Preparar encargo para el especialista y pasar el contexto al asistente que tiene el proyecto. Con autorización de edición, realizar el cambio y registrar los archivos afectados. El panel local sirve de guía y relevo.
4. **Registrar.** Indicar la revisión corregida y evidencia localizable. Elegir el audit-game.review.json de la misma raíz. Los navegadores con escritura local compatible permiten guardarlo directamente. La alternativa genera una copia completa que se coloca en el proyecto. Refrescar /audit-game con escritura para materializar el estado en ambos paneles.

La selección y las notas intermedias se guardan en el almacenamiento local del navegador cuando esté disponible. Para continuar entre equipos, compartir el encargo y el archivo de revisión vigente mediante los mecanismos autorizados del proyecto. La coincidencia de área, título, acción, fuente y revisión protege frente a cambios conocidos. Usar un solo editor del archivo a la vez. Si la ficha cambió, regenerar el panel y conciliar las decisiones. Las correcciones anteriores y sus verificaciones se conservan en fixHistory y verificationHistory cuando se registra otra corrección.

Al detectar otra incidencia se conserva su ID propio. Guardar la corrección deja la verificación pendiente. Si una tarea asociada en el diario sigue marcada review, el responsable debe conciliar y actualizar la tarea antes de que el panel acepte el nuevo estado.

Casos preparados para futura verificación: elegir una prioridad menor de forma deliberada, retomar notas, cambiar de hallazgo sin perder avances, abrir un archivo de otro hallazgo, encontrar una revisión obsoleta, cancelar el selector, usar descarga en navegador incompatible y registrar una nueva corrección tras una discrepancia.

## Continuar en otro cliente · RC6

Para conservar el paso activo y sus notas en el proyecto, usar **Guardar avance y preparar relevo** y seleccionar audit-game.review.json de la raíz correcta. La alternativa por descarga genera una revisión completa que debe colocarse en la misma raíz. Este guardado conserva prioridad y estado de corrección. La tarea sigue abierta.

Al recibir «continúa» en un juego con mejoras, recuperar la selección explícita del usuario. A falta de selección, consultar la vista journey y tomar el relevo vigente más reciente entre las mejoras abordables. El campo handoff incluye especialista, paso de 0 a 3, notas, fecha de guardado, fuente, acción y criterio de la revisión. Comparar esos tres últimos datos con el hallazgo actual antes de reutilizar las notas. Una tarea bloqueada conserva el relevo y espera a su dependencia. Si el encargo continúa desde otra máquina se necesita la misma revisión del archivo.

Comunicar el hallazgo y el paso que se retoma. Con autorización para aplicar el cambio, trabajar en los archivos del juego, documentar la revisión y dejar la verificación pendiente. Al guardar la corrección, el panel conserva las notas en repairSteps y retira el relevo activo. Las instantáneas HTML se actualizan al regenerar el panel.

Casos preparados: pasar de navegador con almacenamiento vacío a una revisión compartida, detectar un relevo cambiado desde otra ventana, conservar notas al cambiar de hallazgo y evitar reutilizar un paso si cambió el criterio. Sin ejecutar.
