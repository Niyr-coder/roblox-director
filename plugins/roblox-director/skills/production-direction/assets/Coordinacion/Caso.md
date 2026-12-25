# Caso de trabajo · La montura de la laguna

Ejemplo ficticio de diseño, sin implementación ni pruebas. El encargo es planificar cómo equipar una criatura ya adquirida desde un móvil, mantener la silueta legible y recuperar el control si se interrumpe la sesión. Las referencias del ejemplo son supuestos didácticos, no observaciones de una partida.

## Decisiones compartidas

- E-regla. La premisa del ejemplo exige un derecho confirmado antes de equipar. El servidor conserva la decisión sobre disponibilidad. El menú puede cerrarse sin borrar la propiedad.
- E-forma. Hipótesis visual pendiente de buscar referencias reales. Una unión anatómica clara debería mejorar la lectura lateral. Recuperar el antecedente de Bruma sin atribuir una causa demostrada. La dirección de arte pide vista de apoyo, vista contraria y cuadro de máxima oclusión.
- E-foco. En este diseño la compra y el montaje son acciones separadas. La cámara cambia después de recibir la sesión de control. Una nueva apertura de la vista no consume la respuesta de una apertura anterior.

## Desglose y comparación

En el ejemplo JSON, contrato figura aceptado solo como premisa del ejercicio. La propuesta A monta en cuanto llega el derecho. La B conserva el botón Montar hasta una elección explícita. Con la misma audiencia y coste de navegación, se elige B porque una respuesta tardía no debe sacar al jugador de una conversación. Objeción relevante para B, un toque adicional puede ocultar que ya se recibió la criatura. Resolver con una señal persistente y accesible en el inventario.

|Rama|Salida mínima|Consumidor|Límite|
|---|---|---|---|
|Contrato|Copia, titular, disponibilidad y revisión|Vista e integración|No es una escritura de perfil|
|Anatomía|Unión de extremidad, volumen y puntos de apoyo|Animación y montura|No define propiedad ni daño|
|Navegación|Estados ausente, disponible, solicitando, confirmado y recuperable|Controlador|No concede el derecho|
|Integración|Orden de sesión, toma de cámara y desmontaje|Vehículos y QA|No se inicia Studio|
|Prueba futura|Reapertura con respuesta tardía|Usuario cuando lo autorice|Sin ejecutar|

## Relevo si cambia la referencia

Si E-forma cambia dentro de la misma revisión, retirar la aceptación del trabajo visual afectado y de su integración. Reutilizar la regla de compra y la navegación cuando no consuman esa forma. Si surge otra necesidad, por ejemplo que la miniatura coincida exactamente con el nuevo perfil, declarar E-forma también como entrada de navegación antes de replantear. El asesor no descubre dependencias omitidas.

Si hay desconexión durante la concesión, dejar el resultado económico incierto hasta obtener una confirmación del dominio competente. No volver a conceder al reconstruir la vista. La identidad de compra, la identidad de copia, la apertura de la pantalla y la época del piloto se mantienen separadas. El siguiente trabajo permitido en el ejemplo es documentar la postura de apoyo. La prueba tardía permanece pendiente.
