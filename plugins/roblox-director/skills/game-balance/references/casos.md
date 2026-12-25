# Casos y protocolo de las ocho capacidades

## Qué se observó y qué falta probar

Cada fila recupera una fuente pública de un estudio, desarrollador o Roblox. El análisis propuesto es propio. Las notas describen versiones concretas y no documentan necesariamente el estado actual. Las demás fichas de juegos del manual son puntos de comparación de género, no acceso a código, ingresos o telemetría de sus autores.

| Evidencia pública | Implicación de diseño | Prueba transferible |
|---|---|---|
| [Weapon Frenzy · notas de alfa](https://devforum.roblox.com/t/weapon-frenzy-alpha-release-changelog/4911492) | La G36 pasó de 21 a 20 de daño junto a cambios de recarga, velocidad, dispersión, alcance y otras propiedades. No se puede atribuir un resultado posterior a una sola variable. | En un escenario ficticio de 101 de vida, 21 exige cinco impactos y 20 exige seis. Repite con distancia y precisión variables antes de elegir el parche. |
| [Defend the Train · versión 0.3.1](https://devforum.roblox.com/t/defend-the-train-version-031/1785197) | La corrección de modificadores de daño afectaba tanto al tren como al jugador. Arreglar una regla puede cambiar la dificultad efectiva. | Ejecuta la misma oleada con ambos receptores. Compara golpe bruto, modificadores, mitigación y pérdida final antes de ajustar vida. |
| [Banning Simulator X · registro de cambios](https://devforum.roblox.com/t/banning-simulator-x-changelog/1751871) | Las notas describen una reducción de la potencia de mascotas de Robux tras comentarios de la comunidad. No documentan por sí solas el efecto en equidad. | Contrasta progreso gratuito, progreso con mascota, competición y promesas de propiedad. Para una nueva colección ensaya ventajas de expresión sin cambiar la clasificación. |
| [Pet Simulator 99 · actualización 51](https://www.biggames.io/post/pet-simulator-99-update-51) | Introdujo tres jefes con botín propio, tramos de progresión y mejores recompensas en modo heroico. | Calcula victorias por hora y recompensa neta incluyendo fallos, reintentos y espera. Comprueba también si cada dificultad enseña una habilidad. |
| [Adopt Me! · Stormy Ducky Drama](https://www.playadopt.me/news/stormy-ducky-drama-notes) | La nota publica cuatro resultados con 82,5 %, 12 %, 5 % y 0,5 %. | Los pesos enteros 165, 24, 10 y 1 sobre 200 reproducen esos porcentajes. Si los ensayos fueran independientes y las tasas constantes, tras 100 intentos la probabilidad de seguir sin el resultado del 0,5 % sería aproximadamente 60,58 %. Esta cuenta condicional no afirma cómo funciona internamente el juego. |
| [Adopt Me! · Monkey Fairground](https://www.playadopt.me/news/monkey-fairground-update-notes) | La descripción histórica de una caja en Bucks separaba un personaje garantizado y dos objetos. | Modela la parte fija y cada espacio variable. No inventes independencia entre espacios, ni presupongas que una moneda interna excluya las reglas de azar pagado. |
| [Jailbreak y Dragon Adventures · Creator Hub](https://create.roblox.com/docs/production/game-design/season-pass-design) | Roblox muestra niveles, recompensas finales y cadencias de misiones. | Comprueba qué se puede obtener entrando tarde y cuándo se puede usar el premio final. Separa reclamación, entrega y equipamiento. |

## Investigación aplicada

- [Hernandez y colaboradores · metajuego](https://ieee-cog.org/2020/papers/paper_100.pdf). Representar relaciones objetivo entre estrategias permite diseñar ventajas intencionales. Un modelo solo reproduce las estrategias que se han incluido. Busca contraejemplos humanos y ajusta la matriz por mapa.
- [TrueSkill · Microsoft Research](https://www.microsoft.com/en-us/research/publication/trueskilltm-a-bayesian-skill-rating-system-2/). La incertidumbre es una dimensión de la estimación de habilidad. En Roblox, consulta aparte [señales de matchmaking](https://create.roblox.com/docs/matchmaking/attributes-and-signals) para saber qué se puede configurar.
- [Hunicke y Chapman](https://www.cs.northwestern.edu/~hunicke/pubs/Hamlet.pdf) y [presentación técnica de Valve](https://cdn.akamai.steamstatic.com/apps/valve/2009/ai_systems_of_l4d_mike_booth.pdf). Diferencia adaptar el reto de regular la frecuencia de encuentros. Una pausa bien situada puede recuperar margen sin modificar el daño anunciado.
- [Wang y Sun](https://dl.digra.org/index.php/dl/article/view/594) proponen clasificar recompensas y estudiar su significado social. [Deci, Koestner y Ryan](https://pubmed.ncbi.nlm.nih.gov/10589297/) analizaron el tipo y las condiciones del incentivo. [Cerasoli y colaboradores](https://pubmed.ncbi.nlm.nih.gov/24491020/) distinguen calidad y cantidad de desempeño. No se deriva de estos estudios que toda recompensa ayude o perjudique. Ensaya una versión con información de dominio y otra con la misma información más un objeto. Compara tanto ejecución como elección posterior sin premio adicional.
- [Revisión de investigación sobre cajas de botín](https://pubmed.ncbi.nlm.nih.gov/35085370/). Las asociaciones observadas justifican prudencia, no predicciones individuales de conducta. Para el diseño inicial usa una vía gratuita o selección directa. Las políticas de [azar pagado](https://create.roblox.com/docs/production/monetization/paid-random-items) y [PolicyService](https://create.roblox.com/docs/reference/engine/classes/PolicyService) requieren revisión al desplegar.

## El puerto de los faroles · El guardián del arrecife

Extensión ficticia del puerto. Se mantiene la red de 96 monedas, el cosmético del casco y el aprendizaje de corrientes. El nuevo encuentro permite ganar un farol ornamental. Todas las cifras siguientes son supuestos. No hay que gastar Robux, comprar equipo ni iniciar sesión en fechas consecutivas.

**1 · Investigación.** Recupera la primera acción del puerto. El jugador ya ha aprendido a elegir un carril según la dirección de la corriente. El jefe exige leer esa misma relación para desviar una ola. Si fallan, separa señal invisible, falta de tiempo y elección errónea del carril.

**2 · Creatividad.** A sube vida. B mantiene vida e invierte una corriente después de una demostración segura. C deja escoger entre cubrir al equipo o activar una baliza. A prolonga la exposición. B exige transferencia. C añade coordinación. Para comprobar aprendizaje individual empieza con B y deja C para prueba grupal.

**3 · Criterio.** El primer diseño usa cinco oportunidades de desvío y requiere al menos tres aciertos. Si cada ocasión fuera independiente y la probabilidad individual de acertar fuera 0,7, la probabilidad de superar la prueba sería 83,692 %. Resulta de sumar exactamente tres, cuatro y cinco aciertos. Con p = 0,5 baja a 50 %. El modelo no incorpora aprendizaje, cansancio ni latencia. Sustituye p por tasas observadas por fase antes de fijar el objetivo.

**4 · Autocrítica.** Dos dificultades comparables. En normal se gana el 80 % de los intentos y se reciben cuatro fichas por victoria. En heroico, 50 % y nueve fichas. Si cada intento completo dura dos y cuatro minutos respectivamente, producen 96 y 67,5 fichas por hora. Para igualar 96 con la misma duración y probabilidad, heroico necesita 12,8 fichas por victoria, es decir, 13 si solo se permiten enteros y se quiere al menos esa tasa. Otra solución es una variante estética reconocible, sin desplazar la progresión base. Ambos modos se evalúan también por disfrute.

**5 · Memoria.** PUERTO-07. Anota versión, dificultad, oportunidades válidas, desvíos acertados, tiempos de éxito y fallo, integrantes, uso de ayuda, premio, operación y resultado. Conserva datos agregados y una traza sintética para reproducir fronteras. No atribuyas valor real a los ejemplos.

**6 · Coherencia.** Cada victoria válida garantiza fichas y una oportunidad gratuita de obtener el farol de un conjunto de recuerdos. Para el ejemplo didáctico la pieza tiene 5 % y se garantiza como máximo en la victoria 20 desde el reinicio del contador. El contador está compartido entre modos y separado por cuenta. Las fichas tienen otras utilidades. La red, la pintura y el farol no cambian la velocidad. La celebración puede omitirse. La presentación nunca provoca otra tirada.

**7 · Aprendizaje de errores.** Regresión PUERTO-08. Tras 19 fallos de botín, dos respuestas del mismo combate llegan a servidores distintos. Solo una transición persistida puede registrar la victoria, el farol, el nuevo contador y el ID. Reproducir la solicitud debe recuperar el mismo resultado. El modelo Luau comprueba la transición pura del coleccionable local. El abono de fichas y la exclusión entre servidores deben integrarse y probarse en el sistema real.

**8 · Dirección autónoma.** Primero prueba la señal y el desvío sin efectos ornamentales. Después compara normal y heroico con la misma población y alterna orden. A continuación ensaya el premio con una ruta alternativa de elección directa. Si la variante más llamativa reduce el reconocimiento del siguiente peligro, mueve la celebración al muelle. Si hay pérdida o duplicado, detén nuevas concesiones afectadas, conserva el historial y concilia antes de reabrir.

## Lista de entrega para el equipo

| Responsable | Resultado exigible | Evidencia antes de avanzar |
|---|---|---|
| Diseño | Parámetros, alternativas y condiciones de victoria | Caso justo por debajo y por encima de cada umbral |
| Mundo y arte | Carriles, volumen de peligro y contraste del farol | Reconocimiento sin audio y en calidad baja |
| Gameplay y datos | Decisión de servidor y entrega recuperable | Reintento, salida simultánea y respuesta tardía |
| UI y sonido | Señal previa, resultado y resumen de premio | Omitir presentación conserva inventario |
| QA y LiveOps | Registro de versión, comparación y regreso seguro | Incidente ensayado y criterio de revisión definido |
