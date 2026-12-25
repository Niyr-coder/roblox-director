# Cómo usar la investigación

## Preguntas antes de recomendar
Recupera el objetivo autorizado, el juego y su estado. ¿Qué conducta se intenta cambiar? ¿Quién no puede realizarla? ¿Qué se perdería al simplificarla? ¿Qué respuesta cabe obtener con una prueba local y cuál exige observar a personas? Si falta información, separa hipótesis y hechos. No conviertas una sugerencia del manual en requisito del creador.

## Lectura crítica de fuentes
- **Roblox Creator Hub.** La documentación de plataforma fundamenta las APIs, el comportamiento del panel y las condiciones aplicables. Los consejos de diseño del mismo sitio son recomendaciones. Verifica de nuevo precios, permisos, elegibilidad, formatos y publicación antes de una acción real.
- **Diseño y motivación.** [MDA](https://aaai.org/papers/ws04-04-001-mda-a-formal-approach-to-game-design-and-game-research/) permite pasar de una regla a la conducta que puede producir y a la experiencia que se quiere provocar. [Przybylski, Rigby y Ryan](https://journals.sagepub.com/doi/10.1037/a0019440) ofrecen un marco motivacional. Ninguno proporciona una fórmula para garantizar D1.
- **Aprendizaje.** [Andersen y colaboradores](https://grail.cs.washington.edu/wp-content/uploads/2015/08/andersen2012tio.pdf) estudiaron tutoriales en tres juegos con más de 45.000 participantes. La utilidad dependía de la complejidad. Antes de imponer una explicación, identifica si el usuario desconoce la regla, no encuentra el control o carece de una meta.
- **Experimentación.** [Microsoft Research](https://www.microsoft.com/en-us/research/articles/data-quality-fundamental-building-blocks-for-trustworthy-a-b-testing-analysis/) advierte de problemas de calidad en pruebas controladas. Revisa el reparto esperado y el registro de exposición. [Roblox Experiments](https://create.roblox.com/docs/production/experiments) describe las capacidades del producto para pruebas en juego y emparejamiento. Una comparativa temporal de portadas no hereda por ello asignación aleatoria.
- **Transferencia.** El [estudio de Dow y colaboradores](https://hci.stanford.edu/publications/2010/parallel-prototyping/ParallelPrototyping2010-final.pdf) inspira explorar opciones en paralelo. Su trabajo con anuncios no prueba un efecto en mascotas o niveles. [Valve](https://cdn.steamstatic.com/apps/valve/2007/NPAR07_IllustrativeRenderingInTeamFortress2.pdf) muestra cómo relacionar lectura de silueta e iluminación. Transfiere principios y prueba tu propio arte.
- **Fichas públicas.** Las observaciones de los 28 comparables proceden de sus descripciones públicas. Cada propuesta, precio hipotético, prueba y oferta sugerida es propia del manual. No infieras algoritmos internos, ingresos, edades ni retención de la descripción o de una cifra acumulada de visitas. El género es una perspectiva de análisis y puede solaparse con otros.
- **Alcance de los enlaces.** Las fuentes de cada tema respaldan el contexto o el método indicado por su título. Las recomendaciones concretas, prototipos y criterios de descarte son síntesis que deben probarse. El alcance enumera también variables para profundizar al aplicarlo a un proyecto. Cuando se cite una afirmación puntual, abre la fuente y localiza el apartado exacto.

## Ocho capacidades en una misma decisión
Caso de trabajo original. Una cría señala con las orejas y se quiere vender un sombrero que podría ocultarlas. Todo el recorrido es una propuesta sin resultados observados.

1. **Investigar.** Consultar 09.01, 10.02, 13.01 y la regla pet.signal del proyecto si existe. Solicitar una vista lateral solo si no puede comprobarse la articulación con el material disponible.
2. **Crear.** Contrastar un sombrero alto con aberturas y una visera que se pliega al girar. La segunda alternativa cambia el movimiento y puede exigir otra animación.
3. **Decidir.** El gesto debe entenderse sin comprar. Excluir formas que lo oculten. Entre las viables preferir la que conserve identidad y menor coste de producción según el brief.
4. **Revisar.** Probar ambos giros, el salto y la lectura en teléfono sin sonido. Comparar contra la misma ruta sin sombrero, con igual cámara, versión y escala.
5. **Recordar.** Recuperar primero la decisión anterior. Registrar luego como propuesta la geometría y como observación únicamente las pruebas ejecutadas. Incluir versión y enlace a captura.
6. **Mantener coherencia.** Verificar inventario, modelo equipado, tutorial, icono y tráiler. Una imagen de tienda no debe ocultar el problema que sigue presente en partida.
7. **Aprender.** Si falla el giro izquierdo, reproducir antes de cambiar el ala. Guardar giro izquierdo como regresión y derecho como control. Reabrir la incidencia si vuelve a fallar.
8. **Dirigir.** Arte valida una silueta, después QA prueba el gesto y recién entonces se revisa la oferta. Una decisión de diseño no concede permiso para vender ni publicar.

## Procedimiento de observación
Prepara una experiencia de prueba identificada. Mantén iguales dispositivo, versión y estado inicial al comparar. No entrenes a quien debe descubrir el control. Registra primero lo que hizo y después la explicación que ofrece. Evita datos personales. En multijugador anota quién inició y quién recibió crédito.

| Indicador | Numerador | Denominador | Riesgo |
|---|---|---|---|
| Primera acción | Nuevos que ejecutan una acción válida | Todos los nuevos elegibles | Excluir fallos de carga infla la tasa |
| Activación | Nuevos que terminan un ciclo en la ventana | Nuevos elegibles de esa ventana | Un tutorial obligatorio puede inflar el resultado |
| Repetición voluntaria | Quienes empiezan una segunda vuelta opcional | Quienes completaron la primera | Ignora a quienes abandonaron antes |
| D1, D7 o D30 | Miembros que vuelven en ese día | Cohorte inicial con tiempo de observación suficiente | El canal o una versión nueva cambian la mezcla |
| Conversión de pago | Pagadores únicos | Activos únicos del mismo periodo | No explica valor ni satisfacción |
| Coste por activación | Coste del canal | Activaciones atribuibles en ventana comparable | La atribución puede ser incierta |

Para una tasa sin denominador informa «sin dato». No adoptes un porcentaje universal como meta. Define el efecto mínimo que justificaría producción, daños que impedirían lanzar, muestra según tasa base y unidad de asignación. En grupos que comparten información, explica si la unidad independiente es la persona, equipo o servidor. Si no hay muestra adecuada, reporta el patrón como observación cualitativa.

## Cierre por especialidad
El diseñador entrega regla, decisión, consecuencia y prueba. La persona o Skill que implementa especifica contratos, coste y recuperación. QA conserva evidencia. Una consulta breve puede resolverse con una ficha. Una tarea de producción requiere probar lo creado. Para Studio, usa el protocolo MCP del director. Para memoria consulta el registro vigente y no crees un segundo registro paralelo.
