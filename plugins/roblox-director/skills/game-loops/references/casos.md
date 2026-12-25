# Investigación aplicada y caso de producción

## Qué se documentó en Roblox

Los enlaces siguientes documentan ejemplos concretos. Otros juegos del manual sirven de comparables de género según sus fichas públicas. Las intervenciones propuestas son diseños originales. Una captura o una nota de actualización no demuestra una mejora de ingresos, diversión o retención.

| Referencia | Observación documentada | Experimento para otro proyecto |
|---|---|---|
| [Winds of Fortune](https://create.roblox.com/docs/production/game-design/onboarding-techniques) | Roblox separa destello de acierto, daño, salud, monedas y actualización de misión. | Apaga una capa cada vez. Pregunta si acertaron, si vencieron y qué obtuvieron. Mide también si se reconoce el siguiente peligro. |
| [Squishmallows](https://create.roblox.com/docs/production/game-design/onboarding-techniques) | La explicación de combinación se activa al disponer de dos ejemplares idénticos. | Ensaya explicar una receta al obtener materiales o al entrar en el taller. Si un material desaparece, retira la sugerencia con elegancia. |
| [Creatures of Sonaria, Jailbreak y Color or Die](https://create.roblox.com/docs/production/game-design/onboarding-techniques) | Creator Hub contrasta señales direccionales, huellas y elementos visuales destacados. | Usar el mismo recorrido con pista integrada o flecha. En el segundo cruce cambia la dirección y deja solo la pista ambiental. Cuenta orientación autónoma y exploración voluntaria. |
| [Super Striker League](https://create.roblox.com/docs/production/game-design/onboarding) | El ejemplo de Roblox muestra controles de teclado y ratón. | Enseñar una sola acción al existir oportunidad. Cambiar de teclado a mando y comprobar que cambia el aviso sin exigir reinicio. |
| [Adopt Me! · necesidades de mascotas](https://www.playadopt.me/news/pet-needs-revamp) | La actualización describió peticiones específicas tras cierta experiencia y señales sobre la mascota. | Prueba si pasar de un cuidado general a preferencias concretas crea decisiones o solo viajes. Repite con varios compañeros en pantalla para detectar ruido. |
| [Pet Simulator 99 · actualización 5](https://www.biggames.io/post/pet-simulator-99-update-5) | El estudio presentó pesca y excavación avanzadas y recursos asociados. | Compara minijuego opcional y ruta alternativa equivalente. Verifica si desplaza el núcleo porque ofrece otra experiencia o porque monopoliza un recurso. |
| [RIVALS · Nosniy Games](https://about.roblox.com/newsroom/2026/12/publish-listen-improve-the-feedback-loop-behind-creator-success) | Roblox documentó una etapa de bajo tráfico para encontrar problemas de rendimiento antes del anuncio. | Instrumenta control disponible y primera respuesta antes de evaluar la calidad del tutorial. No extrapoles una tasa de ese caso. |

## Qué aporta la investigación

- [Andersen y colaboradores, CHI 2012](https://centerforgamescience.org/files/projects/game-abtesting/chi2012/chi2012.pdf). En ocho diseños de tutorial evaluados en tres juegos con más de 45.000 jugadores, el beneficio varió con la complejidad. El aumento de tiempo detectado en el más complejo no se reprodujo como mejora significativa de engagement en los dos más sencillos. Antes de añadir una explicación obligatoria comprueba si la regla ya se descubre al intentar.
- [MDA](https://motamem.org/wp-content/uploads/2020/04/A-formal-approach-to-game-design.pdf) y [GameFlow](https://www.valuesatplay.org/wp-content/uploads/2007/09/sweetser.pdf) aportan vocabulario para describir reglas, experiencia, reto, atención y control. Úsalos para elaborar preguntas observables. Una puntuación inventada a partir de esos criterios no valida diversión.
- [Estudio de impacto en juegos de acción](https://arxiv.org/abs/2208.06155). La comparación de juegos y comentarios sugiere ensayar pausa de impacto, coherencia sonora y control de cámara. No aísla un efecto causal universal. Mantén idénticos enemigos y tiempos al comparar presentaciones.
- [Frecuencia de ayuda en aprendizaje motor](https://pubmed.ncbi.nlm.nih.gov/10975276/) y [rendimiento frente a aprendizaje](https://pubmed.ncbi.nlm.nih.gov/25910388/). Una guía continua puede resolver la práctica y crear dependencia. Comprueba recuperación sin señal instructiva y transferencia con una regla estable. Son trabajos de otros contextos y no fijan umbrales para Roblox. Mantén siempre la accesibilidad.
- [Embudos de Roblox](https://create.roblox.com/docs/production/analytics/funnel-events) y [Journeys](https://create.roblox.com/docs/production/analytics/journey-events). En el ejemplo, registrar solo entrada y partida en una secuencia entrada → práctica → partida puede dar por cumplida la práctica en el embudo. En Journeys, si hay salto directo entre etapas, la etapa intermedia se marca omitida. Mejor aún, modela en esa etapa dos rutas explícitas, práctica y acceso directo. Un salto no documentado podría ser pérdida de un evento.

## El puerto de los faroles · recorrido completo

El puerto conserva la red de 96 monedas y la pintura estética de las versiones anteriores. Este prototipo aísla la lectura de corrientes antes de añadir XP, tienda y viajes. Los datos son ficticios. No concede objetos en Roblox.

**1 · Investigación.** La primera pregunta es si el jugador entiende que la corriente desplaza su boya. Compiten dos explicaciones de fallo, desconocer la regla o confundir el destino con el lugar de salida. Observa la primera selección y pregunta después dónde esperaba terminar.

**2 · Creatividad.** A muestra una trayectoria de ejemplo. B permite intentar directamente y explica el resultado. C propone iluminar siempre la casilla correcta. La última podría resolver el primer viaje sin enseñar predicción. Ensaya A y B antes de usar C como apoyo solicitado.

**3 · Criterio.** Cada salida se elige entre tres carriles. La corriente desplaza la boya un carril. La meta es terminar bajo el farol. En la siguiente prueba cambia la dirección. La ruta directa obtiene la misma herramienta. Para el primer prototipo prioriza lectura del movimiento, un fallo informativo y libertad para salir.

**4 · Autocrítica.** Un acierto entre tres alternativas podría ser casual. Separa primer intento, resolución tras fallos y solución con pista. Añade en la siguiente prueba una meta desplazada para que memorizar un lado no baste. Una demostración vista no acredita habilidad.

**5 · Memoria.** PUERTO-05, versión 1. Anota control utilizado, dispositivo, disponibilidad real, ruta elegida, fallos, si hubo ayuda y primera nueva decisión. En el diario guarda evidencia agregada, duda pendiente y qué se preservó de la versión previa. El prototipo web elimina la traza al reiniciar.

**6 · Coherencia.** La flecha representa desplazamiento de la corriente, nunca una orden de pulsar. Texto, agua y trayectoria apuntan igual. En móvil se elige por botón, en mando se mueve el foco y se confirma. El servidor valida el carril, intento y corriente vigentes. La pintura del casco no altera el desplazamiento.

**7 · Aprendizaje de errores.** Regresión PUERTO-06. Saltar la explicación no entrega la recompensa ni elimina la boya. Una confirmación antigua tras solicitar pista se descarta. Repetir práctica por voluntad propia no vuelve a conceder el premio. Guarda además el caso de embudo que infiere una práctica inexistente.

**8 · Dirección autónoma.** Primero asegura acceso y lectura del primer resultado. Luego prueba la segunda corriente y mide una continuación voluntaria. Solo si la mecánica es comprensible añade economía y compara otra vez. Si la persona dominante del grupo resuelve por todos, separa prácticas antes de evaluar comprensión.

## Traducción del prototipo a Roblox Studio

| Fase | Qué construir en un lugar privado | Criterio para avanzar |
|---|---|---|
| Geometría simple | Tres salidas numeradas, una franja de agua, tres destinos y un farol. Mantener el avatar fuera de la trayectoria. | Desde la cámara de aparición se distinguen salida, dirección y meta en todas las pantallas admitidas. |
| Interacción | Una acción de lanzamiento con tres opciones. El cliente indica selección y espera la resolución. El servidor comprueba estado y calcula destino. | Un identificador de intento no produce dos movimientos ni dos entregas. El gesto de cerrar la guía no dispara. |
| Respuesta | Dibujar el recorrido desde el carril elegido. Marcar el destino con forma y texto. Usar sonido de agua y confirmación diferente al llegar. | La persona explica dónde terminó incluso sin volumen ni movimiento decorativo. |
| Autonomía | Cambiar corriente. Ofrecer pista bajo demanda, otra vuelta y salida explícita. | Diferenciar elección, inicio efectivo y resolución. La ayuda no bloquea progreso. |
| Medición | En Studio usar trazas locales. Con autorización y versión publicada, contrastar con eventos de servidor y destino configurado. | Ruta directa y guiada se conservan separadas. No se interpreta un fallo de telemetría como abandono. |

La demostración del HTML es determinista y sirve para inspección. Para estimar el efecto de la guía, asigna variantes antes de exponerlas, contrabalancea dirección y posición del farol y conserva la misma regla y recompensa. Quienes eligen práctica pueden diferir de quienes la saltan.
