# De un agregado pequeño a perfiles independientes

## Mapa de autoridad
Registro | Escritor | Condición de actualización | Datos mínimos
---|---|---|---
Coordinador de operación | Servicio de comercio | Revisión y fase esperadas | ID, actores, oferta inmutable, plazo, preparación, decisión y acuses
Perfil de participante | Propietario de la sesión | Generación vigente, revisión, titular y token | Reserva, capacidad entrante, aplicación y referencia de decisión
Casa | Editor autoritativo | Revisión, permiso y ubicación del bien | Referencia a copia y transformaciones
Historial de soporte | Proyección restringida | ID de evento único | Resultado, hora y referencia de caso
Cola temporal | Trabajador de coordinación | Renovación limitada | ID y revisión por reconciliar

## Protocolo de integración
1. Obtener confirmaciones sobre contenido estable. Asignar tradeId único a la oferta cerrada. Saga.new supone que el coordinador externo ya fijó participantes y contenido. Enlazar el registro durable a la oferta completa y versión, nunca solo al texto visible.
2. Congelar cada copia y su ubicación mediante el escritor correspondiente. Negar colocar, guardar, regalar, equipar, consumir y vender mientras esté reservada. Releer versiones y mantener una reserva de capacidad. Conservar el token en el perfil antes de enviar prepare al coordinador.
3. Procesar cada evento de Saga.step en una actualización condicional de la clave del coordinador. Los eventos internos se producen en servidor. El ID de actor de una orden interna no es evidencia de autorización. El token representa una reserva comprobada y ligada a la operación, no una credencial entregada al cliente.
4. Con ambas preparaciones y autorización comercial vigente, proponer commit antes del límite. Ante rechazo o vencimiento proponer abort si sigue pendiente. Si alguien perdió el acuse, consultar el estado vigente. Una escritura fallida no es prueba de aborto.
5. Al confirmar, el bien de origen queda inutilizable en ambas fases de transferencia. Cada escritor aplica el resultado y el recibo una sola vez en su perfil. Requiere la decisión durable y el token correcto. Un cliente no puede adelantar la entrega. No trates como disponibles a la vez la copia de salida y la representación entrante.
6. Para abort, cancelar o neutralizar la preparación en ambos perfiles, incluso si el acuse nunca llegó. Guardar marca terminal para impedir una preparación tardía. Si ya hubo compromiso, completar hacia adelante. La compensación posterior requiere otra operación idempotente y autorizada.
7. ack se registra solo después del efecto durable correspondiente. complete significa que el modelo recibió ambos acuses, no que aparecieron las dos interfaces. Un trabajador debe detectar operaciones sin cerrar al iniciar sesión y de forma periódica. Los mensajes son señales para leer, nunca decisiones de propiedad.

## Ventanas de fallo
- Antes del primer prepare se puede abortar si la decisión sigue pendiente. Una reserva local desconocida por el coordinador requiere barrido por operación.
- Entre preparaciones queda retenido el primer bien hasta conocer la decisión. El propietario no usa un temporizador local para romperla.
- Después del compromiso y antes del segundo acuse conserva autorización de completar, incluso si pasó la fecha límite.
- Si se pierde el registro durable de decisión, aísla la operación y escala a soporte. No restaures perfiles antiguos ni deduzcas éxito desde una animación.
- Si se revoca una copia ya colocada, prepara una operación de vivienda que resuelva hijos, dependencias, permisos y sustitución visual. No borres el modelo como única corrección.

Este diseño requiere implementación adicional por proyecto. Saga.luau cubre transiciones del coordinador en memoria, sin escrituras, reservas reales, planificador ni procesamiento de recibos de Roblox.
