# Contrato de progresión

## Pregunta y recorrido
- Juego, versión, género, objetivo del jugador y acción que se transforma.
- Perfil nuevo, veterano, regreso tras pausa y grupo de niveles distintos.
- Estado inicial, rutas alternativas, requisitos obligatorios y condiciones de salida.

| Hito | XP acumulada | Verbo | Demostración sin ayuda | Permanencia |
|---|---|---|---|---|
| Ejemplo · N2 | 100 | Reconocer corriente | Elegir entre dos canales nuevos | Cuenta |

## Comprobaciones
- Coste marginal, XP por minuto útil, preparación por sesión, esperas y progreso por visita.
- Momento de primer uso, decisión nueva, señal accesible y lectura en pantalla pequeña.
- Reconexión, duplicado, salto de nivel, premio pendiente, versión antigua y migración.
- Responsable, evidencia observada, duda pendiente y condición para revertir.

## Cómo usar el modelo local
Progress.luau recibe un perfil normalizado, generación de reinicio, clave de operación emitida por servidor, XP entera y tabla densa de umbrales acumulados estrictamente crecientes. Devuelve una copia candidata, el estado y niveles nuevos. Una operación repetida debe conservar la misma cantidad. La clave incluye la identidad de la concesión y debe ser estable durante reintentos. Cada generación debe gestionar sus propias claves.

Los índices de nivel del ejemplo suponen una curva estable. Para cambios de contenido usa identificadores permanentes y migración explícita. En producción se exige validar origen y permisos, coordinar escrituras, controlar capacidad del historial, persistir el cambio y confirmar antes de mostrarlo. El modelo no implementa DataStore ni autoridad de red.
