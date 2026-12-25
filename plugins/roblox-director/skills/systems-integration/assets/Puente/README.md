# Puente · fuentes compartidas de las especializaciones 31 y 32

**Estado de la entrega.** Ejemplo escrito y sin ejecutar. No hay binario de Studio ni resultados de pruebas. Los dos archivos spec viven fuera del árbol de instancias definido por el manifiesto. Ninguna guía autoriza iniciarlos.

## Qué hace el diseño

El servidor crea un perfil de sesión con una instancia preasignada de Bruma. La interfaz solicita una lectura, permite cambiar la selección y muestra el resultado. El atributo BridgeCompanion representa un dato de presentación. No se crean modelos de mascotas, no hay compra, no se escriben DataStores y la selección se pierde al desconectar. Al reaparecer en el mismo servidor el cliente vuelve a pedir el estado.

La cámara ofrece vista de apuntado y un encuadre frontal de tres segundos. Abrir mochila cancela la puntería local. El plano tiene prioridad sobre la mochila y puede omitirse. Al omitirlo se vuelve a calcular el contexto. El temporizador de un plano anterior no puede cerrar otro. El movimiento convencional del avatar permanece disponible. La mochila no bloquea los controles predeterminados del motor. El componente de movimiento plano se entrega aparte para un controlador personalizado.

| Pieza | Responsable y límite |
|---|---|
| [Services](Services.luau) | Orden topológico, detección de dependencias declaradas ausentes o cíclicas y limpieza inversa de servicios ya iniciados. Cada inicializador responde por fallos antes de devolver su limpieza. |
| [Equipment](Equipment.luau) | Perfil volátil, propiedad, secuencia y revisión. Guarda el último intento bien formado. No sustituye un registro durable de recibos. |
| [Servidor](Bridge.server.luau) | Registro de sesiones, límite ilustrativo de cinco créditos con tres recuperados por segundo, vida, resolución y atributo. |
| [Contexts](Contexts.luau) | Prioridad local y tokens por contexto. Requiere un coordinador único si coexisten otros escritores de cámara. |
| [Motion](Motion.luau) | Zona muerta, aproximación, tolerancias de salto y distancia de cámara. No realiza consultas de física. |
| [Locomotion](Locomotion.luau) | Cálculo plano opcional para Lune. No está montado en el lugar ni se importa desde el cliente. Para adaptarlo a Studio, sustituir el require relativo de archivo por el ModuleScript Motion hermano e introducir un solo adaptador de locomoción. |
| [Cliente](Bridge.client.luau) | Pantalla de ejemplo, seguimiento de vida, solicitud y recuperación, modo de cámara y barrido de oclusión. No implementa apuntado libre, asistencia, parkour, IK, accesibilidad completa ni bloqueo global de teclado. |
| [Manifiesto](default.project.json) | Diseño de un lugar independiente con base y aparición. No sincronizar encima de un juego existente. |
| [Integración](integration.spec.luau) y [movimiento](movement.spec.luau) | Aserciones puras propuestas. No ejercitan servicios de Roblox ni comprueban el adaptador de cámara. |

## Contrato del RemoteEvent Bridge

- Cliente a servidor mediante FireServer con versión 1, instancia de personaje, verbo read o set y, para set, secuencia, revisión base e ID. El identificador none significa quitar. No asignarlo a un objeto real.
- Servidor a cliente mediante FireClient con versión, referencia de vida y una instantánea de seq, rev, equipped y status. El servidor identifica al jugador por la conexión.
- Una lectura conserva ambos contadores. Una solicitud bien formada con secuencia consecutiva consume secuencia aunque se deniegue. Solo una mutación cambia revisión. El último intento idéntico devuelve el resultado previo y changed falso. Otra carga con el mismo número devuelve conflict.
- No hay reenvío automático de escrituras. Si vence el plazo se ofrece consultar. La muestra presupone un cliente por jugador y una escritura a la vez. Para múltiples productores o solicitudes concurrentes añadir ID de correlación por lectura y operación, cola y control de versiones.
- Los estados de vida y versión descartan mensajes incompatibles. El control local decide cuándo presentar, jamás la propiedad.

## Antes de llevarlo a otro proyecto

Acordar jerarquía, medidas del avatar, perfiles de contacto, permisos, cámara predeterminada y prioridad con menús de terceros. La cámara supone que el pivote está libre y puede usar Spherecast. Un inicio dentro de geometría requiere consulta de solapamiento y posición segura. Un cambio de propietario entre dos sistemas Scriptable requiere un árbitro común. La reducción de movimiento elimina la órbita, no el seguimiento. Las vistas están en español y con dimensiones de demostración.

Si se decide conservar propiedad entre servidores, diseñar versión de perfil, carga y cierre, exclusividad de sesión y escritura recuperable antes de exponer el cambio como durable. No basta con insertar una llamada asíncrona dentro de Equipment.apply. Vincular el consumidor de modelos y la telemetría aparte.

## Pruebas preparadas, no ejecutadas

Con futura autorización específica, las dos entradas locales de Lune son `lune run integration.spec.luau` y `lune run movement.spec.luau` desde esta carpeta. No forman parte de la suite automática. La construcción opcional del lugar con Rojo y su posterior apertura en Studio son fases independientes. Una compilación no equivale a aceptación de interacción. Consultar [la matriz manual](Escenarios.md) antes de decidir qué ejecutar.
