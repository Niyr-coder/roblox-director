# PrismaRed · protocolo 2

Abre PrismaRed.rbxl como archivo independiente en Studio. El ejemplo anterior Prisma.rbxl sigue en el ZIP. Son lugares distintos. Esta sala suma capturas compartidas mientras vive el servidor y muestra los puntos de la conexión actual. Salir elimina el contador privado. Volver a entrar no resta puntos del equipo ni restaura los propios. No hay Robux, datos persistentes, telemetría externa ni publicación automática. No lo uses para premios de valor. Una reconexión completa crea otra identidad de sesión y puede permitir capturar otra vez en el mismo ciclo.

## Archivos y responsabilidad

- [Protocol](Protocol.luau) contiene tipos públicos, fórmulas, plazos y fusión de vistas. [Scope](Scope.luau) contiene limpieza en orden inverso. [Round](Round.luau) permanece en servidor y contiene el marcador, el límite por participante y la tolerancia.
- [Server](Server.server.luau) conecta jugadores, reloj, atributos, Heartbeat y PrismaWire. [HUD](HUD.client.luau) conecta los botones, render y feedback confirmado. [Manifest de Rojo](default.project.json).
- [Motion](Motion.luau) es un ejercicio aislado de codificación e interpolación. El haz de este lugar se representa con una fórmula pública y no transmite un paquete por fotograma.
- [Integración con dos HUD](test.luau), [modelo de escala](scale.luau) y [sensibilidad temporal](timing.luau) se ejecutan desde esta carpeta. No se incluyen como scripts del lugar.

## Reproducción local

    luau-lsp analyze --platform standard Protocol.luau Round.luau Scope.luau Motion.luau
    stylua --check .
    lune run test.luau
    lune run scale.luau
    lune run timing.luau
    rojo build . -o PrismaRed.rbxl
    lune run verify.luau PrismaRed.rbxl

Las primeras comprobaciones cubren los cuatro módulos estrictos sin tipos de motor. Los adaptadores requieren Script Analysis de Roblox para completar análisis de API. El doble de integración sustituye servicios, tiempo, UI, señales y envío. No reproduce el planificador, hardware, tiempo de CPU, serialización real ni conexiones físicas. Si cambia la plataforma, vuelve a verificar las APIs antes de publicar.

## Contrato del canal fiable PrismaWire

| Sentido | Mensaje | Semántica |
|---|---|---|
| Cliente al servidor | 2, read | Consultar la situación sin cambiar la secuencia |
| Cliente al servidor | 2, snap, epoch, seq | Intento nuevo con siguiente número. Servidor evalúa el haz |
| Cliente al servidor | 2, settle, epoch, seq | Obtener resultado o cerrar ID ausente. No concede puntos |
| Servidor al titular | state, Snapshot | Respuesta privada con puntuación, estado de sala y resultado reciente |
| Servidor a la sala | room, Public | Reemplazo de valores públicos agrupado tras cambios, intervalo mínimo 0,2 s |

El servidor admite cinco solicitudes de ráfaga y recupera cuatro permisos por segundo por jugador. La consulta inicial se envía con receptor montado. Con una captura pendiente se verifica al pasar un segundo. Hay hasta cuatro verificaciones automáticas con pausas crecientes antes de ofrecer Reconectar. Las pausas de Open conservan la época y el total. Cambiar Season reinicia la ronda y notifica individualmente sin esperar el lote. Las respuestas privadas incluyen el total actual y pueden actualizarlo antes del envío agrupado. Cada servidor representa una sola sala. El total acumulado no equivale a sumar los usuarios actualmente conectados.

## Protocolo de aceptación en Studio

1. Abre el lugar sin reemplazar ningún proyecto. En modo servidor con dos clientes captura en la ventana verde. Cada pantalla ve su puntuación y el mismo total tras el envío periódico. El servidor decide por hora de recepción con margen posterior de 100 ms.
2. Pulsa dos veces, falla y acierta. Dos cruces del mismo ciclo conceden como máximo una luz por sesión. Observa otro cliente al entrar tarde. No debe recibir efectos de capturas antiguas.
3. En ServerScriptService → Prisma modifica Open en servidor. Prueba false y true. Después cambia Season de 1 a 2 y de vuelta a 1. Las tres épocas son independientes. Un ID inválido debe cerrar la entrada.
4. En Network Simulator documenta perfiles realistas de ida, vuelta, fluctuación y pérdida. Repite en hardware móvil y mando, incluyendo foco, muerte y reaparición. Mide percentiles, desconexiones, fotogramas y bytes. Comprueba las señales diferidas y desmontaje real del controlador.
5. Revisa Script Analysis, consola, estadísticas de red y MicroProfiler. Conserva las trazas por versión y usa la [matriz](aceptacion.csv). Ninguna prueba de Studio se da por realizada con los resultados de Lune.

## Límites para una actualización comercial

Sin tienda ni perfil durable. Antes de vincular premios persistentes añade ID de operación durable, propiedad del perfil, reconciliación y pruebas de fallo de escritura. Para varias salas filtra destinatarios. Para rotación entre servidores añade distribución de configuración y plan de retirada. El límite de 100 ms ayuda a la cooperación y también acepta intentos tardíos de jugadores rápidos. Mide ambos efectos antes de decidir cualquier clasificación. Un fallo de arranque previo a crear la pantalla aún requiere diagnóstico en Studio.
