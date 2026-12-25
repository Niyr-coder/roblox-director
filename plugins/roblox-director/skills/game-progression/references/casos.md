# Casos, investigación y ocho capacidades

## Decisiones publicadas y pruebas que faltan

Las notas describen versiones concretas. Las intervenciones de la última columna son hipótesis propias. Las fichas enlazadas en cada subtema se usan para contextualizar el género. No permiten conocer tasas privadas, código ni el motivo causal del éxito de esos juegos.

| Referencia | Hecho documentado | Decisión y prueba propia |
|---|---|---|
| [Adopt Me! · amistad](https://www.playadopt.me/news/friendship-bar-and-safari) | Una mascota adulta podía seguir progresando con su cuidador y obtener una poción para crecer. La nota distingue qué pasa al intercambiar y fusionar. | Conservar el compañero favorito mientras se entrena otro. Probar intercambio de ida y vuelta y fusión con progreso parcial. Preguntar qué pérdidas esperaba la persona. |
| [Pet Simulator 99 · actualización 6](https://www.biggames.io/post/pet-simulator-99-update-6) | BIG Games vinculó acceso a una zona con rebirth y área previa e introdujo maestrías con beneficios permanentes. | Comparar una puerta con dos requisitos frente a un reto que demuestre ambos. Observar si se entiende qué falta y si la siguiente vuelta cambia decisiones. |
| [Adopt Me! · caída de Roblox](https://www.playadopt.me/news/halloween-event-and-log-in-streak-timer-update) | El equipo suspendió temporalmente el contador de conexión para proteger rachas durante la interrupción. | Preparar un mecanismo de pausa y compensación idempotente. Medir regreso tras la interrupción y reclamaciones antes de restaurar el reloj. |
| [World // Zero y Squishmallows](https://create.roblox.com/docs/production/game-design/introduction-to-quest-design) | Roblox muestra objetivos diarios en el primero y una misión para descubrir un campamento en el segundo. | Para descubrimiento, comprobar volver al lugar sin marcador. Para variedad, observar repetición del verbo una vez terminado el encargo. No usar un solo KPI para ambos. |
| [Jailbreak y Dragon Adventures](https://create.roblox.com/docs/production/game-design/season-pass-design) | Creator Hub muestra presentación de temporada y misiones con distintas cadencias. | Comparar avance acumulable y caducidad diaria con el mismo esfuerzo total. Simular tres calendarios, entrada tardía y ausencia de una semana. |
| [Overlook Bay 2 y World // Zero](https://create.roblox.com/docs/production/game-design/liveops-planning) | El artículo ilustra un torneo de pesca y la comunicación de un evento. | Separar la visibilidad de una novedad de su uso y del retorno una vez retirada. Registrar los tres momentos. |
| [RIVALS · aprendizaje tras publicar](https://about.roblox.com/en-au/newsroom/2026/12/publish-listen-improve-the-feedback-loop-behind-creator-success) | Roblox describe una publicación de bajo alcance y comprobación de problemas de rendimiento antes del anuncio. | Desplegar por etapas autorizadas. Revisar equipos limitados antes de interpretar una salida temprana como falta de interés. |

## Cómo traducir estudios a decisiones

- [Przybylski, Rigby y Ryan](https://selfdeterminationtheory.org/SDT/documents/2010_PrzybylskiRigbyRyan_ROGP.pdf) ofrecen un marco de motivación para videojuegos. Para distinguir elección y obligación, permite dos rutas igualmente viables y observa si la gente cambia de estrategia sin recibir una bonificación.
- [Soderstrom y Bjork](https://pubmed.ncbi.nlm.nih.gov/25910388/) distinguen rendimiento inmediato y aprendizaje duradero. [La revisión sobre transferencia](https://pubmed.ncbi.nlm.nih.gov/29733621/) y [la práctica distribuida](https://pubmed.ncbi.nlm.nih.gov/16719566/) orientan pruebas con una situación nueva después de una pausa. No establecen una duración ideal para un tutorial de Roblox.
- [Silverman y Barasch](https://doi.org/10.1093/jcr/ucac029) estudiaron cómo hacer visible una cadena intacta o interrumpida afecta a decisiones posteriores. Para una audiencia joven, prioriza conservar logros y facilitar retomar el juego. El estudio no ofrece un porcentaje garantizado de mejora para Roblox.
- [Análisis de supervivencia en juegos sociales móviles](https://arxiv.org/abs/1710.02264) aporta herramientas para seguir el tiempo hasta un evento y tratar observaciones incompletas. La población difiere de Roblox. Cambia el umbral de inactividad y comprueba si cambia la conclusión.
- [Experiments](https://create.roblox.com/docs/production/experiments) y [Retention](https://create.roblox.com/docs/production/analytics/retention) describen mediciones de Roblox. Para decisiones de producción revisa las definiciones actuales de cada panel. Los ejemplos del manual se calculan por fecha completa según la convención declarada.

## Del primer viaje a la séptima fecha · El puerto de los faroles

Continuación original del prototipo de economía. La red de 96 monedas sigue comprándose con captura jugada. La pintura del casco sigue siendo estética. La XP es una tercera dimensión y representa conocimiento de corrientes. Las cantidades son ficticias y la prueba aún no se ha realizado con jugadores.

**1 · Investigación.** Al volver, algunas personas podrían olvidar dónde probar la red. Una explicación rival es que todavía no la hayan conseguido. Otra es que el muelle tarde demasiado en cargar. Separa acceso a controles, inventario verificado y orientación. Nunca asumas que una persona ya posee la red por haber jugado cuatro viajes.

**2 · Creatividad.** Compara A, el muelle actual, con B, una carta náutica opcional que permite marcar la siguiente ruta al terminar el primer viaje y volver a verla al regresar. Una tercera opción, C, ofrece un regalo diario. A y B permiten investigar la continuidad del proyecto sin cambiar emisión ni recompensas. Reserva C para otra pregunta.

**3 · Criterio.** Al llegar a 100 XP se reconoce una corriente, a 250 se aprende a virar, a 450 se elige cala y a 700 se dibuja una ruta propia. La ruta inicial debe servir con la caña básica. A 20 XP por minuto útil con 12 minutos de sesión y 2 de preparación se alcanzan 200, 400, 600 y 800 XP tras cuatro visitas completas. El cuarto hito se alcanza cinco minutos útiles después de empezar la cuarta visita. Esto describe capacidad, no predice retorno.

**4 · Autocrítica.** Si solo se enseña la carta después de volver, es imposible que explique una primera vuelta anterior. En B debe ser posible dejar una intención en la primera visita. Para aislar el valor del resumen posterior, haz otra prueba asignada al regresar. Evalúa orientación sin flechas y tiempo de carga además del regreso.

**5 · Memoria.** Ficha PUERTO-03. Versión de umbrales 1, dominio de corrientes, economía anterior intacta, alta como origen temporal, asignación antes del primer viaje, D7 puntual como principal, fecha de corte completa y adquisición al entrar. Guarda muestras agregadas y enlaces al ensayo en el diario del juego autorizado. Estado inicial, hipótesis pendiente.

**6 · Coherencia.** La carta no desbloquea la red, no teletransporta a una cala sin permiso y no exige una pintura. La marca apunta a una ruta legal para el perfil. El servidor comprueba el destino. Con señal visual reducida queda una descripción textual. Si la cala desaparece se puede cambiar el destino.

**7 · Aprendizaje de errores.** Regresión PUERTO-04. Un jugador gana 450 XP de golpe y recibe el resultado dos veces al reconectar. Debe conservar 450 y desbloqueos 2, 3 y 4 una única vez. Segunda regresión, quien evita marcar ruta debe poder jugar. No registres la marca como paso obligatorio que el embudo pueda completar implícitamente.

**8 · Dirección autónoma.** Primero verifica carga, destino y persistencia. Después usa un prototipo privado para comprobar que se entiende la carta. Si se autoriza un experimento, asigna por cuenta al entrar y compara D7 sobre todas las altas asignadas maduras. Vigila tiempo a primer control, uso de una ruta distinta y recuperación de datos. Ante pérdida de progreso suspende la variante y conserva registros de recuperación. Si sube el uso pero D7 es incierto, describe el hallazgo de uso y evita adjudicar un efecto de retención.

## Ruta de producción

| Fase | Evidencia para avanzar | Si falla |
|---|---|---|
| Diseño | Grafo de requisitos y simulación con dos perfiles y una ausencia | Resolver rutas bloqueadas |
| Prototipo | Segunda tarea sin tutorial obligatorio y salida segura | Revisar señales y ritmo |
| Integración | Pruebas de reconexión, guardado y eventos en entorno adecuado | Aislar la transición defectuosa |
| Piloto autorizado | Asignación, trazas y guardas verificadas antes de interpretar efectos | Pausar el análisis causal |
| Seguimiento | D1, D7 y D30 solo cuando cada cohorte madure | Mantener estado pendiente y registrar el corte previsto |
