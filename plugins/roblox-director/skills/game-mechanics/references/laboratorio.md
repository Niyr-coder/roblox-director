# Laboratorio de reglas en Luau

Desde game-mechanics con Lune instalado, ejecuta el [banco de pruebas](../scripts/test_rules.luau) contra [Rules.luau](../assets/Rules.luau).

```powershell
lune run scripts/test_rules.luau
```

El módulo contiene funciones puras de cálculo y controladores con estado en memoria. Son prototipos para aislar reglas. No gestionan RemoteEvents, animaciones, persistencia ni permisos de una experiencia publicada.

## Permiso de salto
Rules.jump(gracia, memoria) devuelve una función que procesa milisegundos enteros no decrecientes y eventos land, leave, press, tick o reset. Una pulsación consume un permiso de apoyo. El límite temporal es inclusivo. Un segundo aterrizaje sin separación no restaura el salto. El controlador real debe convertir contactos físicos en transiciones estables y entregar una pulsación por intención.

- land 0, leave 20, press 120, con 100 ms de gracia. Se acepta porque han pasado exactamente 100 ms.
- Con los mismos eventos, press 121 queda fuera. Si se aterriza en 241 y hay 120 ms de memoria, se consume una vez al aterrizar.
- reset limpia estado al reaparecer. En Studio revisa plataformas móviles, techo bajo y cambio de dispositivo, que este modelo no representa.

## Reserva compartida
Rules.bridge(1) devuelve una función que recibe tiempo, actor, operación y ticket opcional. La reserva devuelve estado, saldo y número de versión. El intento de commit o cancel necesita al mismo actor y la versión vigente. La reserva dura 2.000 ms en este ejemplo. En el límite exacto caduca. Solo committed puede disparar una consecuencia nueva, built indica que ya estaba construido.

Caso de regresión descubierto durante la revisión. A reserva, cancela y vuelve a reservar. Si una confirmación antigua de A llegara tarde, comprobar únicamente el nombre del actor aceptaría la orden equivocada. El número de versión separa ambos intentos. El banco prueba tanto confirmación como cancelación obsoletas. La versión pertenece a una instancia del controlador. Si se reutiliza una ruta entre rondas, añade un identificador de ronda y objetivo independiente.

Para integración, usa tiempo y actor determinados por servidor, valida tipos, permisos, distancia, existencia, coste y frecuencia antes del controlador. Filtra solicitudes fuera de ronda y limpia al salir. No confíes en un ticket como identidad ni en un valor de reloj aportado por el cliente. Usa [seguridad de Roblox](https://create.roblox.com/docs/scripting/security/client-server-boundary).

## Garantía de recompensa gratuita
Rules.drop(fallos, probabilidad, límite, muestra) recibe una muestra en el intervalo desde cero incluido hasta uno excluido. En el intento límite concede el objeto y reinicia el contador. Si hay probabilidad p = 0,1 y garantía en el décimo intento, la probabilidad de llegar sin éxito hasta ese intento es 0,9⁹, aproximadamente 38,74 %. En el décimo intento el éxito condicional es seguro. No confundas estas dos cifras.

El cálculo recibe muestras controladas para ser comprobable. No es un generador ni gestiona el guardado. Mantén recompensa y contador en una misma resolución recuperable. El caso estudiado es gratuito. Revisa [la política de Roblox](https://create.roblox.com/docs/production/monetization/paid-random-items) antes de considerar cualquier vínculo con pago.

## Paso a Studio
Con una copia privada, prueba dos clientes, cambio de ronda y reconexión. Captura el orden de acciones, el estado de servidor y lo que cada cliente mostró. Repite con [Network Simulator](https://create.roblox.com/docs/studio/network-simulator). Para una mecánica de salto valida percepción con personas en dispositivo. Que una prueba de tiempo pase no demuestra que la tolerancia se sienta bien.
