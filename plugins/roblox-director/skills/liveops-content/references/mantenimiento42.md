# Actualizaciones, mantenimiento y escala · 0.42

## Elegir el tamaño de la actualización
Clasificar la propuesta por superficie afectada. Una miniatura cambia adquisición. Un cosmético cambia catálogo, presentación y posiblemente derechos. Una receta de fábrica cambia producción ausente y valoración del inventario. Describir primero qué jugador recibirá qué diferencia y por qué merece la actualización. Estimar trabajo de diseño, arte, ingeniería, traducción, soporte y retirada. Reservar capacidad para incidencias y juego base antes de anunciar una cadencia.

## Manifiesto y dependencias
Asignar identificador estable a la edición. Registrar universos y lugares, versión del lugar, contrato de red, esquema persistente, catálogo, configuración y lector mínimo. Cada referencia apunta a un artefacto o decisión vigente. Designar responsable de apertura, pausa, conciliación y soporte. El permiso de preparar el manifiesto corresponde al trabajo documental. Publicar, gastar o migrar requieren el alcance autorizado.

## Compatibilidad entre servidores
Preparar cuatro combinaciones de cliente o servidor consumidor y productor, antiguo y nuevo. Añadir el caso de reingreso con datos escritos por la versión nueva. Introducir lectores compatibles, luego nuevas escrituras y finalmente retirada del formato antiguo cuando sus consumidores salgan de circulación. Definir cómo tratar campos desconocidos y derechos anteriores. Un servidor antiguo que encuentra un perfil incompatible debe conservar el dato y ofrecer salida recuperable.

El historial de versiones ayuda a localizar y restaurar versiones del lugar. Planificar por separado la compatibilidad de los datos que ya se escribieron y el estado de publicación posterior. [Historial de Roblox](https://create.roblox.com/docs/projects/version-history) · [Persistencia](https://create.roblox.com/docs/cloud-services/data-stores)

## Apertura, exposición y cierre
Definir límites UTC con inicio inclusivo, fin exclusivo y una política escrita para acciones en curso. Guardar la versión de reglas en el momento de admitir una partida. Distinguir cierre de nuevas entradas, periodo para reclamar, conciliación y archivo. Un control de exposición necesita un valor seguro si tarda en llegar configuración y una política de caducidad local. La autoridad del servidor decide admisión y derechos.

Si el proyecto implementa cohortes, mantener estable la asignación dentro de una sesión y documentar el comportamiento de amigos que viajan juntos. Controlar por separado exposición, disponibilidad de oferta y concesión. Antes de ampliar alcance observar una ventana suficiente para el resultado elegido. Tratar una muestra incompleta como incertidumbre. Anotar la intervención autorizada y su alcance por lugar.

## Capacidad por servidor y experiencia
Estimar usuarios simultáneos por servidor, acciones por usuario y segundo, coste de cada acción y picos sincronizados. Ejemplo ficticio: 30 jugadores con una acción cada 5 segundos producen 6 intenciones por segundo de media. Una cuenta atrás común puede concentrar las 30 en un instante. Si cada acción solicita dos escrituras, el modelo ingenuo llega a 60 solicitudes en ese pico. Comparar agrupación segura, límite de admisión y retraso de trabajo secundario. Preservar confirmación duradera de premios.

Separar CPU, memoria, tráfico, física, renderizado de cliente y límites de servicios compartidos. Agregar servidores puede aumentar presión sobre una única clave global. Dividir por unidad de propiedad cuando el dominio lo permita, documentando operaciones que cruzan particiones. Fijar tamaño máximo de cola, vencimiento, política de rechazo y salida de interfaz. Reservar MemoryStore para coordinación efímera con recuperación desde la fuente duradera. [Memory stores](https://create.roblox.com/docs/cloud-services/memory-stores) · [Rendimiento](https://create.roblox.com/docs/performance-optimization/design)

## Señales y decisión operativa
Para cada indicador especificar numerador, denominador, ventana, segmento, propietario y acción asociada. Comparar por dispositivo, versión, lugar y antigüedad de cuenta cuando el tamaño lo permita. Distinguir caída del evento y deterioro del juego base. Observar adopción, primera acción, finalización, errores de entrega, incertidumbres pendientes, abandono y coste de soporte. Una mejora agregada puede ocultar fallos graves en móvil. Registrar retraso de telemetría antes de atribuir causalidad. [Analytics de Roblox](https://create.roblox.com/docs/production/analytics/analytics-dashboard)

## Incidencia, degradación y conciliación
Si suben tiempos de espera, reducir efectos efímeros o suspender nuevas entradas según el cuello de botella. Mantener salida de sesión y consulta de operaciones existentes. Un tiempo agotado tras una escritura tiene resultado incierto. Consultar por identidad antes de repetir. Si aparecen concesiones incorrectas, congelar la fuente afectada, acotar versión y periodo, preservar evidencia mínima y diseñar corrección revisable. Una compensación requiere identidad propia y criterio de elegibilidad para evitar pagar dos veces.

## Mantenimiento posterior
Inventariar banderas, rutas antiguas, activos, copys promocionales, traducciones, tableros y trabajos periódicos. Para retirar cada elemento anotar su último consumidor, dueño y horizonte de reclamación. Retener la interpretación de los recibos y derechos históricos aunque el artículo deje de venderse. Al finalizar actualizar la memoria con decisión, coste real disponible, hipótesis que cambió y próximo paso. Conservar pendientes de verificación separados de observaciones.

## Caso · Temporada del faro
Una isla entrega un sello a quien complete una ruta antes del cierre. La admisión conserva versión de ruta y hora de entrada. El equipo decide permitir terminar a los ya admitidos dentro de una gracia definida. Si el jugador viaja de servidor, el destino consulta su admisión y derecho. Una desconexión tras conceder el sello deja pendiente el acuse, y la siguiente consulta recupera la concesión. Al cerrar se retiran la invitación y la portada temporal. La mochila conserva el sello y su presentación de respaldo.

## Ocho capacidades en la edición
Recuperar la última temporada del diario. Investigar límites vigentes de las APIs utilizadas. Comparar una ruta adicional con una isla nueva bajo el mismo presupuesto. Elegir según valor jugable y coste de mantenimiento. Formular el peor fallo de cierre. Coordinar economía, UI, arte y persistencia. Recuperar incidencias anteriores por dispositivo y versión. Avanzar con la próxima decisión autorizada.

## Casos pendientes de aceptación
| Condición | Resultado esperado |
|---|---|
| Llegada exacta al cierre | Se aplica el límite exclusivo |
| Sesión admitida antes del cierre | Conserva reglas y gracia acordadas |
| Configuración caducada | Se aplica la política segura de admisión |
| Compra sin acuse durante la retirada | Se consulta el derecho antes de volver a conceder |
| Lector antiguo y esquema nuevo | El perfil queda preservado |
| Reaparición durante la pausa | Salida y recuperación de control siguen disponibles |
| Cola llena | El jugador conoce el estado y puede salir |
| Bajada de detalle en móvil | La señal esencial del evento sigue siendo legible |
| Reversión del lugar | Se reconsidera la compatibilidad de datos ya escritos |
| Dos solicitudes de compensación | Se liquida una sola vez por identidad |
