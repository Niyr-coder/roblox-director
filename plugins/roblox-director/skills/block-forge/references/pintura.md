# Pintura

## Rampas

Cada material es una rampa de siete tonos, de oscuro a claro. El matiz cambia por el camino: la sombra se va hacia un color frío y la luz hacia uno cálido. Una rampa que solo aclara el mismo color se ve de plástico.

Usa entre cuatro y ocho rampas. Una manda, dos acompañan y una contrasta en poca cantidad.

Estas rampas de partida son de dotta-experiments. Inclínalas al color del objeto antes de usarlas.

| Material | Tonos |
| --- | --- |
| Acero | `1d1830 3a3154 5f5680 8f86ad bdb4d3 e4dcef fffafd` |
| Oro | `2e1520 5e2c25 96522a cc8433 f0b84d ffe08a fff8d6` |
| Hierro | `120d18 1e1726 2f2538 463a50 67576f 92809a c9b8cc` |
| Pétalo | `8a2c5c c04a7e e87aa4 ff9fbe ffc3d5 ffe2ea ffffff` |
| Seda | `140a1c 26102e 401a45 62285c 8a3a73 b3528a d97aa6` |

## Reglas

- Planos grandes y tranquilos. Un pintor devuelve casi siempre el mismo tono.
- Borde superior claro y borde inferior oscuro en cada pieza.
- Unos pocos texeles distintos, agrupados de dos en dos o de tres en tres.
- El ruido en cada texel parece camuflaje. Un patrón repetido parece tela escocesa.
- El metal en reposo usa tonos medios. El tono más claro se reserva para el filo.
- Sin contornos negros.
- Un dibujo sigue la forma de su pieza. Si no se entiende qué es, simplifícalo.

## Pintores

Un pintor recibe `i, j, w, h, cara`: columna, fila desde arriba, ancho, alto y número de cara. Devuelve la rampa y un tono de 0 a 1. `liso(rampa, tono)` ya trae los bordes y un ruido suave. Empieza por él.
