<p align="center">
  <img src="plugins/roblox-director/skills/world-building/assets/PuertoNacar/Puerto.png" alt="Puerto Nácar, un mapa de islas unidas por puentes alrededor de un faro" width="100%">
</p>

<h1 align="center">Roblox Director</h1>

<p align="center">Un plugin para Codex con 75 skills en español para diseñar, construir y mejorar juegos de Roblox.</p>

<p align="center">
  <img alt="Versión 1.0" src="https://img.shields.io/badge/versi%C3%B3n-1.0-ED5942">
  <img alt="75 skills" src="https://img.shields.io/badge/skills-75-16354D">
  <img alt="En español" src="https://img.shields.io/badge/idioma-espa%C3%B1ol-2E8B7A">
  <a href="LICENSE"><img alt="Licencia CC BY 4.0" src="https://img.shields.io/badge/licencia-CC%20BY%204.0-F4B438"></a>
</p>

<p align="center">
  <a href="#instalación">Instalación</a> ·
  <a href="#primer-uso">Primer uso</a> ·
  <a href="#skills">Skills</a> ·
  <a href="#licencia-y-créditos">Licencia y créditos</a>
</p>

---

## Qué hace

Roblox Director le da a tu agente de IA guías especializadas para trabajar en un juego de Roblox, desde la primera idea hasta las actualizaciones después del lanzamiento.

- **Empezar un juego.** `create-game` te hace las preguntas que faltan y deja un plan con tus decisiones.
- **Mejorar uno que ya existe.** `audit-game` revisa diseño, código, arte, interfaz, rendimiento y monetización, y ordena qué arreglar primero.
- **Resolver algo puntual.** Hay skills para combate, guardado de datos, animación, economía, interfaz y mucho más.
- **Retomar donde quedaste.** Las decisiones se guardan en tu proyecto para seguir en otra sesión.

<table>
  <tr>
    <td width="50%"><img src="plugins/roblox-director/skills/blender-engineering/assets/Bruma/model/Bruma.png" alt="Bruma, un zorro azul con bufanda roja y bolso"></td>
    <td width="50%"><img src="plugins/roblox-director/skills/content-pipeline/assets/Lumen.png" alt="Lumen, una criatura turquesa con antena luminosa"></td>
  </tr>
  <tr>
    <td align="center"><b>Bruma</b>, con su archivo de Blender, FBX y GLB</td>
    <td align="center"><b>Lumen</b>, con su archivo de Blender, FBX y GLB</td>
  </tr>
</table>

<p align="center">
  <img src="plugins/roblox-director/skills/block-forge/assets/KatanaJade/salida/fotos/hoja.png" alt="Katana Jade, una espada por bloques con un dragón verde que sube por la hoja, vista desde seis ángulos" width="100%">
</p>

<p align="center"><b>Katana Jade</b>, hecha con la forja de bloques. Incluye el modelo en código, el GLB y un lugar de Studio</p>

## Instalación

Necesitas [Codex CLI](https://github.com/openai/codex). Abre PowerShell y ejecuta:

```powershell
git clone https://github.com/Niyr-coder/roblox-director.git
cd roblox-director
codex plugin marketplace add .
codex plugin add roblox-director@roblox-local
```

Deja la carpeta en un lugar permanente. El plugin incluye la conexión con Studio MCP para Windows. Para otros casos revisa [MCP y clientes](plugins/roblox-director/skills/studio-tooling/references/clientes41.md).

## Primer uso

Abre una conversación nueva de Codex en la carpeta de tu juego y pide:

| Si quieres | Escribe |
|---|---|
| Empezar un juego | `Usa create-game y abre el Guided Journey` |
| Mejorar uno que ya tienes | `Usa audit-game y prepara un plan de mejoras` |

La [portada](INICIO.md) reúne las guías principales.

## Skills

**Idea y diseño**

[`roblox-brief`](plugins/roblox-director/skills/roblox-brief/SKILL.md) · [`design`](plugins/roblox-director/skills/design/SKILL.md) · [`game-mechanics`](plugins/roblox-director/skills/game-mechanics/SKILL.md) · [`game-loops`](plugins/roblox-director/skills/game-loops/SKILL.md) · [`game-progression`](plugins/roblox-director/skills/game-progression/SKILL.md) · [`game-balance`](plugins/roblox-director/skills/game-balance/SKILL.md) · [`game-psychology`](plugins/roblox-director/skills/game-psychology/SKILL.md) · [`roblox-ftue`](plugins/roblox-director/skills/roblox-ftue/SKILL.md) · [`quest-design`](plugins/roblox-director/skills/quest-design/SKILL.md) · [`reward-systems`](plugins/roblox-director/skills/reward-systems/SKILL.md)

**Programación y sistemas**

[`luau`](plugins/roblox-director/skills/luau/SKILL.md) · [`advanced-luau`](plugins/roblox-director/skills/advanced-luau/SKILL.md) · [`experience-architecture`](plugins/roblox-director/skills/experience-architecture/SKILL.md) · [`systems-integration`](plugins/roblox-director/skills/systems-integration/SKILL.md) · [`network-replication`](plugins/roblox-director/skills/network-replication/SKILL.md) · [`player-controller`](plugins/roblox-director/skills/player-controller/SKILL.md) · [`gameplay`](plugins/roblox-director/skills/gameplay/SKILL.md) · [`combat-engineering`](plugins/roblox-director/skills/combat-engineering/SKILL.md) · [`npc-intelligence`](plugins/roblox-director/skills/npc-intelligence/SKILL.md) · [`vehicle-physics`](plugins/roblox-director/skills/vehicle-physics/SKILL.md) · [`inventory-equipment`](plugins/roblox-director/skills/inventory-equipment/SKILL.md) · [`factory-simulation`](plugins/roblox-director/skills/factory-simulation/SKILL.md) · [`persistent-building`](plugins/roblox-director/skills/persistent-building/SKILL.md) · [`procedural-worlds`](plugins/roblox-director/skills/procedural-worlds/SKILL.md) · [`session-routing`](plugins/roblox-director/skills/session-routing/SKILL.md) · [`social-multiplayer`](plugins/roblox-director/skills/social-multiplayer/SKILL.md)

**Datos y seguridad**

[`data`](plugins/roblox-director/skills/data/SKILL.md) · [`data-persistence`](plugins/roblox-director/skills/data-persistence/SKILL.md) · [`security`](plugins/roblox-director/skills/security/SKILL.md) · [`security-admin`](plugins/roblox-director/skills/security-admin/SKILL.md) · [`admin`](plugins/roblox-director/skills/admin/SKILL.md) · [`trade-integrity`](plugins/roblox-director/skills/trade-integrity/SKILL.md) · [`player-safety`](plugins/roblox-director/skills/player-safety/SKILL.md)

**Arte, animación y audio**

[`art`](plugins/roblox-director/skills/art/SKILL.md) · [`art-direction`](plugins/roblox-director/skills/art-direction/SKILL.md) · [`character-design`](plugins/roblox-director/skills/character-design/SKILL.md) · [`blender-engineering`](plugins/roblox-director/skills/blender-engineering/SKILL.md) · [`block-forge`](plugins/roblox-director/skills/block-forge/SKILL.md) · [`technical-art`](plugins/roblox-director/skills/technical-art/SKILL.md) · [`sprite-engineering`](plugins/roblox-director/skills/sprite-engineering/SKILL.md) · [`roblox-pixel`](plugins/roblox-director/skills/roblox-pixel/SKILL.md) · [`roblox-references`](plugins/roblox-director/skills/roblox-references/SKILL.md) · [`advanced-animation`](plugins/roblox-director/skills/advanced-animation/SKILL.md) · [`animation-direction`](plugins/roblox-director/skills/animation-direction/SKILL.md) · [`effects-audio`](plugins/roblox-director/skills/effects-audio/SKILL.md) · [`interactive-audio`](plugins/roblox-director/skills/interactive-audio/SKILL.md) · [`game-juiciness`](plugins/roblox-director/skills/game-juiciness/SKILL.md) · [`cinematic-production`](plugins/roblox-director/skills/cinematic-production/SKILL.md) · [`content-pipeline`](plugins/roblox-director/skills/content-pipeline/SKILL.md)

**Mundos e interfaz**

[`world`](plugins/roblox-director/skills/world/SKILL.md) · [`world-building`](plugins/roblox-director/skills/world-building/SKILL.md) · [`ui`](plugins/roblox-director/skills/ui/SKILL.md) · [`ui-architecture`](plugins/roblox-director/skills/ui-architecture/SKILL.md) · [`interface-systems`](plugins/roblox-director/skills/interface-systems/SKILL.md) · [`global-access`](plugins/roblox-director/skills/global-access/SKILL.md)

**Economía y crecimiento**

[`economy`](plugins/roblox-director/skills/economy/SKILL.md) · [`monetization`](plugins/roblox-director/skills/monetization/SKILL.md) · [`player-retention`](plugins/roblox-director/skills/player-retention/SKILL.md) · [`game-analytics`](plugins/roblox-director/skills/game-analytics/SKILL.md) · [`growth-intelligence`](plugins/roblox-director/skills/growth-intelligence/SKILL.md) · [`trend-intelligence`](plugins/roblox-director/skills/trend-intelligence/SKILL.md) · [`roblox-marketing`](plugins/roblox-director/skills/roblox-marketing/SKILL.md) · [`visual-marketing`](plugins/roblox-director/skills/visual-marketing/SKILL.md)

**Producción y lanzamiento**

[`create-game`](plugins/roblox-director/skills/create-game/SKILL.md) · [`audit-game`](plugins/roblox-director/skills/audit-game/SKILL.md) · [`studio`](plugins/roblox-director/skills/studio/SKILL.md) · [`studio-tooling`](plugins/roblox-director/skills/studio-tooling/SKILL.md) · [`production-direction`](plugins/roblox-director/skills/production-direction/SKILL.md) · [`qa`](plugins/roblox-director/skills/qa/SKILL.md) · [`automated-qa`](plugins/roblox-director/skills/automated-qa/SKILL.md) · [`performance`](plugins/roblox-director/skills/performance/SKILL.md) · [`performance-engineering`](plugins/roblox-director/skills/performance-engineering/SKILL.md) · [`release-engineering`](plugins/roblox-director/skills/release-engineering/SKILL.md) · [`live`](plugins/roblox-director/skills/live/SKILL.md) · [`liveops-content`](plugins/roblox-director/skills/liveops-content/SKILL.md)

## Qué hay en el repositorio

| Carpeta o archivo | Contenido |
|---|---|
| [`plugins/roblox-director`](plugins/roblox-director) | El plugin con sus 75 skills |
| [`manuales`](manuales) | Manuales ilustrados en HTML. Descárgalos y ábrelos en el navegador |
| [`Laboratorio`](Laboratorio) | Lugares de ejemplo `.rbxl` para abrir en Roblox Studio |
| [`INICIO.md`](INICIO.md) | Portada con las guías principales |
| [`HISTORIAL.md`](HISTORIAL.md) | Ediciones anteriores. Donde dice «raíz del ZIP», busca en `manuales` o `Laboratorio` |

## Antes de usarlo en tu juego

- El código Luau y los lugares de ejemplo son material de referencia. Las verificaciones de la [candidata](plugins/roblox-director/skills/automated-qa/assets/Candidata/Candidata-RC1.md) siguen pendientes, así que pruébalos en una copia de tu juego.
- El agente prepara las pruebas y espera a que tú le pidas ejecutarlas.
- Con Studio MCP conectado, el agente puede modificar el lugar que tengas abierto. Guarda una copia antes.

## La otra edición

[Roblox Director Portable](https://github.com/Niyr-coder/roblox-director-portable) trae las mismas skills en una carpeta lista para abrir con Claude Code y otros agentes, sin instalar un plugin.

## Licencia y créditos

Creado por **[Niyr-coder](https://github.com/Niyr-coder)** y publicado con licencia [Creative Commons Atribución 4.0](LICENSE).

Puedes usarlo, modificarlo y compartirlo, también en proyectos comerciales, **siempre que des crédito**. Si lo compartes o publicas algo adaptado de aquí, incluye el autor, el enlace, la licencia y si hiciste cambios. Puedes copiar este texto:

```text
Roblox Director, por Niyr-coder
https://github.com/Niyr-coder/roblox-director
Licencia CC BY 4.0: https://creativecommons.org/licenses/by/4.0/deed.es
```

Las obras y marcas de terceros están en [CREDITOS.md](CREDITOS.md).
