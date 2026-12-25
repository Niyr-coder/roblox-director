# Contrato de balance

## Hipótesis y comparación
- Versión, modo, grupo, mapa, unidad de análisis y experiencia a proteger.
- Síntoma observado, explicación rival, observación que las separa.
- Qué cambia en A y B, qué se conserva, umbral útil y condición que anula la propuesta.

| Caso de prueba | Antes | Después | Qué comprobar |
|---|---|---|---|
| Objetivo de 100, cuatro tiros por cargador | Daño 25 | Daño 24 | Recarga adicional |
| Objetivo de 96 | Cuatro impactos | Cuatro impactos | Evitar una conclusión universal |
| Primer golpe a tiempo cero | 0,75 s | 2,5 s | Intervalo 250 ms y pausa extra 1.500 ms |

## Ejecutar el cálculo
Desde game-balance con Python 3.10 o posterior ejecuta **python scripts/combat.py --hp 100 --damage 25 --mag 4 --gap 250 --reload 1500 --hit 80 --shots 100**.

- hp es vida, damage daño efectivo por impacto, mag capacidad, gap separación entre disparos en milisegundos, reload pausa extra en milisegundos, hit porcentaje entero y shots horizonte. El primer disparo se produce en cero.
- hits es el mínimo de impactos, ideal_ms el tiempo sin fallos, dps el daño por segundo sostenido ideal, p50_ms y p90_ms los tiempos de llegada del 50 y 90 % del conjunto inicial. by_limit es la probabilidad acumulada hasta el límite de disparos, de 0 a 1. None indica percentil sin alcanzar en ese horizonte.
- El cálculo propaga la probabilidad de cada cantidad insuficiente de impactos de un tiro al siguiente. No usa muestreo. Supone independencia y precisión fija. No incluye regeneración, desplazamiento de proyectil, interacción con cobertura, recargas voluntarias ni aprendizaje.
- Registra resultados del cálculo separados de las mediciones en Studio. Comprueba una partida con equipo básico, una combinación extrema, condiciones de red degradadas y un grupo desigual. Incluye abandonos al evaluar dificultad.

## Decisión
Documenta ajuste elegido, coste de oportunidad, población afectada, regresión, prueba pendiente, responsable y acción para revertir. Una configuración anterior no deshace automáticamente las concesiones del parche.
