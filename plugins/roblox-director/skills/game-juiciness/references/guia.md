# Game Feel, Juiciness y Feedback

Sensación de control, impacto, VFX, SFX, cámara, respuesta háptica y accesibilidad. Diseña y mide la intensidad del feedback.

## Sensación de control

Game feel abarca cómo se mueve y responde el juego. Juiciness añade respuestas expresivas a una acción. Mide muestreo de entrada, reacción local, inercia, frenado y recuperación antes de adornar. Un movimiento torpe sigue siendo torpe aunque deje una estela.

**Aplicación.** En pesca, la caña se tensa al mantener pulsado. El indicador responde al soltar. El pez aparece solo al validar la captura. Compara una curva lineal con una que desacelera cerca del objetivo y conserva idéntica tolerancia.

**Prueba.** Graba dedo o tecla y pantalla. Cuenta fotogramas hasta el primer cambio y registra FPS. Separa la latencia visual del tiempo de red. Repite sin partículas y con dispositivo de gama baja.

[Fisch](https://www.roblox.com/games/9050835756/Fisch) · [GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton) · [The effects of juiciness in an action RPG](https://www.sciencedirect.com/science/article/pii/S1875952118300879) · [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler)

## Capas de impacto

Clasifica intención, anticipación, contacto, consecuencia y reposo. Define una señal principal por fase. Para un primer ensayo usa presión inmediata, acento de 80 ms, expansión de 160 ms y salida de 240 ms tras confirmar. Son valores para comparar y se interrumpen ante una acción prioritaria.

**Aplicación.** Una semilla hunde la tierra, una hoja sale del mismo punto y una pequeña nube cae siguiendo gravedad. Ancla sombra, dirección, perspectiva y profundidad a la superficie. Una chispa flotando sobre la pantalla no explica dónde ocurrió.

**Prueba.** Alterna versión base, solo contacto y versión completa. Pregunta qué cambió y en qué parcela. Si desaparece el objetivo bajo el efecto, reduce duración, cobertura y opacidad antes de tocar la recompensa.

[Grow a Garden](https://www.roblox.com/games/9254131015/Grow-a-Garden) · [TweenService](https://create.roblox.com/docs/reference/engine/classes/TweenService) · [UI animation/tweens](https://create.roblox.com/docs/ui/animation) · [Improve performance](https://create.roblox.com/docs/performance-optimization/improve)

## Peso, cámara y pausa

Usa anticipación y desplazamiento del objeto para sugerir masa. Un golpe fuerte admite reacción secundaria más larga. Una pausa visual se aplica a la presentación local elegible. Congelar simulación o retrasar entrada en un combate compartido altera la regla.

**Aplicación.** En un constructor, una tabla encaja con un toque seco. Al botar el barco la estructura baja, rebota y estabiliza. Reserva el encuadre amplio para la botadura. Si hay vibración o sacudida, limita amplitud y restaura la cámara al interrumpir.

**Prueba.** Prueba diez impactos por segundo y una transición a espectador. Exige horizonte estable al terminar, puntería intacta y ausencia de acumulación. Ofrece alternativa sin sacudida ni destellos.

[Build A Boat For Treasure](https://www.roblox.com/games/537413528/Build-A-Boat-For-Treasure) · [Accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility) · [Animation events](https://create.roblox.com/docs/animation/events) · [Animator](https://create.roblox.com/docs/reference/engine/classes/Animator)

## Sonido y háptica

Separa señales funcionales, ambiente y celebración. El ataque indica contacto, el cuerpo comunica material y la cola da escala. Agrupa sonidos simultáneos, limita voces y reduce elementos decorativos ante una alerta. La háptica es opcional y necesita comprobar compatibilidad del dispositivo.

**Aplicación.** Madera y metal comparten momento de contacto, cambian timbre. Un aviso de peligro tiene forma propia en pantalla. Para colección múltiple usa una frase sonora por lote y un contador exacto. No reproduzcas la cola al reconectar.

**Prueba.** Escucha con altavoz móvil, auriculares y silencio. Simula varias fuentes a la vez y verifica que no se oculte una alerta. Detén vibración y sonidos en salida, muerte y cambio de ronda.

[Audio objects](https://create.roblox.com/docs/audio/objects) · [Accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility) · [Animation events](https://create.roblox.com/docs/animation/events)

## Intensidad y economía de atención

Distingue frecuencia de valor. Lo repetido necesita poca ocupación de pantalla. Reserva cambios de plano para hitos voluntarios y permite omitirlos. Estima emisores activos como frecuencia por duración media, agrega picos simultáneos y mide sobre el dispositivo objetivo.

**Aplicación.** Con ocho acciones por segundo y una cola de medio segundo hay unas cuatro colas superpuestas por actor en régimen estable. Veinte actores cercanos pueden producir ochenta. Agrupa por zona y reduce efectos lejanos manteniendo las señales de peligro.

**Prueba.** Mide tiempo de fotograma en una ráfaga, coste de transparencia y crecimiento de instancias tras terminar. Compara calidad completa, reducida y sin decoración. El contador debe coincidir en todas.

[Improve performance](https://create.roblox.com/docs/performance-optimization/improve) · [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler) · [Test on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)

## Experimento de satisfacción

Un estudio de RPG comparó cuatro intensidades de feedback. Adopta la pregunta experimental sin trasladar un óptimo universal a Roblox. Mantén premios y dificultad constantes. Alterna orden entre participantes y registra preferencia, precisión, comprensión, cansancio y abandono.

**Aplicación.** En Prisma compara contador, contador con acento y celebración ampliada. Pide identificar acierto, fallo y causa del bloqueo. Repite tras varias rondas. Si mejora la primera impresión y empeora la precisión sostenida reserva el acento para hitos.

**Prueba.** Define antes de observar qué deterioro de control invalidaría una variante. Segmenta por dispositivo y preferencia de movimiento. No declares victoria por una sesión más larga si aumentaron los errores.

[The effects of juiciness in an action RPG](https://www.sciencedirect.com/science/article/pii/S1875952118300879) · [Experiments](https://create.roblox.com/docs/production/experiments) · [Accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility) · [Custom events](https://create.roblox.com/docs/production/analytics/custom-events)
