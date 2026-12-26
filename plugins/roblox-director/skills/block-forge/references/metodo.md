# Método de construcción

## Antes del código

Completa esta frase: *es de ___, lo recorre ___ y todo se inclina hacia el ___*. En la Katana Jade es de acero frío, la recorre un dragón y todo se inclina hacia el jade.

Escribe después la lista de partes reales. Una katana tiene hoja, collar, guarda, anillos, puño, cinta, remate y borla. Cada una se construye aparte. Las que se mueven solas forman una pieza con nombre y pivote propios.

## Forma

- Pocas caras y todas planas. La silueta se entiende en negro.
- Un solo tamaño de texel en todo el objeto. Es lo que hace que parezca una sola cosa. La forja usa 20 por unidad.
- Las curvas se hacen con tramos rectos. Un borde inclinado se corta en la malla, porque dibujarlo en la textura deja dientes de sierra.
- Dos superficies nunca comparten el mismo plano. Separa cada capa al menos 0,01 unidades, o parpadeará.
- La curva general se aplica al final con `curva`. El modelo se construye recto.
- Exagera lo que cuenta la historia. Una cabeza pequeña se pierde a la distancia de juego.
- Las partes se tocan. Una criatura que abraza un objeto se apoya en él, no flota alrededor.

## Herramientas de la forja

| Función | Sirve para |
| --- | --- |
| `caja` | Bloques, cintas, dientes, ojos |
| `torre` | Anillos y cuerpos con esquinas cortadas |
| `vara` | Palos, cuernos y púas entre dos puntos |
| `tira` | Cuerpos continuos que siguen un camino |
| `cara` | Un plano suelto con su pintura |
| `poli` | Una cara que usa un dibujo grande compartido |

## Defectos frecuentes

- El rostro no se lee: ojos más grandes, pupila oscura y cejas inclinadas.
- Una zona es un bloque liso: falta un borde claro, un canto oscuro o un grabado sencillo.
- El adorno se come el objeto: quita la mitad.
- Por detrás está vacío: el jugador también lo ve.
