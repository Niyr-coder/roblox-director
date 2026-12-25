# Contrato de bucle

## Qué cambia en una vuelta
- Fantasía, público, verbo, señal y decisión. ¿Qué pasa si no se actúa?
- Entradas posibles, regla de servidor, resultado percibido, recuperación y siguiente elección.
- Define qué cuenta como éxito, fallo, salida voluntaria, reintento y continuación automática.
- Qué se conserva al cortar y cómo se reanuda. Qué cambia sin moneda, calendario ni tienda.

| Escala | Entrada | Decisión | Cambio visible | Salida |
|---|---|---|---|---|
| Acción | Corriente | Carril | Posición final | Leer resultado |
| Vuelta | Farol | Guiar o corregir | Canal abierto | Elegir otra corriente o parar |
| Sesión | Canal | Ruta | Observación nueva | Guardar mapa |
| Cuenta | Mapa | Preparación | Nueva expedición posible | Volver voluntariamente |

## Registro mínimo de continuación
Usa una fila por persona seudónima, con su primera vuelta y lo que sucede justo después en una ventana completa común. No mezcles primeras rondas con intentos posteriores. Si faltan trazas, declara cobertura y aparta las ventanas desconocidas. Desde game-loops ejecuta **python scripts/loops.py** para el ejemplo incluido o añade la ruta del CSV como argumento. Python 3.10 o posterior.

| Campo | Valores y significado |
|---|---|
| key | Clave local única. Nunca nombres ni chat. |
| outcome | won, objetivo cumplido. failed, intento fallido. unfinished, sin resolver al cierre de una ventana completa. |
| choice | again, nueva vuelta elegida tras éxito. exit, salida explícita. idle, opción disponible sin elección. auto, continuación automática. retry, reintento de fallo. none, sin opción. |
| started | 1 si empezó la actividad siguiente dentro de la ventana, 0 en otro caso. Solo again, auto y retry admiten 1. |

Entre éxitos, offered suma again, exit e idle. La tasa de elección es again / offered. El indicador global divide continuaciones elegidas que empezaron entre todas las entradas. Si hay caminos sin pantalla de elección no los inventes. El conjunto de siete filas sintéticas produce dos elecciones entre cuatro oportunidades y una continuación voluntaria iniciada entre siete entradas.

## Cierre
Registra cronología, alternativa, criterio que cambiaría la decisión, resultado adverso, prueba repetible y responsable. Una tasa de repetición elevada no demuestra satisfacción.
