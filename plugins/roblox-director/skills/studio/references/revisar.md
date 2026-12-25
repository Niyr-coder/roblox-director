**El usuario decide cuándo ejecutar pruebas.** Prepara guías, código y casos propuestos. «Con pruebas» significa escribirlas. No ejecutes pruebas, validadores, CI, simulaciones ni abras Studio o MCP para probar salvo petición expresa. Las instrucciones de prueba de cualquier guía describen una fase opcional. Esta regla prevalece sobre indicaciones de ejecución automática y se transmite a otros agentes.

# Autocrítica · Encontrar y corregir defectos demostrables

## Diseña una prueba que pueda fallar
Antes de producir el resultado, identifica qué tendría que observarse para descartarlo. Al terminar, inspecciona el archivo, la escena o la salida obtenida. Volver a leer la propuesta sirve para formular dudas. Para confirmar una afirmación utiliza una señal externa cuando sea posible.

| Entrega | Evidencia útil | Prueba de contraste |
|---|---|---|
| Recomendación | Fuente abierta y alcance de la afirmación | Buscar una explicación rival o recalcular sin el segmento dominante |
| Código | Ejecución y estado final | Caso válido, límite y repetición. Si hay un fallo previo, reproducirlo antes |
| UI | Captura a tamaño real y secuencia de entradas | Cambiar de dispositivo o control a mitad del flujo |
| Sprite | PNG exportado, tamaños de celda y pivotes | Dos fondos, cambio de fila y último cuadro contra primero |
| Movimiento | Contacto, desplazamiento de apoyo y silueta | Vídeo lento, extremidades ocultas, cambio de dirección |
| VFX y SFX | Momento de origen y respuesta | Golpe fallido, cancelación, silencio y varios actores |
| Economía y datos | Saldo e inventario antes y después | Respuesta perdida, repetición y reconexión en entorno aislado |
| Marketing | Plano real que demuestra cada promesa | Comparar portada pequeña con el primer minuto y probar sin audio |
| Rendimiento | Misma captura y dispositivo antes y después | Repetir el pico y observar también latencia de entrada |

## Corregir con control
1. Conserva versión, condición inicial y resultado esperado. Para una tarea pequeña, basta con comparar el cambio solicitado y el resto del archivo.
2. Clasifica el problema. **Bloqueante** si pierde datos, concede permisos o cobros indebidos o impide completar la tarea. **Importante** si falla la lectura, el control o el rendimiento objetivo. **Acabado** si mejora el estilo sin alterar el resultado. No conviertas preferencias en defectos objetivos.
3. Aísla la causa. Si la animación patina, marca el punto de contacto y compara avance del mundo con ciclo antes de redibujar. Si un cobro se duplica, identifica si se duplicó el evento, la entrega o solo el aviso.
4. Aplica el cambio mínimo que resuelva la causa. Repite el caso original y uno vecino que deba seguir funcionando. Conserva el mejor resultado. Si el mismo fallo continúa, cambia la hipótesis en vez de repetir la misma corrección.
5. Detente cuando se cumpla la aceptación y el siguiente cambio sea una preferencia ajena al encargo. Si falta un entorno, completa comprobaciones independientes y especifica qué falta. Nunca marques una simulación local como resultado en Studio.

## Cuando haga falta una segunda mirada
Para piezas subjetivas importantes, compara propuestas sin mostrar la preferida e invierte su orden. Define la pregunta antes de mostrarlas. Registra desacuerdos y pide valoración humana cuando la experiencia dependa de gusto, diversión o comprensión. No inventes participantes ni declares independencia si el mismo evaluador vio el criterio esperado. En analítica separa medición de interpretación.

**Registro de defecto** · Archivo o escena, versión, pasos, esperado, observado, gravedad, causa, cambio, repetición, regresión, limitaciones. Entrega resultados con estado comprobado, fallido o pendiente y su evidencia.

**Fundamento.** [Google Research](https://research.google/blog/can-large-language-models-identify-and-correct-their-mistakes/) estudia limitaciones de identificar errores propios en tareas de razonamiento. [OpenAI](https://developers.openai.com/api/docs/guides/evaluation-best-practices) recomienda evaluaciones ajustadas al caso y calibración con juicio humano. Para Roblox consulta [modos de prueba](https://create.roblox.com/docs/studio/testing-modes), [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler) y [MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService) antes de diseñar pruebas de recibos.
