# Taller de construcción, acabado y movimiento

## De lo general al detalle
1. Define cámara, horizonte, escala de objeto vecino, distancia de lectura y foco. Bloquea el objeto con volúmenes simples. Dibuja el eje principal y la superficie que soporta el peso. Comprueba que los ejes de piezas cilíndricas y las elipses de sus tapas coincidan.
2. Rellena la silueta con un tono. Conserva huecos que explican el uso, como el espacio entre asa y cuerpo. Separa formas confundidas. Si el contorno no se reconoce, corrige la masa antes de añadir adornos.
3. Traza lo que quedará detrás de piezas móviles. Rellena el volumen oculto siguiendo curvatura, veta y luz. Comprueba las posiciones extremas sin la capa delantera. No hornees sobre el fondo una sombra que debe desplazarse.
4. Pinta primero valores de luz, medio tono y sombra. Fija una luz principal común. Usa sombra de contacto corta en apoyos, proyectada en dirección coherente, oclusión en uniones y rebote sutil del entorno. Un reflejo debe explicar la superficie.
5. Diferencia materiales. Metal con contrastes concentrados que siguen la forma, tela con pliegues desde tensión o compresión, vidrio con borde y transmisión del fondo, madera con veta que gira con el volumen. Simplifica a la escala final.
6. Integra. Compara línea, densidad de detalle, saturación, nitidez, escala de píxel y contraste del sujeto con los objetos vecinos. Subordina el detalle de fondo al recorrido jugable. Revisa la escena sin efectos posprocesados.

## Cuando se ve como una pegatina
| Síntoma | Prueba que distingue causas | Corrección |
|---|---|---|
| Flota | Ocultar brillo y mirar los apoyos | Corregir altura, intersección o sombra de contacto |
| Accesorio plano | Girar el torso o cambiar la pose | Ajustar orientación y ocultar el tramo que pasa detrás del cuerpo |
| Halo blanco o negro | Probar el borde sobre dos fondos opuestos | Revisar color contaminado del recorte y alfa, no borrar brillos válidos |
| Varios estilos juntos | Comparar en gris y sin texturas | Unificar iluminación y jerarquía antes de repintar |
| Pie resbala | Marcar el punto de apoyo en coordenadas de mundo | Reconciliar velocidad de avance y longitud del paso |
| Objeto vibra al cambiar de cuadro | Superponer pivotes y bases | Restituir lienzo y registro comunes sin eliminar el movimiento intencional |

## Anatomía y animación
- **Bípedo.** Dibuja línea de acción, cráneo, caja torácica, pelvis, articulaciones y planta de apoyo. Comprueba longitud entre articulaciones y transferencia de peso. Para caminar, observa contacto, descenso, paso y ascenso. Para correr, comprueba si hay fase aérea. Compara ambos perfiles y cierre del ciclo.
- **Cuadrúpedo.** Identifica especie y marcha. Separa escápula, codo, muñeca, pelvis, rodilla y corvejón. Traza una pista por pata y marca apoyo o vuelo. Anima masas de pecho y pelvis antes de orejas y cola. Verifica los contactos contra una secuencia real de esa especie.
- **Máquina o prop.** Define pieza fija, eje, amplitud, tope y fuerza. Una tapa gira alrededor de la bisagra y deja ver el interior. Un asa rígida no se alarga para alcanzar la mano. Comprueba colisiones en extremos.
- **Elección de técnica.** Para un sprite que gira mostrando una cara nueva, dibuja poses nuevas. Para una articulación plana dentro del mismo ángulo, usa capas reconstruidas. Para 3D con cámara libre, modela volumen, rig y pesos. Revisa deformación de hombros y caderas en poses límite.

## Efectos con una causa
Para un pico que golpea cristal, anticipa con la pose, sitúa el contacto en la punta, orienta fragmentos según superficie e impulso y deja que caigan. El destello termina antes que los fragmentos. Reserva el premio visual para la rotura confirmada. En audio distingue aire del movimiento, ataque del contacto, resonancia del material y cola del espacio. No repitas el impacto por duplicar el marcador local y la respuesta del servidor. Si el golpe falla, conserva solo el aire. Verifica silencio, acción cancelada, varias acciones simultáneas y salida de zona.

## Revisión por pasadas
Geometría y función → valores y material → movimiento → integración con el mundo → tamaño de juego y coste. Para cada defecto anota cuadro, captura, cambio y resultado. Si una corrección daña la lectura original, conserva la mejor versión y replantea la causa.
