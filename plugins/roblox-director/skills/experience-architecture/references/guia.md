# Arquitectura de experiencias y actualizaciones

Conecta servicios Luau, cliente, servidor, datos, telemetría, despliegue y recuperación. Audita dependencias y contratos antes de integrar.

## Mapa de integración

Para cada función traza entrada → controlador → mensaje → servicio autorizado → datos → respuesta → vista → métrica → recuperación. Anota archivo y función, responsable, versión, prueba y estado por enlace. Distingue implementado, simulado, pendiente y no aplicable con motivo. Bloquea la entrega de esa función si un enlace necesario no tiene evidencia.

**Aplicación.** En Prisma, HUD.client enlaza Activated con PrismaRemote, Main.server usa Rules.apply y devuelve rev, score y result. El cliente pinta solo revisiones nuevas. La métrica de negocio aún requiere conexión a AnalyticsService. El mapa evita presentar esa dependencia como resuelta.

**Prueba.** Arranca desde un cliente sin datos. Sigue una captura con ID y revisión. Prueba también un rechazo, una espera agotada y una respuesta duplicada. Vincula salida a una traza por versión. No confundas haber compilado con haber jugado.

[Client-server runtime](https://create.roblox.com/docs/projects/client-server) · [Remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote) · [Securing the client-server boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary) · [Custom events](https://create.roblox.com/docs/production/analytics/custom-events)

## Composición y arranque

Define contratos antes de añadir servicios. Shared contiene tipos, constantes públicas y reglas puras. Server conserva autoridad y datos privados. Client contiene adaptadores de entrada y representación. Un único arranque por lado resuelve dependencias sin ciclos, valida configuración, conecta y solo entonces anuncia disponibilidad.

**Aplicación.** Al extender Prisma separa Perfiles, Rondas y Premios. Rondas recibe un puerto de concesión por parámetro. Premios depende del almacén. El HUD consume una instantánea pública. Un modo adicional aporta reglas y configuración, sin copiar el arranque ni crear otro inventario.

**Prueba.** Dibuja el grafo y prueba init, start y stop repetidos. Define plazo y fallback para dependencias opcionales. La ausencia de un servicio esencial debe impedir mutaciones y mostrar recuperación. Vigila esperas indefinidas antes de montar la pantalla de error.

[Client-server runtime](https://create.roblox.com/docs/projects/client-server) · [Instance streaming](https://create.roblox.com/docs/workspace/streaming) · [Loading screens](https://create.roblox.com/docs/players/loading-screens)

## Contratos y concurrencia

Por mensaje define emisor, versión, tipo, límites, coste, permiso, secuencia, resultado, tiempo de espera y repetición. Comprueba identidad del emisor, campos permitidos, valores finitos y contexto. Serializa operaciones incompatibles antes de cualquier espera. Usa una instantánea si hay huecos.

**Aplicación.** La captura del faro lleva versión, verbo, secuencia y edición vista. El servidor toma su hora de recepción. Un segundo cruce durante el mismo ciclo no concede otra luz. Tras una demora read puede cerrar la secuencia pendiente sin conceder y dejar reintentar. Este criterio perjudica conexiones lentas en bordes estrechos.

**Prueba.** Prueba límites de ventana y compara aciertos por latencia. Antes de competición amplía tolerancia o diseña compensación acotada y validada con evidencias de servidor. No aceptes el reloj del cliente como prueba. Usa IDs durables para compras, la secuencia de sesión no sirve tras reconectar.

[Remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote) · [Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace) · [Securing the client-server boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary) · [Network Simulator](https://create.roblox.com/docs/studio/network-simulator)

## Persistencia, propiedad y migración

Clasifica estado efímero de ronda, caché temporal y datos durables. Escribe esquema y migraciones repetibles. Diferencia perfil ausente de lectura fallida. Para perfiles mutables define propiedad exclusiva, renovación, cierre y recuperación. Evita efectos externos dentro de la transformación de UpdateAsync.

**Aplicación.** Prisma solo persiste opcionalmente el máximo global. El máximo de 12 y 9 siempre es 12, independientemente del orden. Una moneda gastable no admite esa fusión. Necesita registro de operación y cambio de saldo coherentes. Una compra exige enlazar el recibo con la concesión durable.

**Prueba.** Inyecta esquema desconocido, lectura fallida, dos escrituras invertidas, cierre y reconexión. Verifica que versiones antiguas no destruyen campos. Ensaya una copia aislada antes de migrar. No uses datos reales de producción en Studio.

[Data stores](https://create.roblox.com/docs/cloud-services/data-stores) · [Implement player data and purchasing systems](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing) · [Memory stores](https://create.roblox.com/docs/cloud-services/memory-stores)

## Escala y observabilidad

Separa coste por jugador, por sala y por universo. Calcula entradas por segundo, receptores por mensaje, consultas por minuto y memoria viva tras varias rondas. Reparte escrituras en el tiempo. Usa mensajería para avisos y vuelve a leer el estado autorizado si una señal se pierde.

**Aplicación.** Con 30 jugadores y dos acciones por segundo hay 60 intenciones por segundo. Enviar cada resultado a toda la sala produce 1.800 entregas frente a 60 respuestas privadas. Mide bytes y tiempos reales antes de cambiar frecuencia o agrupar. En Prisma la representación del haz se calcula localmente.

**Prueba.** Registra intención, resolución, demora y recuperación con atributos de baja cardinalidad. Compara percentiles por dispositivo, edición y ruta. Prueba varios servidores, reconexión masiva, bajo presupuesto de escritura y cierre. Una simulación secuencial no mide capacidad.

[Cross-server messaging](https://create.roblox.com/docs/cloud-services/cross-server-messaging) · [Observability](https://create.roblox.com/docs/production/analytics/observability) · [Custom events](https://create.roblox.com/docs/production/analytics/custom-events) · [Custom fields](https://create.roblox.com/docs/production/analytics/custom-fields) · [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler)

## Ciclo de entrega y reversión

Separa versión del código, protocolo, esquema, configuración y contenido. Publica primero lectores compatibles, después escritores y finalmente activa la función. Conserva una ruta base. Define quién puede pausar, qué ocurre con operaciones iniciadas, qué datos requieren conciliación y cómo comprobar el retorno.

**Aplicación.** En el prototipo Open y Season son atributos de un servidor. En una operación real usa configuración versionada, conserva última versión válida, registra quién cambió qué y aplica transiciones en un límite seguro de ronda. Reiniciar servidores sin plan puede interrumpir grupos.

**Prueba.** Ensaya entorno privado, grupo pequeño y ampliación gradual. Ante duplicación o pérdida cierra entradas afectadas, conserva derechos, reconcilia y verifica con servidor viejo y nuevo. Revertir el lugar no revierte DataStore. Tras la incidencia añade una regresión, responsable y fecha de revisión.

[Release game updates](https://create.roblox.com/docs/projects/update-games) · [Experience configs](https://create.roblox.com/docs/production/configs) · [Version History](https://create.roblox.com/docs/projects/version-history) · [Activity History](https://create.roblox.com/docs/projects/activity-history) · [Error Report](https://create.roblox.com/docs/production/analytics/error-report) · [Implement player data and purchasing systems](https://create.roblox.com/docs/cloud-services/data-stores/player-data-purchasing)

## Plan de evolución

Fase 1 comprueba un flujo vertical. Fase 2 añade ciclo de sesión, entrada tardía y recuperación. Fase 3 incorpora persistencia, economía e inventario con fallos simulados. Fase 4 verifica contenido, social, rendimiento y analítica. Fase 5 ensaya publicación, soporte, actualización y vuelta atrás. Cada fase hereda las pruebas previas.

**Aplicación.** Prisma entrega el flujo de precisión y dos configuraciones de prueba. Quedan por integrar, según el juego elegido, perfil completo, inventario, permisos de administrador, moderación, grupos, recorrido inicial, localización, economía, compras, telemetría, arte final y operación multiserver. Asigna dueño y dependencia antes de estimar.

**Prueba.** Para cada actualización entrega mapa de cambios, activos autorizados, compatibilidad, presupuesto, pruebas en hardware, evidencia de guardado, plan de pausa, responsable de soporte y revisión posterior. No des por aprobado un apartado por aparecer en una skill.

[LiveOps essentials](https://create.roblox.com/docs/production/game-design/liveops-essentials) · [LiveOps planning](https://create.roblox.com/docs/production/game-design/liveops-planning) · [Content updates](https://create.roblox.com/docs/production/game-design/content-updates) · [Studio testing modes](https://create.roblox.com/docs/studio/testing-modes) · [Test on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)
