# Movimiento

Valores de partida de dotta-experiments. Ajústalos en el juego; todavía no se han ensayado en Roblox con esta forja.

| Momento | Valor |
| --- | --- |
| Entra una pieza | 0,40 s |
| Sale una pieza | 0,27 s |
| Desfase entre piezas | 0,10 s |
| Muelle de giro | rigidez 150, freno 17 |
| Muelle de retroceso | rigidez 170, freno 19 |
| Muelle vertical | rigidez 210, freno 17 |

- Arranca de golpe, llega rápido y deja peso en el último tramo.
- No hay segundo rebote.
- Se mueve la pieza que se movería en la realidad. El resto acompaña con retraso.
- Lo que cuelga llega tarde. La borla sigue a la mano, no al filo.

Aplica el muelle a `Motor6D.Transform` de cada pieza. Para el cuerpo del jugador consulta [animación](../../advanced-animation/SKILL.md).
