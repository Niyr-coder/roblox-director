# Dirección de pixel art antes del primer píxel

Esta guía se aplica al crear, rediseñar o animar sprites, criaturas, armas, tiles, retratos, iconos o efectos. Para una consulta teórica responde al alcance pedido. Si el encargo es una corrección localizada, conserva los rasgos aprobados. El usuario decide cuándo se ejecutan pruebas.

## 1. Investigar de verdad
1. Lee el brief y la memoria. Extrae cámara real del juego si hay documentación, uso, resolución lógica, escala en pantalla, dirección, emoción, especie o mecanismo y restricciones. No abras Studio para averiguarlo. Marca como supuesto lo desconocido. Si el usuario aportó una imagen distingue identidad, técnica, pose y elementos accidentales.
2. Abre Pinterest en el navegador cuando se pueda investigar en la web. Busca visualmente por problema y ángulo, en español e inglés. Cambia una variable cada vez. Abre pines y sigue el enlace de origen al artista. No te quedes en los títulos del buscador. Si hay bloqueo, inicio de sesión o acceso limitado, dilo, usa búsqueda de imágenes y otras fuentes abiertas. No inicies sesión ni crees tableros públicos. Si el usuario pide trabajo sin web, usa solo lo aportado.
3. Consulta también fotografías o láminas reales para construcción, GIF o vídeo para movimiento y ejemplos de pixel art para traducción al tamaño objetivo. Busca referencias negativas, por ejemplo una unión de hombro que se pierde. Elige fuentes por lo que enseñan y no por cantidad. No atribuyas una observación a una imagen que no pudiste ver.
4. Registra autor, URL de origen, fecha de consulta, vista, acción, instante relevante, lección transferible, qué se descarta y licencia si se reutilizará el archivo. Prioriza enlaces. Un pin orienta la investigación, no concede derechos. Crea una composición propia y conserva separadas la fuente y la obra del proyecto.
5. Antes de diseñar entrega o guarda una síntesis breve con decisiones concretas. Si la consulta es únicamente de investigación, termina aquí. Si se encargó una pieza, continúa con la creación dentro del alcance, sin ejecutar pruebas.

## 2. Consultas que cambian la decisión

| Pregunta | Punto de partida visual | Qué registrar |
|---|---|---|
| ¿Dónde nace la pata? | [Pinterest · anatomía de zorro de perfil](https://www.pinterest.com/search/pins/?q=fox%20hind%20leg%20anatomy%20side%20view) | Escápula, volumen de cadera, codo, rodilla, corvejón y apoyo. |
| ¿Qué se mueve primero? | [Pinterest · trote lateral](https://www.pinterest.com/search/pins/?q=quadruped%20trot%20cycle%20side%20view%20breakdown) y [placa 705 de Muybridge](https://www.nga.gov/artworks/221203-plate-number-705-dog-trotting-mastiff-dread) | Contacto, compresión, vuelo y recuperación. Un mastín informa del patrón, no de las proporciones de un zorro. |
| ¿Cómo se ve desde arriba? | [Pinterest · NPC de ocho direcciones](https://www.pinterest.com/search/pins/?q=top%20down%20pixel%20art%208%20direction%20walk%20cycle) | Superficie visible de cabeza, hombros y pies. Qué desaparece en espalda. |
| ¿Cómo distinguir materiales? | [Pinterest · metal, cuero y tela](https://www.pinterest.com/search/pins/?q=pixel%20art%20material%20study%20metal%20leather%20cloth) | Anchura del brillo, sombra proyectada y espesor, sin copiar ornamentos. |
| ¿Cómo encaja un edificio? | [Pinterest · arquitectura dimétrica](https://www.pinterest.com/search/pins/?q=dimetric%202%3A1%20pixel%20art%20building%20tiles) | Pendiente, módulo, altura de puertas, uniones y oclusión del avatar. |
| ¿Cómo expresar impacto? | [Pinterest · cuadros de efectos](https://www.pinterest.com/search/pins/?q=pixel%20art%20impact%20fx%20frame%20by%20frame) y [Saint11](https://saint11.art/blog/pixel-art-tutorials/) | Anticipación, masa principal, ruptura y disipación. Separar la zona dañina del adorno. |
| ¿Qué paleta se ajusta al mundo? | [Lospec DB16](https://lospec.com/palette-list/dawnbringer-16) y [ENDESGA 32](https://lospec.com/palette-list/endesga-32) | Seleccionar relaciones de valor y contraste según el fondo del juego. Registrar autor y condiciones de la paleta elegida. |

Amplía la consulta con resolución, cámara y material. Para una espada busca también empuñaduras reales, manos cerradas y arcos de movimiento. Para una criatura alada busca articulaciones, plegado y cambio de superficie en cada golpe de ala. Para agua busca frente de ola, espuma y reflejo en perspectivas equivalentes. Evita inferir la técnica de un proceso solo por su acabado.

## 3. Plano de construcción y ángulos
- **Perfil.** Traza línea dorsal, eje de hombro y pelvis. Dibuja el miembro lejano, después masa de tronco y miembros cercanos como un volumen, luego sombras de oclusión. La zona de unión solo tiene línea cuando se justifica por solapamiento. Negro alrededor de cada elemento produce el efecto de pegatina.
- **Tres cuartos.** Dibuja ejes de cara, caja torácica y pelvis en el mismo espacio. Comprime el lado lejano, deja que el hocico oculte el ojo si corresponde y desplaza los pies en profundidad. Conserva una referencia clara del suelo.
- **Frente y espalda.** Cambia solapamientos de hocico, cuello, equipo y cola. Define lado anatómico de insignias y herramientas. No espejes automáticamente texto, cicatrices, luz lateral ni la mano que porta el arma.
- **Vista elevada.** Acuerda cuánto plano superior se ve. Usa el punto entre apoyos como pivote de suelo y trata la altura visual por separado. En cuatro u ocho direcciones conserva volumen aparente, distancia recorrida por paso y fase al girar.
- **Dimétrica.** Fija la escalera 2:1 si es la convención del tileset. Define altura vertical por piso, sombra y orden de dibujo. Una rotación libre de un PNG no reconstruye las caras ocultas.
- **Icono.** Separa encuadre de inventario y sprite de mundo. El primero puede exagerar el rasgo distintivo. El segundo debe explicar orientación, contacto y volumen. No incrustes cantidad, precio o rareza variable en el dibujo.

## 4. Paleta, agrupación y luz
1. Diseña dos miniaturas de masas distintas. Explica qué gana cada una a tamaño lógico. Fija una familia para sombras, una para el color local, otra para luz y un acento funcional.
2. Ejemplo de partida para Bruma. Contorno exterior #17223E, oclusión #25416B, sombra #32659B, base #498ECE, rebote #86C8EF, pelo claro #D6EFF6, punta #FFF7DE, collar #ED684E y campana #FFDA65. Es una propuesta de roles derivada del proyecto. No la generalices a todo juego.
3. Cambia luminosidad, saturación y matiz de forma motivada por el ambiente. Noche fría puede agrupar los medios azules y reservar luz cálida para el faro. Para arena clara conserva contraste local en la pata blanca. Colores de peligro y recompensa requieren forma y texto alternativo.
4. Para el metal usa cambios de valor rápidos. Para pelo, mechones en grupos con dirección. Para piel suave usa masas continuas. El cuero combina borde firme y brillo amplio. Una sombra de contacto debe responder a la pieza que tapa la luz.
5. Diseña grupos antes de detalles. Controla escalones, tangencias, líneas dobles, píxeles huérfanos, banding y sombreado concéntrico injustificado. Coloca suavizado selectivo dentro del contorno. Reserva dithering para mezcla de valores o rugosidad que no robe atención. Ancla la textura al volumen.
6. Decide dónde omitir un detalle. A 16 px puede bastar una oreja y un acento. A 32 px separa gesto y miembros. A 48–64 px reserva volumen para accesorios. Son ejemplos de presupuesto, no reglas universales. [Fundamentos de Cure](https://pixeljoint.com/forum/forum_posts.asp?TID=11299) y [glosario de Saint11](https://saint11.art/blog/glossary/).

## 5. Movimiento basado en observación
- Selecciona vídeo de la acción real en una vista comparable. Si se puede observar cuadro a cuadro, anota contacto de cada pie, altura de pelvis y cabeza, desplazamiento y desfase de cola. Si solo hay imágenes fijas no inventes cadencia ni fotogramas vistos.
- Distingue paso, trote y galope por secuencia de apoyos. En trote los pares diagonales trabajan juntos. En salto separa recogida, descarga, extensión, vuelo, recepción y recuperación. Un animal pesado necesita transferencia de peso visible. Para caída ornamental no añadas peso al gameplay sin acuerdo.
- Dibuja claves como masas completas. Usa arcos desde hombro o cadera hasta el pie. Conserva el pie plantado en coordenadas de suelo durante apoyo, con tobillo flexible. La pata en vuelo debe dejar espacio al avance. Continúa el movimiento de cola después del tronco. Evita cuatro recortes desplazados rígidamente.
- Hoja de exposición por pose con duración, origen, pivote, fase, pie de apoyo, desplazamiento esperado, contacto audiovisual y condición de interrupción. Con dos píxeles por dibujo y dos pulsos a 24 Hz el avance objetivo es 24 píxeles lógicos por segundo. Convertir a studs depende de la escala del proyecto.
- Para espada, describe toma de fuerza, ataque, contacto, sobrepaso y retorno. Traza arco de punta y mano, torsión de pelvis y hombros. El rastro indica velocidad. La ventana de daño la define combate. En NPC, la dirección de mirada anticipa la elección de IA sin revelar información escondida.

## 6. De concepto a recurso
Para un recorte autorizado guarda original, caja, máscara, identificador y pivote. Si la fuente generada cambia de escala o anatomía, trata cada pose por separado. Reconstruye zonas tapadas en capa identificada. No conviertas una imagen interpolada a pixel art solo reduciendo la resolución. Documenta qué se extrajo y qué se redibujó. Consulta [la ingeniería del atlas](../../sprite-engineering/SKILL.md) para exportación y [la ficha de investigación](../assets/brief-visual.md) para la memoria.

La entrega puede incluir archivos y un plan de revisión. No ejecutes reproducción, comprobaciones automáticas, comparación renderizada, Studio ni sesiones de QA hasta que el usuario lo pida. No uses el resultado de una prueba técnica como sustituto de una decisión artística.
