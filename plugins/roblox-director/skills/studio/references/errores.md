**El usuario decide cuándo ejecutar pruebas.** Prepara guías, código y casos propuestos. «Con pruebas» significa escribirlas. No ejecutes pruebas, validadores, CI, simulaciones ni abras Studio o MCP para probar salvo petición expresa. Las instrucciones de prueba de cualquier guía describen una fase opcional. Esta regla prevalece sobre indicaciones de ejecución automática y se transmite a otros agentes.

# Aprendizaje de errores · Convertir el fallo en una prueba

## Detectar y clasificar
Una petición de cambio de gusto es una decisión de diseño. Una discrepancia con un comportamiento acordado es un posible defecto. Un informe sin reproducción sigue siendo útil, con estado abierto e incertidumbre explícita. No atribuyas intención ni culpa.

- **critical** cuando hay pérdida de datos, entrega indebida, cobro sin beneficio, privilegio incorrecto o bloqueo del ciclo esencial. Contén el riesgo dentro del alcance permitido y deja pendiente la salida afectada.
- **major** cuando falla una acción o un segmento importante, por ejemplo no poder salir del inventario con mando.
- **minor** para desajustes acotados de acabado que no bloquean interacción.

Relaciona por mecanismo, versión, lugar, entrada y fallo observable. Dos reportes de «no se abre» pueden corresponder a foco perdido o a denegación del servidor. No fusiones solo por la frase. Si el mismo mecanismo reaparece, reabre la incidencia con la evidencia nueva. Para una causa distinta crea otra y enlaza la anterior en el informe.

## Ciclo reproducible
1. Preserva el estado inicial con datos de prueba. Registra versión, condiciones, esperado, observado, alcance y modo de reproducción. Si el problema es intermitente, guarda frecuencia y condiciones. No lo cierres porque una ejecución pasó.
2. Aísla una causa con un caso reducido y un control sano. En Studio diferencia cliente, servidor, multicliente, emulación y hardware real. Para arte conserva encuadre, tamaño y gesto. Para analítica fija población y denominador.
3. Construye una prueba que falle en la versión anterior cuando sea seguro. No recrees una pérdida real. Usa una copia aislada, un registro ya disponible o una comparación visual reproducible. Si no hay evidencia del fallo previo, mantén la incertidumbre.
4. Corrige la causa más próxima y verifica el escenario original. Comprueba un caso vecino que deba permanecer válido. Si el resultado depende de una plataforma ausente, registra la prueba pendiente.
5. Conserva en el juego el test, una escena de prueba, una captura comparativa o pasos verificables. Registra versión, causa confirmada, corrección, resultado anterior, posterior y control. Si la prueba sigue fallando, revisa la hipótesis.
6. Antes del próximo cambio afín recupera también los casos verificados. Repite los relevantes según riesgo. Una incidencia repetida invita a automatizar el test o mejorar el proceso. No conviertas el gusto de un usuario o un fallo aislado en regla universal.

## Ejemplo didáctico · una oreja salta un píxel
La oreja cambia de altura al pasar de la celda 4 a la 5. Congela ambas celdas y compara pivotes, línea de ojos y apoyo. Si el desplazamiento existe en los recortes, revisa el origen del atlas. Si las imágenes coinciden y el salto solo aparece en el juego, compara posición final y escala de UI. La causa se decide con evidencia. Tras corregir, reproduce 4→5 y el control 8→1 a 1× y 3×. Registra el fotograma, la versión y el resultado. Un inspector de dimensiones por sí solo no prueba estabilidad visual.

## De incidente a aprendizaje compartido
En la revisión posterior anota impacto, detección, causa, factores que lo permitieron, qué funcionó, acción preventiva, responsable y criterio de cierre. Antes de repetir la solución en otro proyecto, demuestra que comparte la causa. El aprendizaje del plugin es recuperación de casos documentados. No entrena el modelo ni modifica las Skills de otros proyectos.

**Base documental.** [Google SRE sobre revisiones sin culpa](https://sre.google/sre-book/postmortem-culture/), [pruebas de fiabilidad](https://sre.google/sre-book/testing-reliability/), [reproducción y regresión en Testing Culture](https://www.martinfowler.com/articles/testing-culture.html) y [pruebas en Roblox Studio](https://create.roblox.com/docs/studio/testing-modes).
