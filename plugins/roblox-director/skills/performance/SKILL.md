---
name: performance
description: "Roblox · Clasificar lag, tirones o consumo de recursos. Hipótesis por escena y dispositivo."
---
# Rendimiento

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Acceso rápido · 14 · [Índice](../studio/references/indice.md)

**Entrega.** Hipótesis por escena y dispositivo. Remitir a los presupuestos del dispositivo y escena.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Presupuesto → [performance-engineering](../performance-engineering/SKILL.md).
- Latencia → [network-replication](../network-replication/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, performance y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Medición reproducible
Fija dispositivo, versión, calidad, jugadores, NPC, ruta de cámara y tiempo de calentamiento. Captura reposo, recorrido, máxima concurrencia y regreso. Como presupuestos de diseño, 60 FPS dejan unos 16,7 ms por cuadro y 30 dejan 33,3 ms. Observa mediana, percentil 95 y picos. No extrapoles memoria de teléfono desde el emulador.
## Diagnóstico
- CPU de scripts, marca secciones con debug.profilebegin y debug.profileend. Localiza cálculos por frame que puedan responder a eventos. Distribuye rutas de NPC en el tiempo.
- Renderizado, compara la misma vista sin capas transparentes superpuestas, luces con sombras y partículas. Ajusta primero el factor que explique la diferencia.
- Física y red, inspecciona ensamblajes móviles, contactos y mensajes por segundo. Replica cambios acotados a destinatarios pertinentes y genera efectos cosméticos localmente.
- Memoria, abre y cierra inventario, reaparece y cambia de región repetidamente. Cuenta conexiones, instancias y tareas después de estabilizarse. Busca crecimiento sostenido.
## Entrega
Guarda muestra inicial, hipótesis, cambio único, segunda muestra y coste visual o de jugabilidad. Si el percentil mejora pero empeora la respuesta de entrada, registra ambas consecuencias. Repite en hardware real y compara también tiempo del servidor.

## Referencias de Roblox
- [performance-optimization/microprofiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
- [performance-optimization/improve](https://create.roblox.com/docs/performance-optimization/improve)
- [workspace/streaming](https://create.roblox.com/docs/workspace/streaming)
