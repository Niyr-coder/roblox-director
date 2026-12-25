---
name: studio
description: "Roblox · Coordinar una petición amplia de Roblox o una intervención en Studio. Destino, alcance y decisión principal."
---
# Dirección y MCP

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Entrada general · 39, 40 · [Índice](../studio/references/indice.md)

**Entrega.** Destino, alcance y decisión principal. Recoge el objetivo y separa consulta de edición. Producción asigna trabajo y tooling gestiona el destino.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Inicio o retorno → [create-game](../create-game/SKILL.md).
- Plan de trabajo → [production-direction](../production-direction/SKILL.md).
- Operar studio → [studio-tooling](../studio-tooling/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para pixel art abre Pinterest cuando la investigación web esté permitida. Rastrea originales y movimiento, documenta anatomía, ángulos, oclusión y paleta según [dirección visual](../roblox-pixel/references/direccion-visual.md). Si falta acceso, usa fuentes alternativas e indica la limitación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, studio y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Selección de trabajo

Separa consulta, planificación, escritura y operación externa. Con una idea sin proyecto utiliza el inicio guiado. Para una tarea concreta elige por la decisión pendiente en el índice. Si se pide solo documentación, trabaja con las fuentes permitidas y deja toda intervención de Studio fuera del encargo.

## Studio solo dentro de una intervención autorizada

Antes de acceder aplica [tooling](../studio-tooling/SKILL.md) y los [límites de actuación](references/permisos.md). Identifica capacidades realmente disponibles, raíz, experiencia, sesión, lugar y modo. Reanuda la identificación tras reconectar. Si el destino es ambiguo, continúa con lo independiente sin escribir.

En lectura acota el árbol y los scripts pertinentes. Distingue propiedad de Rojo y Studio. Para edición autorizada conserva versión recuperable, resuelve la ruta, clase y propietario. Edita en origen. No dupliques objetos ni ejecutes scripts incrustados. Ante colisión con trabajo ajeno detén ese cambio. Describe cambios y límites al terminar. La edición finaliza sin iniciar Play.

## Evidencia

Para una ejecución autorizada por separado consulta [control de pruebas](references/control-pruebas.md) y [permisos](references/permisos.md). Sin ella entrega escenarios y estado pendiente. Ver [recorridos](references/recorridos.md).

## Referencias de Roblox

- [studio/mcp](https://create.roblox.com/docs/studio/mcp)
- [studio/testing-modes](https://create.roblox.com/docs/studio/testing-modes)
- [projects/data-model](https://create.roblox.com/docs/projects/data-model)


Al recibir «continúa» para la mejora elegida, aplica [el relevo al especialista y el registro del cambio](../audit-game/references/continuar.md).
