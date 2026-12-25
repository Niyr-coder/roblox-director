# Faro · laboratorio de navegación
Abre Faro.rbxl en una sesión separada de Studio y pulsa Play. Elige Ver ficha y pulsa Respuesta para alternar modos. El temporizador es local. Normal resuelve a los 400 ms. Rechazo habilita otro intento. Tardía señala incertidumbre al segundo y resuelve a los 2,5 s. Vuelve a la mochila antes de completar y comprueba que cambia el equipo sin recuperar la vista antigua. Otra ronda reinicia la simulación.

En esta prueba la confirmación tardía está programada. En producción sustituye los temporizadores por el adaptador de inventario, petición idempotente y lectura autorizada tras timeout. Si también falla la lectura, expón reconsulta y salida sin repetir la mutación. No uses el contador local como ID global. El ejemplo no concede objetos, no persiste y no contiene compras.

Desde esta carpeta ejecuta `lune run test.luau`, `rojo build . -o Faro.rbxl` y `lune run verify.luau Faro.rbxl`. El primer comando prueba el modelo de estado y grid. El último comprueba fuentes y compilación. La aceptación en hardware sigue siendo independiente.

## Matriz de aceptación manual
- Táctil con tamaño de texto máximo. Recorre hasta Volver y verifica que no se dispara Equipar al desplazar.
- Mando. Abre, alterna respuesta, confirma y vuelve con B. Si el menú del sistema consume B debe seguir disponible el botón visible.
- Cambio a ratón durante espera. Verifica un solo resultado y ausencia de salto de foco al llegar tarde.
- Reaparece con ficha abierta. Debe persistir una sola pantalla. Registra versión de Studio, dispositivo, tamaño, idioma, vídeo y regresión.
- En Faro.html la cuadrícula es una vista de medición en píxeles de diseño. No sustituye al emulador de Studio.
