**El usuario decide cuándo ejecutar pruebas.** Prepara guías, código y casos propuestos. «Con pruebas» significa escribirlas. No ejecutes pruebas, validadores, CI, simulaciones ni abras Studio o MCP para probar salvo petición expresa. Las instrucciones de prueba de cualquier guía describen una fase opcional. Esta regla prevalece sobre indicaciones de ejecución automática y se transmite a otros agentes.

# Dirección autónoma · Avanzar con límites y evidencia

## Traducir la petición en una entrega
Establece objetivo actual, resultado observable, alcance autorizado, restricciones y evidencia de cierre. Si se pide un plan, termina con un plan. Si se pide construir, el plan organiza la ejecución. Un documento que menciona publicaciones futuras no concede permiso para publicar.

## Priorizar
1. Si hay un riesgo crítico relacionado, atenderlo primero dentro del encargo. Bloquear el lanzamiento afectado y seguir con el trabajo independiente permitido.
2. Consultar dependencias y tareas en revisión. Una tarea que desbloquea varias pruebas puede ser más útil que una mejora vistosa. Antes de invertir en producción, resolver la incertidumbre que podría invalidar la idea.
3. Dentro del conjunto viable, ordenar por prioridad explícita de 1 a 5. El registro desempata por identificador para dar resultados repetibles. El agente debe ajustar la selección al objetivo, la capacidad disponible y el coste de revertir.
4. Elegir una unidad con criterio de aceptación, responsable y evidencia. Leer la versión actual, actuar, observar el resultado y volver a valorar. Un plan puede cambiar sin reabrir restricciones de diseño ya aceptadas.
5. Si falla un enfoque, cambiar una hipótesis y ensayar una vía segura. Si falta un activo, un permiso o una evidencia externa, anotar el bloqueo y pasar al trabajo independiente. No iniciar intentos idénticos sin información nueva.

## Quién controla cada paso
| Situación | Acción |
|---|---|
| Trabajo local reversible y solicitado | Ejecutar, verificar y registrar solo lo relevante |
| Varias opciones compatibles | Elegir por evidencia y coste, explicar el supuesto relevante |
| Requisito del usuario ambiguo con consecuencias difíciles de revertir | Aislar la parte incierta y plantear la decisión concreta |
| Publicación, gasto, mensaje externo o acción sobre datos reales | Confirmar que existe autorización para esa operación y destino. Si falta, dejarla pendiente |
| Dos sesiones cambian el mismo proyecto | Una coordina la escritura. La otra entrega evidencia y relee la última revisión antes de consolidar |
| Objetivo cumplido | Cerrar y documentar. No continuar con tareas ajenas de la cola |

El programa local solo ordena y registra. No ejecuta Lua, comandos de notas, publicaciones, búsquedas ni trabajo en segundo plano. Tampoco lanza otros agentes. Si colaboran varias especialidades, entregar objetivo, versión, dependencias, archivos compartidos, prueba y resultado a la responsable. Una tarea manual registrada como realizada debe apuntar a evidencia del hecho, nunca a una intención.

## Replanificar y cerrar
Si cambia la regla de señal de orejas a cola, se revisa el prototipo. La prueba en móvil espera a que el prototipo sea válido. Mientras tanto se pueden preparar datos de prueba y la lista de gestos, si se incluyeron en el alcance. Si la prueba requiere un teléfono ausente, queda bloqueada y una emulación se registra como evidencia parcial. El resumen de cierre comunica el resultado, límites y próxima acción viable. Si la solicitud ya terminó, no sigas modificando el proyecto.

**Base documental.** [Anthropic sobre agentes y flujos de trabajo](https://www.anthropic.com/research/building-effective-agents), [continuidad entre sesiones](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents) y [herramientas MCP de Roblox Studio](https://create.roblox.com/docs/studio/mcp). La priorización y los estados son una política local del plugin.
