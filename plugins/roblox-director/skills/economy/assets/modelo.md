# Plantilla de economía

## Contrato de recurso
- ID, versión, propietario, unidad mínima, redondeo, persistencia, máximo, tratamiento del excedente.
- Origen jugado o comprado, transferencia, conversión, caducidad y recuperación.
- Por transición, estado anterior, precondición, coste, resultado, estado posterior, clave de operación y reversión.

| Cohorte | Saldo inicial | Segundos por intento | Éxito | Premio | Coste al acertar | Coste previo | Meta | Horizonte |
|---|---|---|---|---|---|---|---|---|
| Ejemplo ficticio | 0 | 90 | 75 % | 40 | 6 | 0 | 96 | 12 viajes |

## Simulación reproducible
Desde economy/scripts ejecuta en Python **from model import model** y después **model(p=.75, start=0, goal=96, prize=40, fee=6, prepay=False, steps=12)**. Cada fila devuelve ciclo, proporción acumulada que llegó, proporción bloqueada y proporción en curso. Con prepay verdadero se exige y descuenta el coste en todos los intentos. Con falso se descuenta únicamente al acertar. La función propaga la masa de probabilidad por saldo sin muestreo. Supone intentos independientes de tasa fija, sin tiempo variable, abandono, créditos ni otras compras. El coste no supera al premio. Para otra estructura amplía el estado.

## Cierre
- P50, P90, bloqueos, fracción sin terminar, decisión alternativa y supuesto que cambia la elección.
- Conciliación por moneda, evento, transferencias y ajustes. Regresión conocida, prueba ejecutada, evidencia y siguiente acción reversible.
