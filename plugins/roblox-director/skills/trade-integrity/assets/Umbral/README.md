# Umbral · El mueble, su ubicación y su titular
Código Luau de referencia sin ejecutar. No es un servicio de comercio instalado. La pregunta central es qué debe ocurrir si dos sistemas quieren usar la misma copia. La respuesta del ejemplo es guardar, reservar, revisar, confirmar y solo después permitir que la nueva persona la coloque.

## Archivos y alcance
- Grid.luau representa una sala rectangular de 2 a 64 celdas por eje. Comprueba ocupación, límite, dos accesos y camino ortogonal de un agente puntual. La entrada es (0,0) y la salida es (ancho menos uno, profundidad menos uno). Los cuatro giros conservan la esquina mínima de la huella. Todos los objetos del ejemplo son sólidos.
- Placement.luau convierte puntos locales y calcula CFrame para un modelo cuyo pivote esté centrado en la base. display mueve una representación solo cuando un integrador la invoca. No controla cámara ni recibe entradas. La convención de giro positivo es la de CFrame.Angles alrededor de Y.
- Home.luau propone cambios en la copia de trabajo. Solo el propietario coloca desde la mochila y guarda. Un editor autorizado mueve objetos ya colocados. Cada inversa comprueba actor, permiso, versión de objeto, reserva, ocupación y circulación.
- Trade.luau gestiona una oferta de una copia por cada parte, ambas de origen earned. El iniciador reserva su pieza. El invitado reserva la suya al aceptar. Los dos confirman la revisión. Cambiar la pieza solicitada suelta la antigua y exige nueva aceptación y dos confirmaciones. Para cambiar la aportación del iniciador se cancela y se abre otra oferta. El plazo de ejemplo es 120 segundos, sin extensión por edición.
- Ledger.luau es el punto de entrada para las reglas anteriores. No invoques Home.apply o Trade.apply sobre el original. Ledger crea copias de trabajo y conserva el estado previo al rechazar. Los resultados se tratan como inmutables por convención. Devuelve estado, código y recibo interno si corresponde. Solo el estado devuelto puede convertirse en autoritativo.
- Store.luau propone un adaptador de servidor para una única clave ya inicializada. No crea perfiles, no instala remotos, no sirve recibos comerciales Roblox y no escribe al importarlo. submit sí realizaría una operación real si se invocara con un DataStore real. El actor se toma del Player autenticado. La clave, límites de frecuencia, autorización de acceso al agregado, vinculación de IDs de solicitud a la sesión y control de proximidad si procede corresponden al integrador.
- Saga.luau es un modelo puro independiente para decisiones entre perfiles separados. El ejemplo no implementa su coordinador persistente ni transfiere objetos entre dos claves reales.
- Fixture.luau contiene datos inventados y queda fuera del proyecto Rojo junto con los cuatro spec. default.project.json solo describe los siete ModuleScripts en ServerScriptService/Umbral. No incluye scripts de arranque, interfaz ni datos reales. Para una futura vista previa local extrae una copia revisada de la geometría pública. Nunca repliques el agregado privado al cliente.

## Contrato de comandos
Para el reductor puro cada orden contiene id, actor, rev y op. Actor es un identificador textual. Store.submit recibe la orden sin actor y lo asigna en servidor. No aceptes del cliente el estado, un identificador de almacén, la política o el reloj. El servidor debe emitir o vincular un ID estable al intento y mantenerlo en los reintentos. El ejemplo usa IDs de hasta 64 caracteres alfanuméricos, guion o subrayado. Las revisiones son enteros no negativos. Todos los campos adicionales se rechazan.

Operación | Otros campos requeridos | Decisión
---|---|---
place, move | house, item, x, z, q | q está entre cero y tres
store | house, item | Libera ubicación manteniendo titular
undo | ref | Referencia el recibo de una edición propia
offer | give, want | El ID de solicitud identifica el trato
replace | trade, version, want | Solo el iniciador puede cambiar la pieza solicitada
accept | trade, version | El invitado acepta esta composición
confirm | trade, version | Cada persona confirma por separado
cancel | trade, version | Cierra una oferta todavía abierta
expire | trade, version | Orden interna del reductor tras vencer, no admitida en submit

Una petición aceptada devuelve applied o replayed. Comprueba también receipt.phase. Una confirmación tardía puede registrar expired y nunca debe mostrar éxito comercial. El adaptador devuelve una vista mínima. Un resultado incierto requiere reconciliar con exactamente el mismo ID y contenido, incluida la revisión original. Tras un rechazo stale muestra estado actualizado y pide revisar la intención. No incrementes a ciegas la revisión esperada. Si el reloj de otro servidor está retrasado, clock impide retroceder.

## Secuencia didáctica
Los tres actores del fixture son titulares 101 y 202 y editor 303. La lámpara a está en north y la mesa b está guardada por 202.

1. En revisión cero, ofrecer a por b encuentra store_first. No se escribe nada.
2. Guardar a deja revisión uno. La sala se proyecta desde el nuevo estado.
3. Ofrecer a por b deja revisión dos y versión de oferta uno. 202 todavía puede rechazar.
4. Tras la aceptación de 202, ambas copias quedan reservadas en revisión tres. Las confirmaciones independientes producen revisiones cuatro y cinco.
5. Al comprometer se registran los dos movimientos en el mismo recibo. 202 puede colocar a en south. El historial antiguo de 101 no puede recuperarla.

La secuencia anterior es la especificación esperada, sin resultados observados. Trade.spec añade una sustitución de la pieza solicitada, Home.spec cubre geometría y permisos y Saga.spec cubre la decisión distribuida. Estos tres archivos están pensados para un entorno Luau con require relativo como Lune. Store.spec propone un adaptador de almacenamiento ficticio en un árbol de ModuleScripts aislado para el caso de respuesta perdida. No ejecutar por defecto.

## Qué debe resolverse antes de integrar
El agregado es deliberadamente pequeño, con casas y bienes bajo la misma clave. La revisión global serializa las acciones y puede generar conflictos en ediciones independientes. El límite de 500 cambios detiene nuevas escrituras con archive_required. Es un freno didáctico y no una política de archivo. Planifica compactación y recuperación antes de alcanzar el límite, sin olvidar operaciones vigentes ni la ventana de reintentos. Este ejemplo no implementa barrido automático de reservas. Debe existir un servicio de vencimiento que recupere ofertas abiertas y escriba la transición interna con la misma autoridad.

No uses este almacén junto con otro escritor de perfiles. Para producción con claves separadas sigue Distribuido.md. Hace falta un registro durable de decisiones, permisos vigentes por operación, límites de carga, recuperación al entrar, política de retención, control de versiones de catálogo y herramientas de soporte. El campo earned solo debe proceder de una clasificación de servidor verificable. La muestra no evalúa PolicyService, no concede compras y no contempla inventarios pagados, espacios limitados de mochila, dependencias entre muebles o un editor 3D completo.
