# Revisión manual y elección de la siguiente mejora

En el panel de auditoría o el recorrido abre **Revisar cambio y decidir**. Antes de decidir, lee el cambio registrado, los archivos, la revisión corregida y el criterio pendiente. Si falta una corrección persistida en audit-game.review.json, registrarla desde el especialista. Cuando la tarea vinculada requiere revisión o tiene dependencias pendientes, resolver el estado del diario antes del cierre.

Después de comprobar personalmente esa revisión, selecciona «Lo comprobé y funciona» o «Sigue fallando». Describe qué observaste. Para una reaparición incluir dispositivo, entrada o condición relevante. Si todavía no puedes decidir, vuelve al plan sin guardar. El primer resultado deja la mejora verificada. El segundo devuelve la mejora a Por corregir y conserva el registro de lo que se intentó.

En el mismo formulario puedes elegir otra acción por su título y prioridad, o seguir trabajando en la recién reabierta. La escritura en audit-game.review.json conserva la comprobación con su fecha y build, archiva la decisión previa y marca el siguiente relevo elegido. «Continúa» consulta esa selección. Sin selección nueva, otros relevos ya guardados permanecen vigentes. Los archivos son locales, usar un solo editor de la revisión.

Guardar directamente donde el navegador permita escritura de archivos o descargar el JSON completo y sustituir la revisión del proyecto. Si el archivo cambió, actualizar los paneles antes de guardar. Para reflejar el resultado en todas las tarjetas, regenerar con /audit-game --write desde la raíz correcta. La observación se registra como evidencia manual del usuario.

Casos pendientes: confirmar un arreglo con revisión coincidente; reabrir un arreglo previamente verificado; conservar ambos resultados en el historial; rechazar un cambio concurrente de fix; elegir otra acción; elegir la recién reabierta; cancelar sin modificar archivos; importar la descarga en otro navegador.
