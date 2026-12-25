---
name: vehicle-physics
description: "Roblox · Coches, monturas, vuelo, barcos y conducción. Modelo de contacto, sesión de piloto, salida y rescate."
---
# 45 · Vehicles, Mounts, Driving & Advanced Physics Systems

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 45 · [Índice](../studio/references/indice.md)

**Entrega.** Modelo de contacto, sesión de piloto, salida y rescate. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Cámara → [player-controller](../player-controller/SKILL.md).
- Replicación → [network-replication](../network-replication/SKILL.md).
- Apoyos → [advanced-animation](../advanced-animation/SKILL.md).
- Transferencia de vehículo → [trade-integrity](../trade-integrity/SKILL.md).
- Garaje → [persistent-building](../persistent-building/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera masa, gravedad, geometría, referencias de movimiento, superficies, dispositivo, conductor, autoridad y presupuesto.

Para pixel art abre Pinterest cuando la investigación web esté permitida. Rastrea originales y movimiento, documenta anatomía, ángulos, oclusión y paleta según [dirección visual](../roblox-pixel/references/direccion-visual.md). Si falta acceso, usa fuentes alternativas e indica la limitación.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, vehicle-physics y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Completa [Movilidad](assets/Movilidad.md). V01–V08 fijan sensación, unidades, soporte y adherencia. Elige en V09–V14 la modalidad y sus referencias. V15–V20 definen quién controla cada estado, quién simula y cómo salir de un fallo. V21–V24 conectan señales, tráfico, costes y persistencia. Entrega las decisiones justificadas, la máquina de estados, las interfaces pendientes y los riesgos de regresión. Consulta [Estela](assets/Estela/README.md), [seis perfiles](assets/Estela/Perfiles.md) y [casos](assets/Estela/Escenarios.md). Distingue siempre el chasis de ejemplo de los modelos matemáticos auxiliares.


## Capítulos

- [V01 · Dirección de conducción y selección de modelo](references/V01.md)
- [V02 · Unidades, marcos de referencia y ensamblajes](references/V02.md)
- [V03 · Restricciones, actuadores y ciclo físico](references/V03.md)
- [V04 · Suspensión, masa suspendida y reparto de carga](references/V04.md)
- [V05 · Contacto por rayos, barridos y superficies móviles](references/V05.md)
- [V06 · Neumáticos, fricción y estabilidad lateral](references/V06.md)
- [V07 · Dirección, transmisión, frenada y maniobras](references/V07.md)
- [V08 · Arcade, simulación, derrapes y diseño de circuitos](references/V08.md)
- [V09 · Motos, bicicletas, quads y vehículos articulados](references/V09.md)
- [V10 · Barcos, submarinos y navegación de superficie](references/V10.md)
- [V11 · Aviones, planeadores y aerodinámica](references/V11.md)
- [V12 · Helicópteros, drones y sustentación vectorial](references/V12.md)
- [V13 · Monturas, anatomía y referencias de movimiento](references/V13.md)
- [V14 · Locomoción procedural, contacto e integración del jinete](references/V14.md)
- [V15 · Asientos, pasajeros y ciclo de posesión](references/V15.md)
- [V16 · Entrada multiplataforma y ayudas accesibles](references/V16.md)
- [V17 · Cámaras de conducción, visibilidad y confort](references/V17.md)
- [V18 · Replicación, propiedad física y validación de resultados](references/V18.md)
- [V19 · Predicción, corrección y tiempo de simulación](references/V19.md)
- [V20 · Colisiones, daño, vuelco y rescate](references/V20.md)
- [V21 · Animación mecánica, VFX, SFX y respuesta sensorial](references/V21.md)
- [V22 · IA de tráfico, carreras y mundo persistente](references/V22.md)
- [V23 · Personalización, economía y rendimiento a escala](references/V23.md)
- [V24 · Estela y contrato de integración](references/V24.md)
