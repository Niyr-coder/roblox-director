# Dirección de animación y motion

Anatomía funcional, poses, timing, rigs, marcadores, interrupciones y sincronización en Roblox.

## Referencia y anatomía

Define especie, masa aparente, centro de gravedad, articulaciones, rango y apoyo. Recoge vistas frontal y lateral de material propio o permitido. Marca qué parte impulsa, qué transmite fuerza y qué se retrasa. Para anatomía incierta busca referencia específica antes de aprobar.

**Aplicación.** Para una criatura marina inventada del puerto, la silueta se inclina antes del giro, el cuerpo conduce el arco y los extremos flexibles continúan. En un humano sobre pasarela, comprueba la transferencia de peso a la pierna de apoyo antes del paso.

**Prueba.** Mira solo la silueta a tamaño de juego, sin partículas. Dibuja trayectorias de cabeza, pie y extremo. Corrige penetraciones, inversión de articulaciones y deslizamiento sobre el suelo.

[Dress to Impress](https://www.roblox.com/games/11982772375/Dress-to-Impress) · [Fisch](https://www.roblox.com/games/9050835756/Fisch) · [Curve Editor](https://create.roblox.com/docs/animation/curve-editor)

## Rig y contrato de assets

Documenta jerarquía, pivotes, orientación local, escala, rig compatible y propiedad del asset. Divide desplazamiento real y pose visual. Comprueba qué mueve el controlador y qué mueve la pista para evitar sumar dos veces el mismo avance.

**Aplicación.** Una herramienta debe seguir la mano durante la pose y despegarse exactamente al lanzamiento. Define punto de agarre, pivote de giro y estado tras desequipar. Una variante de tamaño necesita medir el alcance otra vez.

**Prueba.** Valida permisos en la experiencia destino, rig corto y alto, reaparición y carga fallida. Si falta la animación, conserva el resultado autorizado con una pose neutra y texto.

[Animator](https://create.roblox.com/docs/reference/engine/classes/Animator) · [AnimationTrack](https://create.roblox.com/docs/reference/engine/classes/AnimationTrack) · [Instance streaming](https://create.roblox.com/docs/workspace/streaming)

## Timing, spacing y curvas

Timing determina cuánto dura cada fase. Spacing describe distancias entre poses a intervalos iguales. Empieza con poses clave, añade intermedias y revisa curvas por eje. Acelera hacia contacto cuando corresponda, sostén una silueta legible y deja que partes secundarias se asienten después.

**Aplicación.** Guion de ensayo a 30 fps para lanzar una boya. Fotograma 0 apoyo, 5 carga, 9 salida, 12 seguimiento, 19 recuperación. El arco de la mano se abre antes de soltar. La cuerda sigue la trayectoria y se relaja al final.

**Prueba.** Exporta posiciones a intervalos iguales y revisa picos de velocidad o cambios de dirección inexplicados. Al repetir un ciclo compara posición y velocidad a ambos lados del corte. Prueba al 50 % y a velocidad real.

[Curve Editor](https://create.roblox.com/docs/animation/curve-editor) · [Animation events](https://create.roblox.com/docs/animation/events)

## Transiciones e interrupción

Construye una matriz entre reposo, locomoción, acción, aturdimiento, muerte y cinemática. Por cruce registra permitido, prioridad, articulaciones implicadas, fundido, restauración y quién cancela. Invalida callbacks anteriores antes de detener una pista o tween.

**Aplicación.** Al correr y pescar, la capa superior mueve brazos si el rig lo permite. Una caída anula la acción, quita la cuerda y devuelve la cámara. Al reabrir un panel en cierre, parte del valor visible actual.

**Prueba.** Interrumpe cada fase en ambos sentidos. Cuenta pistas, sonidos y callbacks vivos. En UI comprueba Completed y generación. En animación comprueba fin de fundido si necesitas pose neutra para retirar el objeto.

[TweenBase](https://create.roblox.com/docs/reference/engine/classes/TweenBase) · [PlaybackState](https://create.roblox.com/docs/reference/engine/enums/PlaybackState) · [AnimationTrack](https://create.roblox.com/docs/reference/engine/classes/AnimationTrack) · [TweenService](https://create.roblox.com/docs/reference/engine/classes/TweenService)

## Sincronía y replicación

Crea Animator en servidor. Para NPC inicia la pista en servidor. Distingue reproducción del personaje propio y objetos compartidos. Define ID, época, instante inicial y duración. Para llegada tardía calcula fase desde reloj común y ajusta tras cargar la pista.

**Aplicación.** El marcador de salida de boya dispara la estela y el sonido una vez por reproducción. El servidor determina si fue válida. Entra tarde un espectador y ve la boya ya en vuelo sin escuchar otra salida.

**Prueba.** Captura dos clientes con red desigual. Mide diferencia temporal de contacto y señal sonora frente al instante objetivo. Prueba velocidad variable, marcador omitido y cambio de edición. Una pista ausente jamás bloquea concesiones.

[Animation events](https://create.roblox.com/docs/animation/events) · [Animator](https://create.roblox.com/docs/reference/engine/classes/Animator) · [Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace) · [Network Simulator](https://create.roblox.com/docs/studio/network-simulator)

## Cámara, UI y montaje

Define plano inicial, punto focal, eje, espacio para controles, duración y salida. Haz que el movimiento de interfaz revele relación espacial. Mantén coherencia entre el objeto de origen, su icono y el destino. Para movimiento reducido usa cambio de estado sin desplazamiento.

**Aplicación.** En una exhibición de moda, pasa de conjunto completo a detalle y regresa antes del siguiente turno. Conserva la línea de mirada. Si alguien omite, restaura cámara, personaje seguido, campo de visión y controles aunque haya cambiado de personaje.

**Prueba.** Ensaya móvil vertical, panorámica, salida por muerte y salto de cinemática. Revisa un vídeo sin sonido y otro con efectos desactivados. Debe entenderse el resultado y quedar disponible la siguiente entrada.

[Dress to Impress](https://www.roblox.com/games/11982772375/Dress-to-Impress) · [UI animation/tweens](https://create.roblox.com/docs/ui/animation) · [Accessibility guidelines](https://create.roblox.com/docs/production/publishing/accessibility) · [Studio testing modes](https://create.roblox.com/docs/studio/testing-modes)
