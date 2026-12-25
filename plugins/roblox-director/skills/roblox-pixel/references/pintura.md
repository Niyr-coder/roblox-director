# Del concepto a píxeles controlados

## Diagnóstico
Amplía sin suavizado y observa varios bordes alejados. Busca un paso de cuadrícula común y un origen compartido. Si las celdas tienen anchos variables, degradados suaves o líneas que se parten a mitad de un supuesto píxel, trata el resultado como ilustración de referencia. Una imagen generada puede parecer pixel art al verla pequeña. Reducirla automáticamente puede destruir la expresión. Escoge una resolución lógica según el tamaño de uso. Prueba si el ojo, el asa o la mano sobreviven a esa escala.

## Rutas
- **Una figura sobre fondo.** Localiza silueta y huecos internos. Distingue píxeles del fondo de brillos o sombras legítimos. No elimines globalmente un color que comparta el sujeto. Examina contorno sobre blanco, negro y color del escenario. Un damero pintado no es transparencia.
- **Una lámina con varios sprites.** Marca margen exterior, separaciones y orden de lectura. Verifica cada cuadro contra la imagen. Una chispa aislada puede pertenecer al cuerpo y dos poses adyacentes pueden tocarse. Si el espaciado varía, registra x, y, ancho, alto y pivote por pieza. Recoloca sobre lienzos iguales manteniendo el apoyo, sin centrar por masa cada pose.
- **Una pose para animar.** Separa partes por articulación y orden de profundidad. Reconstruye las superficies tapadas antes de mover. Para un cofre, dibuja interior, fondo de tapa, bisagra, borde frontal y cierre. Haz girar la tapa sobre la bisagra, revisa aperturas parciales y proyecta sombra según apertura. Al cambiar la perspectiva, redibuja las caras recién visibles.
- **Concepto generado con retícula irregular.** Conserva paleta emocional, proporciones e identidad. Redibuja masas y diagonales sobre la cuadrícula elegida. Si el archivo es una captura comprimida, expresa incertidumbre sobre el color original. No inventes una separación exacta de capas a partir de una sola vista.

## Pintar una pieza original
1. Define un lienzo y un punto de registro. Para un ejemplo de 32 × 32, reserva aire para una oreja que se mueve. Prueba silueta sólida y huecos. Mantén legible la acción sin contorno decorativo.
2. Rellena masas contiguas. Corrige huecos involuntarios en contornos antes de inundar una región. Separa fondo, material local, sombra y acento. Agrupa píxeles con intención. Un píxel aislado puede ser un ojo significativo.
3. Diseña rampas de color por material. Prueba contraste en gris. Coloca sombra por orientación del plano y oclusión, evitando sombrear todas las formas desde el centro. Comparte tonos entre materiales para dar unidad.
4. Revisa escalones de diagonales y curvas. Evita dobles bordes paralelos que forman bandas. Usa tramado solo si comunica textura a tamaño real. Decide si el estilo admite suavizado manual interior. No mezcles píxeles de escalas distintas en un mismo plano sin intención.
5. Para baldosas repite una matriz de 3 × 3 y busca costuras, manchas repetidas y continuidad de sombras. Para personajes superpone poses vecinas, conserva masa craneal y revisa el apoyo de pies. Para efectos dibuja expansión y disipación con siluetas diferentes.
6. Guarda máster editable, exportación y metadatos separados. Registra qué zonas fueron reconstruidas. Si se recorta el espacio transparente, conserva el desplazamiento original y el pivote.

## Fuentes de técnica
[Pixel Joint](https://pixeljoint.com/forum/printer_friendly_posts.asp?TID=11299) para agrupación y bordes, [Lospec](https://lospec.com/pixel-art-tutorials) para contrastar técnicas y [Aseprite](https://www.aseprite.org/docs/sprite-sheet/) para organizar hojas. Las decisiones de paleta y escala dependen del proyecto.
