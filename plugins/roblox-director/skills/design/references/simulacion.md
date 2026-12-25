# Laboratorio · ¿Quién queda fuera antes de jugar?

## Modelo de la ficha 08.02
Desde la carpeta de la Skill design, ejecuta la [simulación local](../scripts/economia.py). No usa red ni modifica partidas.

```powershell
python scripts/economia.py
python scripts/economia.py --inicial 12
python scripts/economia.py --inicial 12 --prob 0.5 --semilla 17
```

Cada corrida genera 10.000 trayectorias con semilla base 42 salvo indicación contraria. Cada participante simulado usa la misma secuencia de resultados en las dos variantes. Probabilidad constante e independiente de éxito de 0,75 por intento, duración de 90 segundos, premio bruto de 40, coste de 6, objetivo de saldo 96 y horizonte de 20 intentos. No hay otras fuentes de moneda. El cobro al acertar se descuenta del premio sin dejar un premio negativo.

| Saldo inicial | Cobro | Llegan a 96 | Bloqueados por saldo | Mediana de quienes llegan | P90 de quienes llegan |
|---|---|---:|---:|---:|---:|
| 0 | Antes de salir | 0 | 10.000 | Sin dato | Sin dato |
| 0 | Al acertar | 10.000 | 0 | 360 s | 450 s |
| 12 | Antes de salir | 9.401 | 599 | 360 s | 450 s |
| 12 | Al acertar | 10.000 | 0 | 360 s | 450 s |

## Lectura
Con 12 monedas y cobro previo, dos fallos consecutivos dejan el saldo a cero. La probabilidad teórica de ese inicio es 0,25² = 6,25 %. El 5,99 % observado corresponde a esta muestra finita. El resultado importante es que las dos medianas condicionadas al éxito son idénticas y ocultan el bloqueo. Por eso se debe informar cuántos se quedaron fuera. Los intentos agotados sin bloqueo se cuentan por separado.

Con descuento al éxito cada acierto aporta 34 monedas. Desde cero hacen falta tres aciertos y el número esperado de intentos sin límite es 3 / 0,75 = 4. Una simulación finita sin fallos de llegada no prueba que siempre se vaya a completar. En cambio, con coste por entrada y saldo cero la imposibilidad es determinista.

## Decisión de diseño
Para el primer bucle escogería una ruta siempre accesible. Si importa que una expedición cueste recursos, probaría una ruta corta gratuita junto a una larga de pago en moneda del juego. Cambiar cuándo se cobra también altera el ingreso esperado. Para comparar retención de manera causal hay que controlar esa diferencia y medir el comportamiento real. El simulador no modela aprendizaje, aburrimiento, compras ni abandono voluntario.
