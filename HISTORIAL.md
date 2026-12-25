# Antecedentes hasta 0.33

Material histórico. Para el uso actual volver a la [portada](INICIO.md). Las órdenes antiguas de ejecución y configuración no autorizan acciones.

## Edición 0.33 · Estela

**Solo el usuario decide cuándo ejecutar pruebas.** Prepara casos y código sin ejecutar pruebas, validadores, simulaciones, CI, compilaciones, Studio ni MCP para probar. Todo resultado sigue pendiente hasta autorización expresa.

Abre Estela-33.html en la raíz del paquete. La especialización 45 conecta vehículos y monturas con control, física, red, animación y recuperación. Las entregas anteriores quedan como historial.

## Edición 0.32 · Umbral

**Solo el usuario decide cuándo ejecutar pruebas.** Prepara casos y código sin ejecutar pruebas, validadores, simulaciones, CI, compilaciones, Studio ni MCP para probar. Todo resultado sigue pendiente hasta autorización expresa.

Abre Umbral-32.html en la raíz del paquete. 43 cubre propiedad, transacciones y soporte. 44 aborda construcción y vivienda persistente. Los módulos son ejemplos pendientes de integración, sin instalación ni ejecución. Queda propuesta la especialidad 45 sobre vehículos, monturas y física. Los documentos anteriores se conservan como antecedentes.

## Edición 0.31 · Dársena

**Solo el usuario decide cuándo ejecutar pruebas.** Prepara casos y código sin ejecutar pruebas, validadores, simulaciones, CI, compilaciones, Studio ni MCP para probar. Todo resultado sigue pendiente hasta autorización expresa.

Abre Darsena-31.html en la raíz del paquete. 41 cubre sesiones, asignación y traslados. 42 trata simulación de producción, idle y tycoon. El código es de referencia, no está instalado ni ejecutado. Las ediciones anteriores se conservan como antecedentes. Tras esta entrega, la cartera propuesta conserva 43, 44 y 45.

## Edición 0.30 · Astrolabio

**Solo el usuario decide cuándo ejecutar pruebas.** Prepara casos y código sin ejecutar pruebas, validadores, simulaciones, CI, compilaciones, Studio ni MCP para probar. Todo resultado sigue pendiente hasta autorización expresa.

Abre Astrolabio-30.html en la raíz del paquete. 39 organiza producción y dirección creativa. 40 cubre Studio, MCP y portabilidad. La edición portable sirve para planificar sin instalar un servidor. El plugin incluye la configuración de transporte de Studio para Windows. Los fragmentos para otros clientes y macOS son ejemplos sin instalar. Consulta la cartera 41–45 en el manual. Las ediciones anteriores son antecedentes.

## Edición 0.29 · Faro

**Solo el usuario decide cuándo ejecutar pruebas.** Prepara casos y código sin ejecutar pruebas, validadores, simulaciones, CI, compilaciones, Studio ni MCP para probar. Todo resultado sigue pendiente hasta autorización expresa.

Abre Faro-29.html en la raíz del paquete. 37 aborda protección, confianza y comunidad. 38 desarrolla descubrimiento, oportunidades y marketing. Los ejemplos financieros son ficticios. No se autorizan gastos, publicaciones, mensajes, sanciones ni activación de servicios por instalar estas guías.

## Edición 0.28 · Eco

**Solo el usuario decide cuándo ejecutar pruebas.** Prepara casos y código sin ejecutar pruebas, validadores, simulaciones, CI, compilaciones, Studio ni MCP para probar. Todo resultado sigue pendiente hasta autorización expresa.

Abre Eco.html en la raíz del paquete. 35 cubre audio y música. 36 cubre accesibilidad y localización. Eco incluye fuentes sin grabaciones. Los capítulos anteriores se conservan como antecedentes.

## Edición 0.27 · Deriva

**El usuario decide cuándo ejecutar pruebas.** Prepara especificaciones, código y casos de aceptación. No ejecutes pruebas, validadores, simulaciones, CI, compilaciones de comprobación, Studio ni MCP para probar sin petición expresa. Los casos de las guías son propuestas pendientes.

Abre Deriva.html en la raíz del paquete. 33 cubre misiones y diálogos. 34 cubre generación y cambios del mundo. En un proyecto nuevo /create-game puede incluir las fichas opcionales --quests y --procedural. El ejemplo es de sesión. Las ediciones previas se conservan como antecedentes.

## Edición 0.26 · Puente

**El usuario decide cuándo ejecutar pruebas.** Prepara especificaciones, código y casos de aceptación. No ejecutes pruebas, validadores, simulaciones, CI, compilaciones de comprobación, Studio ni MCP para probar sin petición expresa. Los casos de las guías son propuestas pendientes.

Abre Puente.html en la raíz del paquete. Las especializaciones 31 y 32 comparten el ejemplo de sesión Puente. El controlador plano es independiente. /create-game añade fichas de integración y control en proyectos nuevos. Los materiales de ediciones anteriores se conservan como referencias.

# Edición 0.25 · IA y combate

**El usuario decide cuándo ejecutar pruebas.** Prepara guías, código y casos propuestos. «Con pruebas» significa escribirlas. No ejecutes pruebas, validadores, CI, simulaciones ni abras Studio o MCP para probar salvo petición expresa. Las instrucciones de prueba de cualquier guía describen una fase opcional. Esta regla prevalece sobre indicaciones de ejecución automática y se transmite a otros agentes.

Abre Vigia.html y Pixel-Referencias.html junto a esta carpeta en el ZIP. [Fuentes de Vigía](plugins/roblox-director/skills/npc-intelligence/assets/Vigia/README.md). La versión nueva se entrega sin ejecutar las pruebas finales.

# Roblox Director · 0.33.0 para Windows
Plugin local de Codex con el MCP oficial de Roblox Studio. No es un complemento de la cinta de Studio. No incluye Studio. La integración requiere el proceso local de Roblox.

## Instalación
1. Conserva esta carpeta completa en una ruta estable. Si recibiste el ZIP, descomprime antes de continuar. Abre PowerShell en Director-33, donde se encuentra este README.
2. Instala o actualiza [Roblox Studio](https://create.roblox.com/docs/studio/setup). Abre un lugar privado de pruebas. En Assistant → … → Manage MCP Servers activa Enable Studio as MCP server. Comprueba el lanzador con `Test-Path "$env:LOCALAPPDATA\Roblox\mcp.bat"`. Si devuelve False revisa la instalación antes de continuar. El plugin ya declara el servidor. Evita duplicarlo con Quick connect.
3. Con Codex CLI disponible, ejecuta

```powershell
codex plugin marketplace add .
codex plugin add roblox-director@roblox-local
codex plugin list --marketplace roblox-local --json
```

4. Reinicia Codex y abre una conversación nueva. Prueba «Usa Roblox Director. Enumera las instancias de Studio y devuelve nombre, place ID, estado y herramientas disponibles. Solo lectura». Contrasta el resultado con la ventana abierta y el indicador de conexión de Studio. Si falta una herramienta, comprueba versión, permisos y conexión.
5. Para retirar el plugin usa `codex plugin remove roblox-director@roblox-local`. El registro del catálogo es independiente.

## Uso
- «Diseña la primera expedición de rescate para dos jugadores. Calcula la duración de cada ruta y prueba qué ocurre si uno se va».
- «Inspecciona el HUD de este lugar. Propón y aplica una corrección del foco de mando. Documenta las vistas que hayas comprobado».
- «En el lugar de prueba integra el ejemplo de administración con mi controlador de rondas. Comprueba qué ocurre al pausar durante una partida».

El MCP puede actuar sobre lugares accesibles a tu cuenta. Revisa el destino y los permisos. La política de las guías orienta al agente y no sustituye los permisos de Roblox. No se incluyen credenciales. [Documentación MCP](https://create.roblox.com/docs/studio/mcp) · [Plugins de Codex](https://developers.openai.com/plugins/build/plugins) · [Ejemplo](plugins/roblox-director/skills/admin/example/README.md)


## Nuevos flujos
- «Usa $roblox-brief. Entrevístame antes de diseñar y compara oportunidades actuales para mi primer juego».
- «Usa $roblox-marketing. Define los planos de presentación de este juego y dime qué hay que capturar».
- [Índice de diseño](plugins/roblox-director/skills/design/references/indice.md). Las especialidades son instrucciones para Codex. La producción de archivos multimedia depende de las herramientas y el material disponible.

Si ya tienes el catálogo roblox-local registrado desde otra ruta, conserva una copia y actualiza la fuente existente en lugar de registrar dos catálogos con el mismo nombre. Comprueba que la versión instalada sea 0.33.0.

## Taller de arte
- «Estudia en Pinterest y otras fuentes cómo se sujeta y mueve un farol. Adáptalo al lenguaje de formas de mi juego y justifica cada cambio».
- «Usa esta imagen de referencia. Identifica si son píxeles reales y separa las piezas para animar. Comprueba que no quedan huecos al abrir».
- [Investigación](plugins/roblox-director/skills/roblox-references/SKILL.md) · [Taller](plugins/roblox-director/skills/roblox-references/references/taller.md) · [Pixel art](plugins/roblox-director/skills/roblox-pixel/SKILL.md) · [Integración](plugins/roblox-director/skills/roblox-pixel/references/studio.md)

La investigación usa la búsqueda web disponible para Codex. No instala un conector ni inicia sesión en Pinterest. El inspector opcional requiere Python y Pillow. Solo analiza PNG de cuadrícula regular. La edición de imágenes se realiza con las herramientas habilitadas en el entorno.

## Cuatro capacidades · versión 0.33.0
Todas las Skills incorporan el [protocolo común](plugins/roblox-director/skills/studio/references/protocolo.md). Para un proyecto amplio pide explícitamente «Usa Roblox Director y empieza por la Skill studio». Para una tarea concreta selecciona la especialidad, por ejemplo $roblox-pixel. Estas instrucciones operan una vez cargada la Skill. No hay un proceso en segundo plano. Las herramientas de búsqueda y Studio dependen de tu entorno.

## Continuidad del proyecto
En las 18 Skills se integran [memoria](plugins/roblox-director/skills/studio/references/memoria.md), [coherencia](plugins/roblox-director/skills/studio/references/coherencia.md), [aprendizaje](plugins/roblox-director/skills/studio/references/errores.md) y [dirección](plugins/roblox-director/skills/studio/references/direccion.md).

[Uso y formato del registro local](plugins/roblox-director/skills/studio/references/operaciones.md). Requiere Python 3.10 o posterior sin paquetes adicionales. No crea una base global ni sincroniza automáticamente con Studio. Para retomar un juego abre su carpeta y selecciona la especialidad del plugin. Las decisiones de ejemplo son ficticias.

## Game Designer profesional
Abre [el índice de investigación](plugins/roblox-director/skills/design/references/indice.md) o pide «Usa $design de Roblox Director. Diseña un tycoon cooperativo de mascotas para teléfono y prueba qué ocurre si alguien empieza con saldo cero». El manual HTML viene junto a la carpeta del plugin. La simulación opcional requiere Python 3.10 o posterior.

## Motivación y reglas
- [Game Psychology](plugins/roblox-director/skills/game-psychology/SKILL.md). Prueba «Usa $game-psychology para distinguir si mis jugadores siguen la flecha o aprenden a orientarse».
- [Game Mechanics](plugins/roblox-director/skills/game-mechanics/SKILL.md). Prueba «Usa $game-mechanics para revisar el salto al borde de una plataforma y comprobar que no hay un segundo impulso».
- Las instrucciones se aplican al cargar una Skill. Los laboratorios requieren Python 3.10+ y Lune respectivamente. El manual HTML funciona al abrirlo en un navegador local sin instalar el plugin. Las fichas de experiencias son públicas y no contienen métricas privadas.

## Economía y monetización
- [Game Economy](plugins/roblox-director/skills/economy/SKILL.md) amplía la especialización existente. Prueba «Usa $economy para medir el P90 hasta la primera mejora y detectar bloqueos al empezar sin saldo».
- [Monetización](plugins/roblox-director/skills/monetization/SKILL.md). Prueba «Usa $monetization para comparar un pase de cosméticos con una suscripción y simular una compra duplicada».
- Manual independiente Economia-Monetizacion.html en el ZIP. Ningún laboratorio realiza operaciones de compra. Desde Director-33 puedes ejecutar las pruebas con Python 3.10+ y Lune.

    python plugins/roblox-director/skills/economy/scripts/model.py

    lune run plugins/roblox-director/skills/monetization/scripts/test_receipt.luau

## Progresión y retención
- [Game Progression](plugins/roblox-director/skills/game-progression/SKILL.md). Prueba «Usa $game-progression para diseñar las primeras cuatro visitas de mi RPG, calcula cuánto tardan dos perfiles y revisa qué ocurre al saltar dos niveles».
- [Player Retention](plugins/roblox-director/skills/player-retention/SKILL.md). Prueba «Usa $player-retention para comprobar si la caída de D7 se explica por adquisición, rendimiento o falta de objetivos».
- Abre Progresion-Retencion.html en el ZIP. Para ejecutar las pruebas desde Director-33 usa Lune y Python 3.10+.

    lune run plugins/roblox-director/skills/game-progression/scripts/test_progress.luau

    python plugins/roblox-director/skills/player-retention/scripts/retention.py --test

Los modelos funcionan localmente sin transmitir datos. Studio, el cliente de Roblox y los paneles de Creator Hub requieren verificaciones específicas del proyecto.

## Bucles y primera experiencia
- [Game Loops](plugins/roblox-director/skills/game-loops/SKILL.md). «Usa $game-loops para proponer dos segundas vueltas en un tycoon y comprobar en qué momento se decide repetir».
- [Onboarding y FTUE](plugins/roblox-director/skills/roblox-ftue/SKILL.md). «Usa $roblox-ftue para diseñar una entrada en móvil y mando con práctica opcional, reanudación y prueba sin pista».
- El manual Bucles-FTUE.html del ZIP incluye un prototipo local y dos calculadoras. No requiere instalación. Desde Director-33, con Lune y Python 3.10+ puedes comprobar los ejemplos del plugin.

    lune run plugins/roblox-director/skills/roblox-ftue/scripts/test_guide.luau

    python plugins/roblox-director/skills/game-loops/scripts/loops.py --test

Las pruebas de los modelos no acceden a Roblox ni a datos privados. Para comprobar telemetría publicada, dispositivos reales y comportamiento de jugadores, sigue la ficha FTUE.

## Balance, dificultad y recompensas
- [Game Balance](plugins/roblox-director/skills/game-balance/SKILL.md). «Usa $game-balance para ajustar el jefe de mi RPG para uno o tres jugadores y revisar el tiempo que queda para esquivar».
- [Reward Systems](plugins/roblox-director/skills/reward-systems/SKILL.md). «Usa $reward-systems para comparar una pieza gratuita al 5 % con un selector tras veinte victorias y comprobar si se duplica al reconectar».
- Abre Balance-Recompensas.html en el ZIP para trabajar sin instalar el plugin. Desde Director-33 ejecuta los ejemplos con Python 3.10+ y Lune.

    python plugins/roblox-director/skills/game-balance/scripts/combat.py --test

    lune run plugins/roblox-director/skills/reward-systems/scripts/test_reward.luau

Los laboratorios son locales y no realizan compras. Los ejemplos no son scripts de servidor listos para producción.

## Social y LiveOps
Abre Social-LiveOps.html en el ZIP. Pide a $social-multiplayer que reproduzca una invitación que llega tras cerrar la sala. Pide a $liveops-content que pruebe el final de temporada durante una partida. Pruebas sin Studio desde Director-33 con Lune y Python 3.10+.

    lune run plugins/roblox-director/skills/social-multiplayer/scripts/test_session.luau
    python plugins/roblox-director/skills/liveops-content/scripts/plan.py --test

Consulta [el protocolo de conexión y UI](plugins/roblox-director/skills/ui/references/estados.md). El plugin aporta instrucciones y modelos locales. Cada experiencia necesita su implementación y pruebas en Studio.

## Edición 0.13
Abre Experiencia.html y Prisma.rbxl en la raíz del ZIP. [Proyecto Luau y pruebas](plugins/roblox-director/skills/experience-architecture/assets/Prisma/README.md). Abre el lugar como archivo independiente en Studio. No reemplaces el juego principal. Los cambios en el plugin no se propagan solos al lugar.

## Edición 0.14
Abre Ingenieria-Redes.html y PrismaRed.rbxl en la raíz del ZIP. [Código fuente y ensayos](plugins/roblox-director/skills/advanced-luau/assets/PrismaRed/README.md). Prisma.rbxl sigue siendo el ejemplo anterior con persistencia opcional. PrismaRed es independiente y efímero. No reemplaza proyectos existentes.

## Edición 0.15
Abre Datos-Inventario.html y PrismaVault.rbxl desde el ZIP. Lee [la guía técnica](plugins/roblox-director/skills/data-persistence/assets/PrismaVault/README.md). Conserva los ejemplos anteriores. Usa $create-game o pide al agente que inicie Create Game. La edición portátil separada incluye la estructura de proyecto para Claude Code, Antigravity y Codex. Elige una sola instalación por proyecto para evitar duplicados.

## Edición 0.16
Abre Seguridad-Rendimiento.html y PrismaOps.rbxl en la raíz del ZIP. [Configuración de pruebas y fuentes](plugins/roblox-director/skills/security-admin/assets/PrismaOps/README.md). Los dos permisos empiezan vacíos. La ubicación de las guías portátiles sigue siendo .agents/skills. En Codex usa $create-game y en Claude Code o Antigravity /create-game.

## Edición 0.17
Abre QA-Contenido.html y PrismaLab.rbxl del ZIP. Consulta el [laboratorio](plugins/roblox-director/skills/automated-qa/assets/PrismaLab/README.md) y los [originales de Lumen](plugins/roblox-director/skills/content-pipeline/assets/README.md).

## Edición 0.18
Abre Arte-Tecnico.html en la raíz del ZIP. Consulta [Arte técnico](plugins/roblox-director/skills/technical-art/SKILL.md) y su [laboratorio](plugins/roblox-director/skills/technical-art/assets/README.md). Las variantes GLB no reemplazan automáticamente los ejemplos anteriores.

## Edición 0.19
Abre Entregas-Analitica.html y PrismaPulse.rbxl del ZIP. Consulta [CI local](plugins/roblox-director/skills/release-engineering/assets/PrismaPulse/README.md) y [cohortes](plugins/roblox-director/skills/game-analytics/assets/README.md). No se publica ni se envían métricas automáticamente.

## Edición 0.20
Abre Atlas-Mundos.html y PuertoNacar.rbxl del ZIP. Consulta [Puerto Nácar](plugins/roblox-director/skills/world-building/assets/PuertoNacar/README.md) y el [atlas](plugins/roblox-director/skills/art-direction/assets/Atlas.md).

## Edición 0.21
Abre Bruma-3D.html del ZIP y consulta [modelos y pruebas](plugins/roblox-director/skills/blender-engineering/assets/Bruma/README.md) y [referencias visuales](plugins/roblox-director/skills/character-design/assets/Atlas.md). No hay publicaciones ni sustitución automática de recursos.

## Edición 0.22
Abre Pulso.html y Pulso.rbxl del ZIP. [Laboratorio](plugins/roblox-director/skills/advanced-animation/assets/Pulso/README.md) y [sonido](plugins/roblox-director/skills/effects-audio/assets/README.md).

## Edición 0.23
Abre Faro.html y Faro.rbxl del ZIP. [Laboratorio](plugins/roblox-director/skills/interface-systems/assets/Faro/README.md) y [campaña](plugins/roblox-director/skills/visual-marketing/assets/Ficha.md).

## Edición 0.24
Abre Marea.html y Marea.rbxl del ZIP. [Atlas y cámara](plugins/roblox-director/skills/sprite-engineering/assets/Marea/README.md) y [producción](plugins/roblox-director/skills/cinematic-production/assets/Corte/README.md). La prueba audiovisual requiere FFmpeg y ffprobe en PATH.
