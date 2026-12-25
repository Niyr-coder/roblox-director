# F-001 · Ficha de integración

**Resultado observable.** {resultado}

**Alcance.** {alcance}

**Estado inicial.** Diseño pendiente de decisiones. Sin evidencia de ejecución.

## Propiedad y dependencias
- Responsable de la decisión, módulos que participan y consumidores.
- Datos compartidos, escritor único, duración, identificador y versión.
- Dependencias imprescindibles, opcionales, estado si no están y orden de apagado.
- Archivos que puede cambiar cada rol y condiciones del relevo. No activar otros agentes por defecto.

| Enlace | Productor → consumidor | Contrato y versión | Fallo | Recuperación | Responsable | Evidencia |
|---|---|---|---|---|---|---|
| Intención | Entrada → controlador | Acción y contexto | Doble activación | Una intención válida | Cliente | Pendiente |
| Resolución | Controlador → servicio | Actor, vida y revisión | Rechazo o timeout | Leer estado y permitir salida | Servidor si procede | Pendiente |
| Estado | Servicio → consumidores | Cambio confirmado | Repetición | Reconciliar por identidad | Por definir | Pendiente |
| Presentación | Estado → experiencia | Vista, audio y movimiento | Vista retirada | Solo actualizar estado vigente | Presentación | Pendiente |
| Continuidad | Sesión → siguiente acceso | Alcance por definir | Cierre o migración | Ruta compatible | Por definir | Pendiente |

## Decisión y memoria
Registrar fuentes, dos opciones cuando haya libertad de diseño, criterio elegido, objeción más fuerte, decisión anterior, coherencia con el proyecto, errores relacionados y siguiente paso autorizado. Reutilizar el diario existente. Marcar no aplicable con motivo donde corresponda.

## Actualización
Versión de origen y destino, consumidores afectados, presupuesto estimado, datos que sobreviven, opción de retirada y escenario pendiente. No ejecutar pruebas sin petición expresa.


## Contrato por operación

Elegir los campos que afecten al resultado. Conservar el ID de función del proyecto y asignar a cada operación un nombre estable. Declarar pendiente lo que dependa de una decisión del equipo.

| Decisión | Especificación del proyecto |
|---|---|
| Identidad | Operación ___ · familia y versión ___ · función ___ · fuente de autoridad ___ |
| Productores y consumidores | Emisor ___ · escritor por fase ___ · lectores ___ · versión mínima ___ |
| Entrada | Actor derivado de ___ · recurso ___ · unidad y rango ___ · revisión esperada ___ · contexto de sesión ___ |
| Precondiciones | Permisos ___ · titularidad ___ · estado previo ___ · validación en servidor ___ |
| Resultado | Transición permitida ___ · efecto persistente ___ · respuesta visible ___ · campos y códigos de resultado ___ |
| Consistencia | Ámbito de la clave ___ · deduplicación ___ · caducidad ___ · dos escritores simultáneos ___ |
| Errores | Rechazo definitivo ___ · fallo temporal ___ · efecto incierto ___ · consulta para conciliar ___ |
| Ciclo de vida | Inicio ___ · suscripción ___ · liberación ___ · foco y estado tras reaparición ___ |
| Operación a escala | Coste y límite por servidor ___ · degradación ___ · trazas mínimas ___ · responsable de soporte ___ |
| Actualización | Combinaciones de lectores y escritores ___ · migración ___ · retirada ___ · compatibilidad de la vuelta ___ |
| Evidencia | Caso esperado ___ · artefacto y revisión ___ · observado ___ · pendientes ___ |

### Matriz de aceptación preparada

|Condición|Pregunta al responsable|Resultado pendiente|
|---|---|---|
|Mismo ID y misma intención|¿Dónde se conserva el resultado anterior?|Una sola concesión.|
|Mismo ID y contenido distinto|¿Quién informa del conflicto?|Conservar el primer resultado.|
|Se cierra la vista|¿Qué generación puede pintar el resultado?|Estado recuperable sin reabrir la vista cerrada.|
|Cae el servidor tras confirmar|¿Quién distingue entrega incierta de rechazo?|Conciliar antes de otro intento.|
|Conviven dos versiones|¿Qué hace el lector antiguo con un estado nuevo?|Uso compatible o salida recuperable.|

## Acceso y protección desde el brief
¿La función presenta texto editable o compartido, comercio, datos personales o contacto social? Registrar titular de moderación, límites y recuperación cuando aplique. Para entrada, foco, contraste, idioma y movimiento esencial indicar alternativa accesible, responsable y criterio pendiente. Cuando no aplique documentar brevemente el motivo.
