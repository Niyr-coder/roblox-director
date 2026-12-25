# PrismaOps · seguridad y rendimiento

Abre PrismaOps.rbxl como archivo independiente. Conserva el faro y el inventario de PrismaVault. Persist=false y los dos roles están vacíos. El panel no aparece hasta configurar una identidad explícita en el servidor. Los permisos no se obtienen por abrir Studio ni por instalar el plugin.

## Recorrido en Studio privado

1. Inicia Server & Clients con dos clientes. Desde la vista de servidor identifica los UserId de prueba, incluidos los negativos si Studio los usa. En ServerScriptService → Ops edita los atributos de tipo texto OperatorId y ObserverId con un ID distinto para cada uno. No uses el nombre visible. Las asignaciones duran 600 segundos desde el cambio. Vacía un atributo para retirar el permiso. Una coincidencia de los dos IDs deshabilita ambos.
2. En cada cliente abre OPS. El observador solo consulta. El operador puede pausar las capturas durante 30 segundos o reanudarlas. La pantalla se refresca aproximadamente cada tres segundos mientras esté abierta. El permiso se comprueba en servidor para cada acción. Cambia ObserverId y verifica que no se renueva el mandato del operador.
3. Durante la pausa intenta una captura en el otro cliente. Verifica que no suma y que la mochila sigue disponible. En el servidor cambia ServerScriptService → Prisma → Open a false. Deja caducar la pausa. Open debe seguir cerrado. Restáuralo en el ensayo y comprueba una captura nueva. Las dos condiciones son independientes.
4. Elimina los IDs al terminar. No transportes asignaciones de ensayo a otros lugares. En la ventana Output del servidor revisa PrismaOps. El registro circular dura 64 entradas, agrupa avisos de denegación en consola y desaparece al cerrar. No sustituye una auditoría durable ni implementa sanciones.
5. Para comparar con PrismaVault usa la misma versión de Studio, dispositivo, ruta, calidad y población. Prueba faro visible, mochila abierta, diagnóstico abierto y retorno al faro. En [aceptacion.csv](aceptacion.csv) anota versión, población, captura y resultado. El modo local conserva datos solo mientras vive el servidor. La verificación de DataStore pertenece a un universo privado separado.

## Qué se puede medir

Heartbeat y RenderStepped son intervalos observados en milisegundos, no tiempos exclusivos de CPU, GPU ni ping. Se conservan hasta 600 valores por anillo. El cliente empieza a muestrear cuando recibe acceso. Los intervalos válidos más recientes ocupan la ventana, cuyo tiempo real depende de la cadencia. Los percentiles se calculan al consultar. Las estadísticas del cliente no se envían al servidor. Para identificar causa usa MicroProfiler y hardware real.

El planificador periódico da prioridad a renovaciones. Cada perfil selecciona entre 70 y 80 segundos restantes para renovar una sesión de 120 segundos. Hay hasta seis inicios por paso, cuatro trabajos en vuelo y una plaza reservada en ambos límites para renovación. La duración del paso es como mínimo un segundo. No es un tope de peticiones DataStore. Una tarea puede reintentar y hay vías independientes para ingreso, acciones manuales y cierre. El límite no se ha validado para producción. El ensayo ideal de mil renovaciones simultáneas rebasa el margen. Para capacidad de flota usa poblaciones por servidor, presupuesto real de la experiencia y tiempo de cada operación.

## Pruebas desde esta carpeta

    stylua --check .
    luau-lsp analyze --platform standard Gate.luau Meter.luau Budget.luau Profile.luau Inventory.luau Inbox.luau Round.luau Protocol.luau Scope.luau
    lune run ops_test.luau
    lune run schedule_test.luau
    lune run load.luau
    lune run test.luau
    lune run integration.luau
    rojo build . -o PrismaOps.rbxl
    lune run verify.luau PrismaOps.rbxl

- [Política](Gate.luau), [servidor](Ops.server.luau), [panel](Desk.client.luau), [integración de permisos](ops_test.luau).
- [Medidor](Meter.luau), [presupuesto](Budget.luau), [mantenimiento](Vault.server.luau), [ensayo de ocupación](schedule_test.luau), [pruebas de carga lógica](load.luau).
- [Comparador de CSV](../../../performance-engineering/scripts/frames.py) y [guía de captura](../../../performance-engineering/assets/README.md).

Los dobles de Lune ejercitan los adaptadores y las reglas. No verifican controles físicos, seguridad del despliegue, coste real del motor ni latencia. No hay registro persistente de moderación, vinculación de roles a grupos, control de varias salas ni herramientas para sancionar, publicar o editar saldos.
