# Elegir la recomendación y seguir después de verificar

En Siguiente mejora recomendada pulsa Corregir la recomendada para abrir su recorrido, o Verificar la recomendada para revisar la evidencia de la versión corregida. Guarda el relevo si quieres que «continúa» retome esa corrección.

En cada tarjeta, Dependen de esta mejora enlaza sus consumidores directos. Se muestran también los que tienen otros requisitos, los ya verificados y los que dependen del cierre de una tarea del diario. El recuento de desbloqueo inmediato considera únicamente las acciones que podrían quedar elegibles tras confirmar la mejora. Los dependientes transitivos se pueden recorrer siguiendo sus enlaces.

Al elegir un resultado manual, el formulario proyecta la lista posterior de acciones elegibles y vuelve a priorizarla. Un requisito verificado puede habilitar una corrección o su revisión manual. La prioridad P0–P3 prevalece sobre número de desbloqueos directos. El selector permite guardar el siguiente encargo de corrección en la misma operación; si conviene una verificación, queda indicada como siguiente revisión y se puede abrir desde el panel regenerado. Se conserva la elección voluntaria de otra mejora.

Al guardar, la decisión incluye los títulos que pasaron de bloqueados por dependencias a disponibles y la recomendación calculada en ese momento. Después de regenerar, la tarjeta muestra ese resultado histórico y la cabecera presenta la recomendación vigente. El cálculo usa el diario de la instantánea del panel. Si cambia el diario o el plan, actualizar el panel antes de decidir. La descarga alternativa requiere colocar la revisión descargada en la raíz del juego.

Ejemplo preparado: derecho-pet bloquea equipar-pet y vender-pet. Si vender-pet también requiere comercio y este sigue pendiente, verificar derecho-pet desbloquea equipar-pet. Si además hay otra mejora P0 disponible, el sistema puede recomendarla antes del equipamiento P1. Reabrir derecho-pet vuelve a exigir su verificación a los consumidores pendientes.

Casos pendientes: recomendación de corregir y de verificar; dependencia satisfecha sin otras barreras; requisito múltiple; bloqueo externo del diario; reapertura; cambio concurrente en el plan; ausencia de sucesores; selección manual de un sucesor diferente.
