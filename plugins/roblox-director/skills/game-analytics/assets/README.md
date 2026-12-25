# Cohortes offline · datos sintéticos
Desde esta carpeta con Python 3.10+ ejecuta

    python -B ../scripts/cohorts.py sessions.csv 2026-04-08
    python -B ../scripts/test_cohorts.py

Cada fila representa el cierre consolidado de una sesión ficticia y el mayor paso consecutivo completado. subject es un alias de laboratorio estable y session una clave única. day es la fecha UTC de inicio. arm es la asignación A o B, step va de 1 a 4, seconds es duración, earned y spent son luces, revenue son unidades monetarias ficticias enteras y error indica si hubo algún error en la sesión. El ejemplo no consume eventos privados, descargas del panel ni datos en vivo. No contiene un identificador de persona real.

Se presupone historia completa desde la primera visita y corte al final de un día con ingesta cerrada. El primer día observado hace de D0. Si falta historia hay que aportar la fecha real de alta o limitar explícitamente la interpretación. D1, D7 y D30 cuentan retorno exacto en ese día, una vez por sujeto maduro. El embudo cuenta sesiones. ARPU y ARPPU se calculan sobre toda la ventana. La comparación de brazos cuenta sujetos con una finalización en D0 en cualquier sesión, sobre todos los sujetos asignados observados. El ejemplo asume que todos entraron en la muestra, sin usuarios asignados ausentes.

Se utiliza SQLite temporal con índice, sin cargar todas las sesiones en listas de Python. Entradas iguales se deduplican y contradicciones o fechas posteriores al corte detienen el proceso. Para producción persiste la tabla canónica por acceso restringido, particiona por día y corrige cohortes afectadas por retrasos. No vuelques identificadores, texto libre ni secretos en CI.

La prueba de desajuste de muestra supone reparto 50/50 aleatorio por sujeto independiente. Usa aproximación chi cuadrado con un grado de libertad y alerta por debajo de 0,01. El intervalo aproximado del 95 % para diferencia de proporciones se omite con menos de diez éxitos o fallos en cualquier brazo o si hay desajuste. Es descriptivo y no corrige comparaciones múltiples, cortes repetidos ni efectos de grupo. Con seis sujetos no se recomienda una variante.
