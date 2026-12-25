# Deriva · Fuentes para una misión ligada al mundo

Material de diseño sin ejecutar. Cada servidor prepara un trazado compartido de 5 × 5 muelles. La semilla inicial propuesta es 147, como atributo Seed de HarborServer. Es configurable para una sesión nueva. No se genera una distribución nueva al reaparecer. Semillas distintas pueden coincidir en objetivos o incluso en trazado.

## Qué se propone al jugador
Hablar con Vera en el origen. Elegir entre guiar a la flota o señalar la clínica. Localizar la estación correspondiente y volver a informar. Cada ruta tiene un destino y un texto final propios. El marcador obtenido es interno a la sesión, sin BadgeService ni moneda. «Ahora no» cierra la oferta sin comprometer elección. Una vez aceptada no hay abandono en esta muestra.

## Contrato de las piezas

- [World](World.luau) crea un árbol de conexiones cardinales mediante recorrido en profundidad. Cada paso nuevo incorpora una celda vecina al componente existente. Una búsqueda en anchura calcula distancia en enlaces. Flota usa la mayor desde origen, con desempate por primer ID. Clínica maximiza el mínimo de distancia al origen y a Flota entre los demás muelles. No garantiza trayectos sin tramos compartidos.
- [Story](Story.luau) contiene claves y frases en español. El ejemplo no necesita bibliotecas externas de narrativa. [Quest](Quest.luau) acepta solo las transiciones de su estado y compara la revisión, la versión de historia y la identidad del mundo.
- [Servidor](Harbor.server.luau) crea piezas ancladas y conecta los prompts. El cliente elige una rama. El servidor identifica el muelle al recibir Triggered, comprueba personaje, distancia y rayo contra el mapa y actualiza la sesión privada. La elección se permite cerca de Vera y no requiere un token de conversación previo. No hay secreto en las ramas. En un juego competitivo valorar también la plausibilidad del movimiento.
- [Cliente](Harbor.client.luau) presenta opciones y el último estado. No persiste ni crea objetivos en servidor. El botón de una ruta solo aparece en la oferta. La limitación de frecuencia puede descartar una solicitud muy próxima a otra. Volver a interactuar permite consultar el estado. En producción añadir correlación de lecturas, foco, traducción y un aviso de reintento.
- [Manifiesto](default.project.json) propone un lugar separado. La demostración usa volúmenes de color, puentes planos y vacío fuera de los muelles. No incluye mar físico, navmesh comprobada, rigs, arte final, clima ni edición en caliente. No sincronizar sobre otro proyecto por defecto.

## Qué falta si se convierte en un juego
El nombre «insignia de sesión» solo representa un contador. El código no guarda entre servidores, no concede compras y no reparte crédito cooperativo. Introducir persistencia requiere versión de esquema, sesión exclusiva, transacción de progreso y premio, conciliación y recuperación. La muestra supone acceso a todos los puentes. Saltar entre muelles no está prohibido por una regla de recorrido. Si importan llaves u orden de visita se necesitan validaciones adicionales. Alcanzabilidad del grafo no certifica anchura, colisión, cámara ni dificultad real.

## Pruebas reservadas al usuario
Solo tras petición expresa, las entradas previstas de Lune desde esta carpeta son `lune run quest.spec.luau` y `lune run world.spec.luau`. Se mantienen fuera de Rojo y CI. Crear una copia de lugar con Rojo, abrir Studio o conectar MCP son acciones independientes. Consultar [los casos pendientes](Escenarios.md). No se ha generado un binario.
