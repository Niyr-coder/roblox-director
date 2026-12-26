# Índice de especialidades · 1.0.0-rc.1

[Expediente de verificación](../../automated-qa/assets/Candidata/Protocolo.md)

[Continuidad 0.36](continuidad.md) · [Relevo y recuperación](lectura36.md). Mantener el diario existente y separar el contenido preparado de cualquier ejecución.

# Director 1.0.0-rc.1 · Índice de decisiones

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

El [registro](registro.json) es la fuente de identidad, roles, áreas y consultas condicionales. Las rutas de archivo del registro son relativas a skills. La serie 01–30 adopta el mapa de consolidación de 0.33. Las áreas 03–06 se dividen por intención. Mantener los nombres de carpeta para invocación directa. Los números 31–45 conservan la serie anterior.

Aplicar [protocolo](protocolo.md) y [permisos](permisos.md). Elegir por la pregunta que se debe resolver. Para iniciar o retomar usar [create-game](../../create-game/SKILL.md), para coordinar el trabajo [producción](../../production-direction/SKILL.md), para definir interfaces [integración](../../systems-integration/SKILL.md) y para el destino técnico [tooling](../../studio-tooling/SKILL.md). Ver [casos](recorridos.md) para síntomas ambiguos.

## Áreas y titulares

| Área | Guía | Cuándo | Entrega |
|---|---|---|---|
| 01 · Psicología | [game-psychology](../../game-psychology/SKILL.md) | Motivación, carga mental y comprensión | Hipótesis de conducta, explicación alternativa y salida voluntaria |
| 02 · Mecánicas | [game-mechanics](../../game-mechanics/SKILL.md) | Reglas y verbos jugables | Condiciones, coste, transición, rechazo y cancelación |
| 03 · Economía y monetización | [economy](../../economy/SKILL.md) | Monedas, inflación, fuentes y sumideros | Modelo de flujo por cohorte y límites de emisión |
| 03 · Economía y monetización | [monetization](../../monetization/SKILL.md) | Oferta, Robux, suscripciones y recibos | Oferta versionada, elegibilidad y derecho prometido |
| 04 · Progresión y retención | [game-progression](../../game-progression/SKILL.md) | Experiencia, desbloqueos y prestigio | Curva, hitos y regla de migración |
| 04 · Progresión y retención | [player-retention](../../player-retention/SKILL.md) | Regreso, cohortes y abandono | Ventana elegible, hipótesis y motivo sano para volver |
| 05 · Bucle y primera partida | [game-loops](../../game-loops/SKILL.md) | Ciclo de juego, ritmo y repetición | Secuencia de decisión, consecuencia y próxima vuelta |
| 05 · Bucle y primera partida | [roblox-ftue](../../roblox-ftue/SKILL.md) | Tutorial, primera acción y salto de guía | Ruta de inicio, omisión, fallo y reanudación |
| 06 · Balance y recompensas | [game-balance](../../game-balance/SKILL.md) | Dificultad, atributos, jefes y equidad | Parámetros de reto por contexto y límites |
| 06 · Balance y recompensas | [reward-systems](../../reward-systems/SKILL.md) | Premios, botín, rareza y garantía | Tabla versionada y regla de crédito por acción |
| 07 · Diseño social | [social-multiplayer](../../social-multiplayer/SKILL.md) | Grupos, cooperación y juego social | Reglas de pertenencia, invitación y salida |
| 08 · LiveOps | [liveops-content](../../liveops-content/SKILL.md) | Eventos, temporadas y cadencia | Calendario, corte, gracia y retirada |
| 09 · Arquitectura Luau | [advanced-luau](../../advanced-luau/SKILL.md) | Arquitectura de módulos, tipos y concurrencia Luau | Grafo de arranque, dependencias y apagado |
| 10 · Red y replicación | [network-replication](../../network-replication/SKILL.md) | Remotos, latencia, predicción y replicación | Protocolo de intención, revisión, reconciliación y descarte |
| 11 · Persistencia | [data-persistence](../../data-persistence/SKILL.md) | Guardado, DataStore, migración y recuperación | Esquema, escritor exclusivo, revisión y política de recuperación |
| 12 · Inventario y equipo | [inventory-equipment](../../inventory-equipment/SKILL.md) | Inventario, equipar, pilas y copias | Identidad de copia, disponibilidad y estado equipado |
| 13 · Seguridad y administración | [security-admin](../../security-admin/SKILL.md) | Autoridad del servidor, roles y auditoría | Matriz de capacidades por actor, recurso, alcance y caducidad |
| 14 · Rendimiento | [performance-engineering](../../performance-engineering/SKILL.md) | Presupuesto de CPU, memoria, renderizado y red | Presupuesto por escena y dispositivo con degradación priorizada |
| 15 · QA automatizada | [automated-qa](../../automated-qa/SKILL.md) | Infraestructura de pruebas y regresiones | Plan de casos por riesgo, datos aislados y evidencia pendiente |
| 16 · Pipeline de contenido | [content-pipeline](../../content-pipeline/SKILL.md) | Catálogo, importación, derechos y versiones de activos | Registro de origen, variante, permiso, consumidor y sustituto |
| 17 · Entrega y CI/CD | [release-engineering](../../release-engineering/SKILL.md) | CI/CD, versiones, despliegue y reversión | Plan por lugar, compatibilidad, responsable y retorno |
| 18 · Analítica | [game-analytics](../../game-analytics/SKILL.md) | Eventos, embudos, cohortes y experimentos | Diccionario de eventos, unidad, denominador y exclusiones |
| 19 · Mundo y niveles | [world-building](../../world-building/SKILL.md) | Mapa, escala, recorrido y orientación | Plano de recorridos, accesos y límites de cámara |
| 20 · Dirección de arte | [art-direction](../../art-direction/SKILL.md) | Estética, iluminación, color y silueta | Biblia visual con referencias, escalas y excepciones |
| 21 · Modelado 3D | [blender-engineering](../../blender-engineering/SKILL.md) | Modelado, rig, UV y exportación Blender | Malla fuente, pivote, pesos y variantes |
| 22 · Personajes y criaturas | [character-design](../../character-design/SKILL.md) | Personajes, mascotas, anatomía y cosméticos | Vistas, proporciones, articulaciones y zonas de equipo |
| 23 · Animación avanzada | [advanced-animation](../../advanced-animation/SKILL.md) | Clips, locomoción, IK y animación procedural | Capas, apoyos, marcadores y salida por interrupción |
| 24 · VFX y sensaciones | [effects-audio](../../effects-audio/SKILL.md) | Feedback de impacto, VFX y respuesta sensorial | Señal por fase con intensidad, caducidad y cancelación |
| 25 · Interfaz y UX | [interface-systems](../../interface-systems/SKILL.md) | Componentes, navegación, botones, estados, grid y spacing | Tabla de vistas, foco, espera, error, salida y tokens |
| 26 · GFX y marca | [visual-marketing](../../visual-marketing/SKILL.md) | Nombre, portada, miniatura, GFX y marca | Pieza, promesa verificable, formato y versión |
| 27 · Ilustración y sprites | [sprite-engineering](../../sprite-engineering/SKILL.md) | Ilustración 2D, recorte, sprites y atlas | Capas reconstruidas, pivotes, paleta y atlas |
| 28 · Cinemática y vídeo | [cinematic-production](../../cinematic-production/SKILL.md) | Tráiler, planos, montaje y motion graphics | Guion, tiempos, tomas, derechos y salida |
| 29 · IA y compañeros | [npc-intelligence](../../npc-intelligence/SKILL.md) | IA, enemigos, mascotas autónomas y navegación | Modelo de percepción, elección y recuperación |
| 30 · Combate e interacción | [combat-engineering](../../combat-engineering/SKILL.md) | Combate, habilidades, proyectiles y resolución de daño | Ventanas, autoridad, crédito y cancelación por vida |
| 31 · Integración de sistemas | [systems-integration](../../systems-integration/SKILL.md) | Conectar sistemas y resolver propiedad de estados | Ficha por función con escritor, consumidores, versión y recuperación |
| 32 · Controlador y cámara | [player-controller](../../player-controller/SKILL.md) | Movimiento, controles, foco de entrada y cámara | Prioridad por canal, concesión y liberación por contexto |
| 33 · Misiones y diálogo | [quest-design](../../quest-design/SKILL.md) | Misiones, diálogos, objetivos y consecuencias | Grafo narrativo versionado, crédito y migración |
| 34 · Generación procedural | [procedural-worlds](../../procedural-worlds/SKILL.md) | Generación de mapas, semillas y regiones | Versión de generador, conectividad y cambios persistentes |
| 35 · Audio interactivo | [interactive-audio](../../interactive-audio/SKILL.md) | Música interactiva, SFX, voz, mezcla y audio espacial | Buses, prioridades, tiempos y restauración de mezcla |
| 36 · Accesibilidad y localización | [global-access](../../global-access/SKILL.md) | Accesibilidad, idiomas, formatos y movimiento reducido | Alternativas equivalentes, expansión y formato por región |
| 37 · Seguridad del jugador | [player-safety](../../player-safety/SKILL.md) | Moderación, privacidad, texto de jugadores y seguridad de la comunidad | Política, evidencia mínima, conservación y vías de ayuda |
| 38 · Crecimiento y descubrimiento | [growth-intelligence](../../growth-intelligence/SKILL.md) | Descubrimiento, tendencias, audiencia y campañas | Hipótesis fechada, público, señal de éxito y retirada |
| 39 · Producción y orquestación | [production-direction](../../production-direction/SKILL.md) | Dirección, orquestación de agentes, conflictos y evidencia compartida | Plan de dependencias, responsables, contexto y relevo |
| 40 · Studio MCP y herramientas | [studio-tooling](../../studio-tooling/SKILL.md) | Studio MCP, Rojo, herramientas y compatibilidad entre clientes | Ficha de capacidades, raíz, lugar, modo y recuperación |
| 41 · Sesiones y matchmaking | [session-routing](../../session-routing/SKILL.md) | Matchmaking, colas, teleport y admisión multiservidor | Ticket, generación, recuperación parcial y relevo |
| 42 · Simulación y tycoons | [factory-simulation](../../factory-simulation/SKILL.md) | Idle, tycoon, producción offline, máquinas e incrementales | Intervalos, receta versionada, límites y liquidación |
| 43 · Comercio y titularidad | [trade-integrity](../../trade-integrity/SKILL.md) | Trading, recibos inciertos, propiedad y restitución | Operación identificable, reserva, confirmación y conciliación |
| 44 · Construcción persistente | [persistent-building](../../persistent-building/SKILL.md) | Vivienda, colocación, parcelas y coedición | Ocupación, revisión, permiso y deshacer condicionado |
| 45 · Vehículos y monturas | [vehicle-physics](../../vehicle-physics/SKILL.md) | Coches, monturas, vuelo, barcos y conducción | Modelo de contacto, sesión de piloto, salida y rescate |

## Entradas y disciplinas transversales

| Áreas | Guía | Función | Entrega |
|---|---|---|---|
| 39, 40 | [studio](../../studio/SKILL.md) | Coordinar una petición amplia de Roblox o una intervención en Studio | Destino, alcance y decisión principal |
| 39, 31 | [create-game](../../create-game/SKILL.md) | /create-game, explorar una idea o retomar un proyecto | Brief recuperado, preguntas pendientes y siguiente decisión |
| 01, 39 | [roblox-brief](../../roblox-brief/SKILL.md) | Aclarar una fantasía de juego y sus límites | Brief con supuestos y alternativas |
| 01, 02, 05 | [design](../../design/SKILL.md) | Visión del juego y coordinación de decisiones de diseño | Pilares y prioridad del corte jugable |
| 09, 31 | [experience-architecture](../../experience-architecture/SKILL.md) | Mapa general de sistemas y actualizaciones | Fronteras de producto y dependencias |
| 02, 29, 30 | [gameplay](../../gameplay/SKILL.md) | Orientar una interacción todavía sin dominio | Verbo e intención dominante |
| 09 | [luau](../../luau/SKILL.md) | Convenciones de scripts y organización inicial | Ubicación y responsabilidad del módulo |
| 11 | [data](../../data/SKILL.md) | Orientar una petición de guardado o recuperación | Alcance y titular del dato |
| 13, 37 | [security](../../security/SKILL.md) | Clasificar un riesgo de seguridad en Roblox | Activos, actores y frontera de confianza |
| 13, 43 | [admin](../../admin/SKILL.md) | Panel de administración y operación de soporte | Acciones visibles, confirmación y registro |
| 14 | [performance](../../performance/SKILL.md) | Clasificar lag, tirones o consumo de recursos | Hipótesis por escena y dispositivo |
| 15, 17 | [qa](../../qa/SKILL.md) | Organizar criterios de aceptación y revisión de lanzamiento | Riesgos y casos pendientes |
| 08, 18 | [live](../../live/SKILL.md) | Distinguir operaciones de contenido y medición | Tipo de evento y calendario |
| 19, 34 | [world](../../world/SKILL.md) | Decidir cómo abordar el espacio jugable | Escala y forma del mapa |
| 20, 23, 35 | [art](../../art/SKILL.md) | Coordinar identidad audiovisual | Referencia común y decisiones por disciplina |
| 20, 27 | [roblox-references](../../roblox-references/SKILL.md) | Investigar referencias visuales, movimiento, forma y autor original | Dossier de evidencia visual y derechos |
| 27 | [roblox-pixel](../../roblox-pixel/SKILL.md) | Crear o reconstruir pixel art desde referencias | Silueta anatómica, oclusión, paleta y pivotes |
| 21 | [block-forge](../../block-forge/SKILL.md) | Objetos por bloques, armas, mascotas y props con texeles | Modelo en código, textura, fotos revisadas y GLB por piezas |
| 14, 16, 21 | [technical-art](../../technical-art/SKILL.md) | Optimizar geometría, materiales y variantes LOD | Coste por escena y detalle mínimo legible |
| 23, 28 | [animation-direction](../../animation-direction/SKILL.md) | Definir intención temporal, poses y ritmo | Hoja de poses y tiempos |
| 24, 35 | [game-juiciness](../../game-juiciness/SKILL.md) | Definir intensidad y prioridad de respuesta sensorial | Jerarquía de señales y límites |
| 25, 36 | [ui](../../ui/SKILL.md) | Orientar una petición de interfaz o usabilidad | Acción principal, salida y dispositivo |
| 25, 31 | [ui-architecture](../../ui-architecture/SKILL.md) | Modelar estados de pantallas y navegación compleja | Transiciones, foco y propietario por estado |
| 38 | [trend-intelligence](../../trend-intelligence/SKILL.md) | Investigar modalidades emergentes y contraejemplos | Radar fechado e hipótesis de oportunidad |
| 26, 28, 38 | [roblox-marketing](../../roblox-marketing/SKILL.md) | Planificar material promocional y rodaje | Promesa, tomas y permisos por pieza |

## Mantenimiento

Modificar primero el registro, propagar el cambio a las fichas de entrada y vistas del índice en la misma edición. Conservar los nombres antiguos mientras se sigan usando. Cada consulta tiene una condición y un destino. Para retirar una guía documentar sustituto, consumidores y compatibilidad. No exigir enlaces entre todas las entradas. El comprobador documental opcional se limita a estructura y referencias del registro. Solo se ejecuta por petición expresa.


[Inicio y planificación 0.37](../../create-game/references/planificacion.md)


[Contratos universales](../../systems-integration/references/contratos.md)


[Auditoría de juegos existentes](../../audit-game/SKILL.md)
