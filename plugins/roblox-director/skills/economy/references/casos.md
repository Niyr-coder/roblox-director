# Casos y método

## Lo que se documentó en Roblox

| Fuente y observación | Qué se puede trasladar | Qué exige medir |
|---|---|---|
| [Pet Simulator 99, actualización 8](https://www.biggames.io/post/pet-simulator-99-update-8). BIG Games anunció una tasa de puesto del 1 % con tope de diez millones. | Separar velocidad de retirada y coste relativo de operaciones grandes. A 2.000 millones, ese tope representaría 0,5 %. | Histograma de importes, operaciones fuera del puesto y ahorro de principiantes. El anuncio no prueba que se estabilizaran los precios. |
| [Adopt Me!, cambios de intercambio](https://www.playadopt.me/news/trade-changes-and-scam-prevention-update). Incluyó preguntas de seguridad, historial, denuncias y acceso diferenciado por rareza. | Una licencia apoya el aprendizaje. Mantén además versión de oferta y trazabilidad. | Comprensión ante una oferta nueva, abandonos y denuncias por mil operaciones. Un aumento de denuncias puede indicar mejor acceso al reporte. |
| [DOORS, Evade y Tower Defense Simulator](https://create.roblox.com/docs/production/game-design/monetization-foundations). Roblox ilustra utilidad de la linterna, un consumible y una apariencia duradera respectivamente. | Elegir un momento para demostrar utilidad y distinguir duración de frecuencia de compra. | Si la persona explica el beneficio antes de confirmar y si lo utiliza después. Estas capturas no establecen cuánto vende cada juego. |
| [Jailbreak y Bot Clash Simulator](https://create.roblox.com/docs/production/game-design/monetization-foundations). Creator Hub presenta recorridos de temporada y recompensas. | Mostrar meta, pista gratuita y contenido obtenido hasta hoy. | Llegadas tardías, coste de recuperar semanas y tasa de reclamación real. |
| [Adopt Me!, anuncio de Pets Plus](https://www.playadopt.me/news/the-games-pets-plus) y [diseño de suscripciones](https://create.roblox.com/docs/production/game-design/subscription-design). El nombre de un club identifica una propuesta comercial del juego. | Distinguirla de Roblox Plus, programa de plataforma. | Coste de entregar cada mes, uso por ciclo y proporción de renovaciones sobre quienes ya podían renovar. |

Los cambios históricos pueden diferir de las versiones actuales. No se realizaron compras ni se accedió a datos internos de estos estudios.

## Qué aporta la investigación externa

- [Experimento de dotación monetaria, PLOS ONE](https://journals.plos.org/plosone/article?id=10.1371%2Fjournal.pone.0186407). En ese entorno, cambiar la dotación alteró demanda monetaria y precios. En un tycoon con precios fijos estudia primero el tiempo de acceso. Solo un mercado con precios variables permite observar el mismo canal de ajuste.
- [Intervenciones en Old School RuneScape](https://arxiv.org/abs/2210.07970). El estudio distingue impuesto y retirada de objetos. Halló inflación en artículos de lujo asociada a la retirada sin el descenso de volumen que podría suponerse. No adoptes una tasa universal. Observa también sustitutos y disponibilidad.
- [Metaanálisis de compras virtuales](https://www.sciencedirect.com/science/article/pii/S0747563217300547). Las asociaciones entre actitudes, uso y compra dependen del contexto. Entrevista a quien usa un cosmético y a quien lo descarta. Evita inferir satisfacción del gasto.
- [Revisión de arquitectura de decisiones, CMA](https://www.gov.uk/government/publications/online-choice-architecture-how-digital-design-can-harm-competition-and-consumers/evidence-review-of-online-choice-architecture-and-consumer-and-competition-harm). Audita jerarquía, fricción de salida y presentación del precio. Para reglas de Roblox prevalece su [guía comercial](https://create.roblox.com/docs/production/monetization).

## Proyecto de ejemplo · El puerto de los faroles

**Encargo**. Diseñar una primera mejora de pesca que se consiga jugando y una compra opcional que se entienda desde el muelle. Todos los datos siguientes son ficticios.

1. **Investigación**. Contrasta la linterna de DOORS con una apariencia duradera. En el prototipo pregunta si el farol parece cambiar la captura. Hipótesis rival, que solo importa a quien puede mostrarlo a amistades.
2. **Creatividad**. A ofrece un casco de barco lacado con reflejos. B ofrece una estela que se dibuja al atracar. C ofrece más capturas. C modifica producción y compite con la primera mejora. Simula C antes de descartarla.
3. **Criterio**. La red cuesta 96. Se parte de cero, cada salida dura 90 s. Un acierto paga 40 menos 6 y un fallo no cuesta nada. Con probabilidad 0,75 independiente, la mediana llega en cuatro salidas y el P90 en seis. Si C duplica el premio antes del descuento, bastan dos aciertos de 74. Cambia lo que dura la primera etapa. Prioriza A si B tapa la zona de atraque.
4. **Autocrítica**. Al 50 % de acierto, tras seis viajes solo llega el 65,625 %. Una mediana global favorable puede esconder dificultad. Prueba practicar el lanzamiento sin coste frente a obtener material parcial por fallo. Compara el siguiente viaje sin ayuda. No vendas la solución al atasco.
5. **Memoria**. Registra decisión PUERTO-01, versión de tasas, motivo para descartar C, capturas de prueba y pregunta abierta sobre visibilidad. Deja las mediciones de jugadores como pendientes.
6. **Coherencia**. El pase de acabado permite elegir y reaplicar la pintura. Misma velocidad, colisión, capacidad y tasa. Precio dinámico, vista previa en calidad baja y verificación de titularidad en servidor. El pase no usa el recibo de consumibles.
7. **Aprendizaje**. Regresión PUERTO-02. Una versión cobraba seis antes de zarpar. Con saldo inicial cero nadie podía jugar. Conserva el caso en el simulador y prueba primer fallo, reentrada y segundo intento. Ejecuta también el caso de error al verificar el pase.
8. **Dirección autónoma**. Primero demuestra que se puede salir y volver sin gastar. Después prueba legibilidad y uso voluntario del acabado en prototipo privado. Solo entonces evalúa versión comercial. Si suben las compras mientras cae el progreso, revisa selección de jugadores, dificultad y transparencia antes de expandir.

**Decisión provisional**. Prototipar A y mantener la red fuera de la tienda. Revisar si quienes prueban el acabado no logran distinguirlo al navegar. En ese caso, comparar con B al atracar, sin añadir efectos durante la pesca.
