# Estela · Alcance y contrato de integración

Estela ofrece un chasis arcade experimental de cuatro apoyos y funciones independientes de otros tipos de locomoción. Los ocho archivos de implementación son ModuleScripts. No se ha construido, ejecutado, conectado ni medido un vehículo. El proyecto Rojo no incluye scripts de arranque ni pruebas. Este documento sirve para preparar una integración futura autorizada.

## Qué recibe el integrador

Módulo | Entradas | Salida | Responsable de usarla
---|---|---|---
Rig | Nombre y CFrame de aparición | Modelo sin Parent con Seat, cuerpo, cuatro anclajes, indicador frontal y RemoteEvent | Servicio de aparición en servidor
DriveServer | Modelo ya situado en Workspace | Función de retirada | Registro de flota, una activación por modelo
Chassis | Ensamblaje del ejemplo, paso e intenciones | Cuatro VectorForce fuera del centro de masa | DriveServer
Pilot | UID, generación, secuencia, gas, giro, freno y reloj del servidor | Intención aceptada o neutralización | DriveServer
DriveClient | Modelo disponible en cliente | set, reset y destroy | Gestor de entrada del juego
Road | Masa, gravedad, geometría y velocidades locales | Parámetros del resorte, fuerzas limitadas y dirección | Chassis
Motion | Parámetros de modalidad y unidades explícitas | Inclinación, flotación, fuerzas de ala, estacionario y suavizado | Adaptador de cada modalidad
Gaits | Aire, fase, longitud de zancada y extremidad | Apoyo, progreso local y altura normalizada | Controlador de animación de la montura

## Conexión prevista en un proyecto

El servidor identifica un punto de aparición libre mediante su sistema de mundo. Rig.build(nombre, marco) devuelve el modelo sin padre. El marco representa el centro del cuerpo, con +Y arriba y -Z delante. La altura nominal del centro sobre suelo horizontal se estima en 1,92 studs mediante 1,55 de reposo más 0,85 de radio menos 0,48 de compresión objetivo. La pose inicial necesita espacio suficiente para no empezar penetrando. El integrador añade el modelo a Workspace y llama DriveServer.attach(modelo) una vez. Debe conservar y llamar la función de retirada antes de desmontar o sustituir el modelo. Si el proyecto gestionaba manualmente la propiedad de red, debe reintegrar su política tras la retirada, que en este adaptador devuelve la asignación al modo automático.

DriveClient está en ReplicatedStorage/EstelaClient. Se conecta desde el controlador local una vez por aparición del vehículo pertinente. El proyecto resuelve sus acciones de teclado, mando o tacto, verifica que el contexto siga vigente y llama a client.set(gas, giro, freno) cuando cambien. La entrada es normalizada y el giro positivo pide derecha. Con el usuario al volante, el adaptador envía muestras a intervalos de al menos 0,05 s. Al abrir un modal hay que llamar client.reset() e inhibir las acciones inferiores. Al abandonar el contexto o descargar el modelo se libera con client.destroy(). Si el cliente se reconstruye en mitad de la misma generación, hay que coordinar una secuencia nueva con el servidor o conservar el contador anterior. No crear dos clientes para el mismo turno de conducción.

El ejemplo usa Seat normal, sin depender del control automático de VehicleSeat. Por ello requiere un productor explícito de acciones del proyecto. El servidor valida personaje, ocupación, generación de piloto, orden, frecuencia y rangos. El tiempo se obtiene en servidor. Tras 0,35 s sin una intención reciente, la muestra ordena gas y giro neutros y freno de servicio. Es una política preliminar de juego. No constituye un freno de estacionamiento en pendiente. No se ha conectado cámara, animación, menú, inventario ni puntuación.

## Supuestos y límites físicos

- Los cuatro Attachment se ubican en el plano medio del chasis. Distancia entre ejes 6,2 studs y ancho de vía 4,2. Modificar el rig requiere cambiar la geometría del controlador en la misma versión.
- El reparto inicial es uniforme. Se recalculan masa y gravedad durante la simulación. La transferencia de carga exacta de un camión, los muelles no lineales y los neumáticos con inercia angular requieren un perfil distinto.
- El chasis usa únicamente Terrain sólido y piezas ancladas. Ignora agua, otros cuerpos no anclados y paredes demasiado inclinadas para la suspensión. Las colisiones ordinarias del cuerpo siguen existiendo. No hay ruedas físicas ni visuales. Los rayos pueden perder bordillos, bordes o huecos pequeños.
- Los VectorForce se aplican en los anclajes, no en el punto exacto del neumático. Eso cambia el brazo de las fuerzas tangenciales. El modelo no aplica par igual y opuesto al suelo y no debe usarse directamente sobre vehículos portadores dinámicos.
- Hay una sesión de piloto por modelo y ninguna plaza adicional en el rig. El asiento permite al ocupante válido tomar el control. Las restricciones de garaje y propietario deben imponerse antes de habilitar el asiento. Para flotas grandes centraliza la actualización y la admisión de mensajes y dimensiona el tráfico.
- La política es replicación clásica con servidor como dueño físico. No se implementan predicción, rollback, ayudas de vuelco, IA, controladores completos de las otras modalidades ni evaluación de resultados de carrera. El ejemplo de geometría es funcional para autoría, no arte final.
- Motion.lean calcula un ángulo objetivo. Motion.buoyancy es una muestra de cuerpo prismático en agua personalizada. Motion.wing necesita coeficientes, orientación y velocidad relativa del integrador. Motion.hover devuelve empuje disponible y si alcanza el objetivo. Estos modelos son para juegos y no para operar vehículos reales.
- Gaits define fases ilustrativas de paso, trote y galope corto con ambas manos. El integrador necesita animaciones propias, esqueleto, contactos y objetivos de IK. El avance solo admite distancia no negativa. La marcha atrás, el salto y el galope rápido requieren patrones separados.

## Evidencia pendiente

Road.spec, Motion.spec, Gaits.spec y Pilot.spec están escritos con require relativo para un entorno Luau como Lune. Comprueban relaciones de módulos puros si se autorizan en el futuro. El motor de Roblox, el comportamiento dinámico, la navegación y la red exigen escenarios separados. Ninguna especificación se ha ejecutado. No se cargan los spec en default.project.json.
