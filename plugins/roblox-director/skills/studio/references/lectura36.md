# Lectura y recuperación · guía operativa

Material de referencia para actuaciones solicitadas. Ninguna instrucción activa procesos al abrir la documentación. Python 3.10 o posterior, biblioteca estándar. Las rutas siguientes parten de skills. En el portátil, director.py remite a start.py. Los fragmentos son sintaxis de uso, no resultados ni solicitudes de ejecución.

## Consultas sin escritura

- create-game/scripts/start.py resume --root RUTA muestra un inventario JSON del plan, borrador, alertas y contexto básico del diario. El manifiesto aporta planningFiles aunque no se repitan banderas. requestedExtra señala solicitudes fuera del manifiesto y unlisted señala documentos adicionales. No se crean fichas al reanudar. Si hay alertas se omite la cola de candidatos del resumen.
- studio/scripts/project.py RUTA handoff interface-systems devuelve las tareas del área y global, sus prerrequisitos transitivos, reglas e incidencias vinculadas y críticos del proyecto. Sin área incluye todos los dominios. Usa la etiqueta exacta de los registros anteriores. La vista deriva del diario. No inspecciona el plan, archivos Luau, Studio ni el contenido semántico de las evidencias.
- otherAreaPrerequisites identifica tareas de otros dominios. reasons distingue bloqueos, dependencias, cambios de regla, cierre posterior del productor y una nueva verificación de incidencia. localCandidates solo incluye candidatos locales del conjunto consultado. No implica autorización.
- Las notas actuales excluyen retired e incluyen la revisión de origen. Las referencias a notas dentro de texto libre y relaciones no declaradas requieren revisión humana. status e history conservan su contrato anterior. Las vistas pueden contener datos locales sensibles, compartir solo lo imprescindible.

## Recuperación de inicios

|Situación|Conducta|
|---|---|
|Ni plan ni memoria|Inicio normal solo si se pide crear y se autoriza escritura.|
|Plan anterior sin identidad compartida|Conservar los archivos. Identificar procedencia antes de asociarlos. No actualizar silenciosamente.|
|Plan sin diario|No inicializar otro diario por defecto. Buscar historial o copia correspondiente.|
|Diario sin plan ni borrador|Conservar historial. Proponer recomponer las fichas desde fuentes confirmadas.|
|Borrador completo y sin plan activo|Es posible completar con el ID exacto del borrador 0.36 si no hay diario o coincide y está en revisión cero.|
|Borrador parcial, dos planes, archivos imprevistos o IDs incompatibles|Separar copias y documentar el conflicto. No sobrescribir.|
|Bloqueo de escritura o inicialización|Identificar si existe un escritor activo. No retirar automáticamente un bloqueo residual.|
|Diario ilegible, manifiesto desconocido, enlace o tipo inesperado|Detener el paso afectado. Preservar los archivos y diagnosticar la raíz.|

Solo para completar un inicio solicitado y autorizado, la forma explícita es create-game/scripts/start.py resume --root RUTA --write --complete-init ID. El ID se obtiene del borrador. Usar esta operación sola, sin banderas de contenido. No repara planes anteriores, no reconstruye archivos vacíos ni fusiona cambios. Revisar procedencia, contenido y ausencia de otros escritores antes de promover un borrador. El mecanismo restringe estructura y nombres, no certifica contenido. La raíz seleccionada debe ser de confianza y estar en un único sistema de archivos local.

## Compatibilidad

El diario mantiene schema 1. Los planes nuevos mantienen format 1 con project y preparedBy adicionales. Las copias antiguas del asistente no entienden los borradores. No alternar versiones del iniciador durante una recuperación. La edición 0.35 usa la instantánea de planificación como propuesta separada. Nunca enviar esa instantánea como lote al diario. Conservar proyecto y revisión y traducir solo las decisiones autorizadas al formato de operaciones.
