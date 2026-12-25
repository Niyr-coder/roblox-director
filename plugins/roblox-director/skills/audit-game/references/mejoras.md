# De una auditoría al plan de mejoras

Al auditar, preservar los hallazgos anteriores al incorporar evidencia nueva. Cada fila revisada con estado Falta o Arreglar se convierte en una acción que conserva origen, prioridad, criterio y etapa. El estado de auditoría clasifica la observación original. El avance de la mejora se deriva por separado. Los aciertos y señales automáticas siguen en la auditoría. La vista compartida agrupa por corregir, corregido pendiente de verificación y verificado. Dentro de cada grupo ordena P0 a P3 y conserva el orden editorial en los empates.

## Conversación y responsabilidades
Ante «qué arreglo primero», presentar la primera intervención del grupo por corregir, explicar impacto, tarea bloqueante si existe y criterio de éxito. Si el diario indica blocked o waiting, resolver la dependencia o elegir otra acción independiente. Si solo quedan correcciones documentadas, presentar la verificación pendiente. El porcentaje del recorrido mide etapas aceptadas. Una etapa puede tener mejoras posteriores a su aceptación.

## Registrar una mejora
Conservar en audit-game.review.json los campos de RC3. Añadir id estable al crear la fila y criterion con un resultado observable. Para filas antiguas, el panel deriva el ID del área y título. Antes de renombrarlas copiar ese ID al campo id. Mantener las filas corregidas para conservar la historia. Una reauditoría puede actualizar prioridad y evidencia de origen conservando identidad.

Ejemplo ficticio de corrección documentada pendiente de verificación:

    [{"id":"ui-foco-01","area":"UI","status":"Arreglar","priority":"P1","title":"Foco tras cerrar mochila","source":"Backpack.client.luau · apertura y cierre","action":"Restaurar el último control visible al cerrar.","criterion":"Al cerrar con mando queda seleccionado un control visible.","fix":{"build":"rev-18","evidence":"Backpack.client.luau · función closeInventory"}}]

Usar el diario existente cuando corresponda. La tarea audit.ui-foco-01 vincula el trabajo del equipo al hallazgo. Su cierre done con build y evidence aporta evidencia de corrección si falta fix. La referencia explícita fix prevalece cuando ambas existen. Si la tarea se reabre por dependencia o revisión, el plan devuelve la mejora al grupo por corregir.

## Verificación futura
Registrar verification solo a partir de una observación autorizada, con build, evidence y result. Los resultados admitidos son conforme, discrepancia e inconcluso. Para declarar verificado, la revisión observada debe coincidir con fix.build. Una discrepancia de esa revisión reabre el arreglo. Un resultado inconcluso mantiene pendiente la verificación. Conservar resultados antiguos como antecedentes en el diario. Una nueva build de corrección exige nueva evidencia. El panel refleja los registros aportados y no ejecuta comprobaciones del juego.

## Paneles
/audit-game --write actualiza AuditoriaJuego.html y, si existe DirectorPlan con manifiesto, también Recorrido.html. El bloque Plan de mejoras comparte la misma lógica en ambos paneles. journey --write refresca la vista del recorrido desde los datos vigentes. En un juego sin DirectorPlan, el plan vive dentro de AuditoriaJuego.html y puede consultarse con journey si existe la revisión local. Las consultas sin --write devuelven JSON. Para clientes portátiles usar python director.py seguido de la operación y --root MiJuego.

## Casos pendientes
Dos auditorías consecutivas con la misma fila producen una acción. Un cambio de prioridad reordena el grupo. La corrección registrada deja de figurar entre los arreglos pendientes. Una verificación de una build anterior conserva la nueva corrección en espera. Una discrepancia vigente reabre el arreglo. Un juego sin plan de producción conserva su vista de mejoras independiente. Una consulta de lectura mantiene los archivos intactos.
