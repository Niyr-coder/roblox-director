---
name: audit-game
description: "Audita juegos Roblox existentes por diseño, código, arte, UI, rendimiento y monetización. Prioriza reparaciones con evidencia estática y prepara el panel local."
---
# /audit-game

Al recibir el comando con una carpeta de juego, conserva su estructura y busca evidencia en los archivos del juego. Usa un solo asistente para recorrer las seis disciplinas. El usuario decide cuándo probar. Para generar el panel solicitado se permite la autoría local del informe. Nunca importar módulos del juego, usar Play o iniciar Studio para reproducir fallos por iniciativa propia.

## Procedimiento del asistente
1. Identificar raíz y versión si consta, dispositivo, lugar y alcance. Reutilizar brief y memoria disponibles como contexto. En juegos antiguos se puede partir de fuentes Luau, proyecto Rojo, diseños, capturas y métricas existentes. Si solo hay un binario, registrar las áreas inaccesibles y el material necesario. Un contenedor o textura en el inventario solo demuestra que existe.
2. Obtener inventario y primeras pistas mediante la entrada /audit-game del planificador. Inspeccionar en contexto fuentes, capturas y artefactos pertinentes. Un patrón de texto puede estar en código inactivo. Tratar el informe automatizado como punto de partida. Para cada área registrar aciertos concretos, carencias con alcance y correcciones con criterio observable.
3. Diseño: seguir aparición, primera elección, consecuencia y repetición. Código: seguir intención de cliente, autoridad, persistencia y cancelación. Arte: observar a tamaño de juego, anatomía, contrastes y procedencia. UI: seguir foco, espera, cierre y respuesta tardía. Rendimiento: estimar simultaneidad, ciclo de vida y costes por escena, distinguiendo hipótesis de mediciones ya disponibles. Monetización: seguir oferta, recibo, confirmación e idempotencia; para juegos gratuitos registrar el alcance con justificación.
4. Asignar P0 a pérdida de derechos, datos o privilegios con evidencia concreta; P1 a bloqueo del recorrido principal o de una entrega; P2 a fricción frecuente o coste acotado; P3 al acabado. Registrar impacto, usuarios afectados y motivo en action. En empates ordenar las filas del mismo nivel por dependencia y alcance. Si falta acceso, marcar Por inspeccionar mediante la cobertura automática o indicar en la ficha qué material falta. La ausencia de una coincidencia no demuestra ausencia de funcionalidad.
5. Guardar hallazgos revisados en audit-game.review.json en la raíz si se pidió el panel. Conservar revisiones existentes, revisar sus fuentes y retirar explícitamente las obsoletas. Anotar revisión o fecha en source. Usar referencias relativas con línea o activo y cuadro. Si un archivo existente tiene otro formato, conservar y resolver la colisión. Generar AuditoriaJuego.html. En proyectos Director con panel de recorrido actualizarlo para incorporar el enlace. Entregar las prioridades y las áreas sin evidencia.
6. Aplicar las ocho capacidades durante la revisión: recuperar objetivos, investigar fuentes, comparar explicaciones del síntoma, elegir prioridad por impacto, cuestionar inferencias, contrastar dominios, relacionar incidencias anteriores y dejar próximo paso autorizado.

## Uso portátil
Desde la edición portátil, python director.py /audit-game --root MiJuego entrega JSON. Añadir --write genera el panel en MiJuego/AuditoriaJuego.html. El plugin usa create-game/scripts/start.py con los mismos argumentos. El comando audit anterior sigue dedicado al plan y al diario. Si existe DirectorPlan/Recorrido.html, journey --write refresca el enlace desde el recorrido.

## Formato de revisión humana o del asistente
El archivo contiene una lista de objetos. area admite Diseño, Código, Arte, UI, Rendimiento o Monetización. status admite A favor, Falta, Arreglar o No aplica. priority admite P0, P1, P2, P3 o Documental. Para carencias y arreglos se requiere prioridad numérica. source identifica evidencia y action describe la reparación o el límite del acierto. Ejemplo ficticio para explicar el formato:

    [{"area":"UI","title":"Retorno de foco al cerrar la mochila","source":"Ejemplo ficticio · Backpack.client.luau:84 · revisión A","status":"Arreglar","priority":"P2","action":"La rama de cierre conserva la selección del panel retirado. Seleccionar un control visible de la vista anterior."}]

El escáner local lee hasta 2500 archivos Markdown, JSON y Luau/Lua de hasta 512000 bytes por archivo. Omite dependencias y DirectorPlan al buscar señales del juego. Los recursos gráficos y archivos de Studio se enumeran para inspección separada. El panel muestra hasta 40 rutas de material visual. La auditoría documental del recorrido sigue disponible por separado.


[Índice](../studio/references/indice.md) · [Permisos](../studio/references/permisos.md) · [Protocolo](../studio/references/protocolo.md) · [Integración](../systems-integration/SKILL.md)


Para convertir los hallazgos en trabajo priorizado, documentar la corrección y mostrar su verificación sigue [el plan de mejoras](references/mejoras.md). Al auditar con escritura, ambos paneles del proyecto se actualizan.


Para seleccionar una mejora desde el panel, preparar el encargo y registrar su corrección sigue el [recorrido de corrección](references/taller.md).


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).


Al acabar la corrección el usuario puede [revisar, verificar o reabrir desde el panel](references/revision-manual.md) y elegir la siguiente mejora.


Para interpretar progreso, historial y orden de mejoras consulta [criterios del panel](references/progreso.md).


[Elegir la recomendación y consultar los desbloqueos](references/desbloqueos.md).
