# Coherencia de interfaz, controles y experiencia

## Diseñar el recorrido completo
Para cada acción identificar dónde entra el jugador, qué puede hacer durante la espera y cómo sale con teclado, mando y toque. Dibujar exploración → mochila → detalle → confirmación. Cerrar el detalle devuelve a la misma fila. Si la copia desapareció, elegir el siguiente elemento visible o el botón de retorno. Con una lista vacía ofrecer una salida alcanzable.

## Estados de vista y operación
Separar la vida del personaje, la apertura de pantalla y la identidad de la operación. Una respuesta actualiza el modelo de dominio según su revisión. Solo la apertura que la solicitó puede mostrar una animación local. Mantener el contador de apertura en un controlador de vida más larga que el panel. Al desmontar una vista cancelar temporizadores, tweens, conexiones y suscripciones de esa apertura.

| Estado | Entrada disponible | Respuesta esperada |
|---|---|---|
| Disponible | Activar o cerrar | Registrar operación y entrar en espera |
| Solicitando | Cerrar o consultar | Confirmación vigente deriva en éxito |
| Resultado incierto | Consultar o salir | Reconciliar por identidad antes de repetir |
| Rechazado | Corregir selección o salir | Explicar causa y devolver foco útil |
| Cerrado | Abrir de nuevo | Leer instantánea vigente y asignar nueva generación |

## Prioridad por canal
Asignar por separado movimiento, cámara, cursor, selección y activación. Chat puede capturar escritura mientras la cámara sigue sujeta al vehículo. Una modal retiene foco dentro de su árbol. Al liberar una concesión recalcular el dueño con los contextos vivos. Al reaparecer invalidar las concesiones de la vida anterior. Resetear ejes al perder foco evita acelerar con una entrada antigua.

## Interacción multiplataforma
Centralizar la activación semántica del botón. Evitar que un mismo gesto active además un listener global de confirmación. Definir selección inicial, vecinos y destino de retorno. Al pasar de toque a mando, reconstruir una selección visible. Con mouse o toque el resaltado de mando puede ocultarse conservando su destino lógico. Documentar desplazamiento de listas, teclado virtual y cierre desde pantallas pequeñas.

## Grid, spacing y jerarquía visual
Elegir una unidad de espaciado del proyecto y definir tokens para separación interna, entre controles y entre secciones. Derivar columnas del ancho útil después de márgenes y zona segura. Cuando una tarjeta ya no admite título, precio y acción, reducir columnas o usar fila vertical. Permitir texto ampliado y traducido. Preservar orden lógico de selección aunque una rejilla se redistribuya. Diferenciar activo, seleccionado, enfocado y deshabilitado con más de una señal visual.

## Movimiento y feedback
Separar preparación local, resultado confirmado y celebración. Asociar cada señal a operación, fase, generación y caducidad. Usar marcadores del clip para contacto visual o sonoro. Una transición interrumpida libera su propiedad y vuelve al estado vigente. Con movimiento reducido conservar el mismo resultado mediante texto o cambio estático. Una notificación recuperada al reconectar actualiza el inventario sin reproducir toda la celebración.

## Aplicación de las ocho capacidades
Recuperar del diario navegación y controles vigentes. Investigar la primera transición que falla. Comparar cierre inmediato y espera cancelable. Elegir según coste de perder contexto. Proponer un contraejemplo con respuesta tardía. Coordinar escritores de foco, cámara e inventario. Recuperar incidencias anteriores por dispositivo. Avanzar con la corrección local y registrar casos pendientes.

## Casos preparados
| Situación | Resultado esperado |
|---|---|
| Doble pulsación durante compra | Una intención aceptada y salida usable |
| Cerrar y reabrir antes del acuse | La apertura antigua no cambia la nueva |
| Respuesta tras timeout | Consultar resultado sin duplicar derecho |
| Desaparece el elemento seleccionado | Foco en vecino válido o retorno |
| Mando durante teclado virtual | Sin activación accidental del botón inferior |
| Cadena traducida extensa | Acción y cierre siguen alcanzables |
| Morir al omitir cinemática | Cámara y ejes pertenecen a la vida vigente |
| Cambiar dispositivo en asiento | Restablecer entradas retenidas |
| Señal de impacto duplicada | Una celebración por operación y fase |
| Movimiento reducido y audio silenciado | Resultado legible mediante señal estática |

## Referencias
- [Selección y foco en GuiService](https://create.roblox.com/docs/reference/engine/classes/GuiService)
- [Activación de GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton)
- [Distribución con UIGridLayout](https://create.roblox.com/docs/reference/engine/classes/UIGridLayout)
- [Marcadores de animación](https://create.roblox.com/docs/animation/events)
