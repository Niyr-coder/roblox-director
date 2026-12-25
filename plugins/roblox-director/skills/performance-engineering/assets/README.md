# Comparación de capturas

Desde esta carpeta ejecuta Python 3.10 o posterior.

    python ../scripts/frames.py --test
    python ../scripts/frames.py antes.csv despues.csv --budget-ms 16.67

Los dos CSV incluidos contienen datos artificiales para practicar. Para usar capturas propias guarda un intervalo por línea, en orden de observación y con cabecera exacta device,scene,series,ms. Usa punto decimal, tiempos positivos finitos y etiquetas no identificables. Ejemplo de serie, render_run1 o heartbeat_run1. No mezcles los dos relojes ni varias sesiones en una serie. El panel muestra resúmenes y no exporta CSV. Convierte las duraciones individuales de tu captura autorizada a este formato. Las medias o los percentiles agregados no sirven como muestras.

El comparador devuelve cantidad, duración, P50, P95, P99, máximo, porcentaje sobre presupuesto, racha máxima, cambio de P95 en ms y diferencia del porcentaje en puntos porcentuales. Positivo significa aumento. Exige las mismas etiquetas. Revisa por separado duración, condiciones térmicas, sesión, calidad y versión. Compara más de una ejecución y conserva escenas con regresión aunque el promedio general sea favorable.
