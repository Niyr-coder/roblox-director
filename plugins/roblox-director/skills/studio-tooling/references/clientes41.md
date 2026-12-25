# Studio MCP entre clientes · 0.41

## Elegir la ruta adecuada
Para ideación, investigación, scripts locales y planificación utiliza la carpeta del juego y el diario. Para leer o editar una escena concreta, identifica si el cliente puede iniciar procesos en la máquina donde corre Studio. El servidor integrado de Roblox usa transporte stdio local. Un cliente en un contenedor remoto puede trabajar sobre archivos compartidos mientras la intervención en Studio queda pendiente. [Servidor de Studio](https://create.roblox.com/docs/studio/mcp)

## Configuración por cliente
| Cliente | Archivo y ámbito | Decisión de integración |
|---|---|---|
| Codex | config.toml del usuario o configuración de proyecto admitida en un proyecto de confianza | Incorporar solo la tabla mcp_servers correspondiente. Si se usa el manifiesto MCP del plugin, revisar primero si el servidor ya está declarado. |
| Claude Code | .mcp.json para compartir la definición en el proyecto | Incorporar la entrada dentro de mcpServers conservando el resto. El cliente puede solicitar aprobación de la configuración compartida. |
| Antigravity | mcp_config.json de la superficie seleccionada | En IDE, usar la configuración de servidores del cliente para localizar el archivo efectivo. Distinguir IDE, app y CLI. Conservar el ámbito del equipo o del usuario según el pedido. |

Las plantillas llevan el sufijo example y permanecen inactivas. Para instalación autorizada, identificar primero cliente, ámbito y sistema operativo del proceso que iniciará el servidor. Leer únicamente la configuración pertinente. Comparar identificador y comando con las entradas existentes, incluida la conexión rápida de Studio. Si ya hay una definición equivalente, reutilizarla. Si un identificador apunta a otro servidor, presentar la colisión. Conservar comentarios de TOML, otras tablas, variables privadas y permisos existentes. Documentar el cambio mínimo y cómo retirar solo esa entrada.

En Windows la expansión de LOCALAPPDATA corresponde a cmd.exe. En macOS usar el ejecutable de StudioMCP de la aplicación instalada. En una instalación personalizada localizar el ejecutable real antes de cambiar la ruta. El plugin distribuido incluye la definición Windows. Para usar el plugin con manifiesto en macOS, adaptar el comando del manifiesto seleccionado antes de habilitarlo, o usar la edición portátil con la entrada macOS del cliente.

[Codex MCP](https://developers.openai.com/codex/mcp/) · [Claude Code MCP](https://code.claude.com/docs/en/mcp) · [Antigravity MCP](https://antigravity.google/docs/mcp/)

## Capacidades, destino y sesión
Distinguir definición preparada, proceso disponible, conexión establecida, catálogo anunciado y lugar seleccionado. Registrar cada estado solo con evidencia de la sesión autorizada. Descubrir capacidades por su significado. Identificar herramientas de lectura, inspección de instancias, edición, Play y publicación según disponibilidad efectiva. Conservar por separado la operación que pidió el usuario. Un permiso de edición no inicia una fase de pruebas.

Antes de una escritura identificar raíz, universo, lugar, sesión de Studio, modo y revisión origen. Si el lugar es local y todavía carece de ID publicado, vincularlo por archivo y selección observada. Ante dos destinos indistinguibles, continuar con el material local y resolver únicamente el destino. Si existe un proyecto Rojo, documentar qué rutas controla antes de escribir. Un cambio de sesión invalida las referencias temporales a instancias.

## Cambios y recuperación
En un cambio autorizado guardar el estado anterior pertinente y la ruta afectada. Aplicar una edición delimitada en la fuente que controla el recurso. Si se pierde la conexión después del envío, registrar resultado incierto. Recuperar la selección y leer el estado antes de decidir si repetir. Conservar la evidencia en el diario de proyecto con cliente, lugar, versión y alcance. Al pasar de Codex a Claude o Antigravity, el nuevo cliente recupera la revisión documental y establece su propia sesión.

## Diagnóstico por síntoma
| Síntoma | Lectura inicial | Recuperación propuesta |
|---|---|---|
| Servidor ausente | Cliente, ámbito activo, formato y ruta del proceso | Corregir la definición efectiva dentro del encargo |
| Doble servidor | Conexión rápida, plugin y configuración manual | Identificar cuál posee la sesión antes de consolidar |
| Catálogo parcial | Capacidades realmente anunciadas | Preparar el cambio local o limitar la intervención a lectura |
| Lugar equivocado | Raíz, selección, modo y propiedad Rojo | Suspender escritura afectada y resolver destino |
| Timeout después de editar | Revisión previa, recurso y efecto esperado | Conciliar antes de reintentar |
| Equipo remoto | Máquina que inicia el proceso y acceso al lugar | Entregar archivos y una nota de relevo al cliente local |

## Ocho capacidades
Recuperar la decisión vigente del proyecto. Investigar qué configuración admite el cliente. Comparar conexión rápida y manual si ambas encajan. Elegir por ámbito y facilidad de reversión. Cuestionar la identidad del destino antes de editar. Coordinar la fuente de Rojo y Studio. Registrar incidentes de conexión con versión y síntoma. Continuar con la siguiente tarea autorizada y conservar la verificación pendiente.

## Casos preparados
Planificar la apertura del mismo proyecto desde dos clientes, una reconexión con dos lugares abiertos, un servidor duplicado, una instalación Mac fuera de la ruta habitual, una herramienta de escritura ausente y un resultado de edición incierto. Para cada caso registrar estado previo, acción autorizada, resultado esperado y recuperación. La ejecución corresponde al usuario.

## Fragmentos de configuración
- [Codex · windows](../assets/Clientes/codex-windows.example.toml)
- [Claude · windows](../assets/Clientes/claude-windows.example.json)
- [Antigravity · windows](../assets/Clientes/antigravity-windows.example.json)
- [Codex · macos](../assets/Clientes/codex-macos.example.toml)
- [Claude · macos](../assets/Clientes/claude-macos.example.json)
- [Antigravity · macos](../assets/Clientes/antigravity-macos.example.json)
