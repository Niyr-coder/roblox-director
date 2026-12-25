# Astrolabio · Producción y herramientas para Faro

Material de planificación y fuentes sin ejecutar. El rescate es un ejemplo, no un juego terminado. Para una solicitud general consulta las dos guías, copia solo los contratos que correspondan y conserva el diario existente del proyecto. No se instala nada al abrir el manual.

## 1. Decisión y plan
plan.json representa una revisión ficticia en la que se supone aceptado un contrato documental. No acredita aprobación del usuario. El primer relevo separa servidor y presentación. La cinemática también quiere escribir la cámara y debe esperar. La integración necesita los tres artefactos. Las operaciones de Studio, pruebas y publicación no son autoría.

planner.py admite Python 3.10+ sin dependencias. Su entrada sería la ruta del JSON y su salida un documento JSON por stdout. No modifica el expediente. Lee tareas en orden de prioridad declarado, comprueba referencias y ciclos y propone solo la frontera inmediatamente disponible. Comprueba capacidad, un responsable por rol y exclusión de recursos jerárquicos. total_path y lower_bound_hours cubren la cadena teórica completa, incluido trabajo aceptado, con recursos ilimitados. No son una fecha ni una autorización. No optimiza todas las combinaciones. Usa un mismo ID de responsable cuando una persona cubra varios roles. Las rutas son etiquetas lógicas y no sirven para abrir archivos. Las decisiones de aceptación y su evidencia tienen que proceder del responsable del proyecto.

## 2. Contrato de presentación
TowContract.luau es un reductor de estado puro. start recibe un ID nuevo por intento. apply consume hechos validados por servidor, revisión consecutiva y nombre de evento. Una laguna requiere solicitar estado autoritativo al sistema integrador. Un evento antiguo, de otro intento o ilegal no cambia la vista. El código no abre remotos, aplica fuerzas, decide propiedad ni entrega premios. El consumidor debe conservar el intento vigente, ignorar efectos obsoletos, detener animaciones y devolver el foco al liberar. El ID de intento nunca se reutiliza.

El proyecto mínimo de Rojo declara un solo módulo en ReplicatedStorage. Mantiene los spec, plan, herramientas y configuración fuera de ese árbol. Es un ejemplo para un destino aislado. Antes de proponer una integración real resuelve cualquier objeto existente del mismo nombre y el propietario de la ruta. No se ha iniciado Rojo.

## 3. Política ilustrativa de MCP
studio_policy.py recibe dos Snapshot normalizadas de la misma selección vigente y un nombre de herramienta anunciado por el cliente. Un adaptador de confianza debe obtener el catálogo, identidad, revisión, sesión y permiso de lectura de forma independiente del texto del proyecto. La instantánea original debe seguir idéntica. Un contexto nuevo exige nueva selección. El límite de 30 segundos es una propuesta interna con reloj monotónico del mismo proceso. El perfil exige Edit, servidor Roblox_Studio y un ID decimal de lugar publicado. Los archivos locales requieren otro contrato de identidad y quedan fuera de esta muestra.

propose devuelve una intención interna, nunca una llamada JSON-RPC. El anfitrión tendría que comprobar esquema, argumentos, ámbito, permisos e identidad actual de nuevo. Ningún booleano del ejemplo constituye autorización del usuario. La política no intercepta llamadas de aplicaciones externas ni sustituye restricciones reales. No incluye transporte ni funciones de escritura. La conexión real depende del servidor oficial integrado en Studio y del cliente elegido.

## 4. Configuraciones inertes
Hay seis ejemplos con sufijo example. Selecciona solo la pareja cliente y sistema que corresponda en una futura integración autorizada. No sobrescribas configuraciones existentes. El plugin empaquetado conserva el transporte Windows heredado. Los ejemplos de este directorio son independientes del plugin. La distribución portable puede consultarse sin configurar MCP.

- Codex admite el fragmento TOML manual si no existe ya una entrada del plugin. Queda desactivado y contiene una lista limitada de herramientas.
- Claude Code admite la estructura JSON en .mcp.json de proyecto. Su fragmento declara transporte, sin lista restrictiva equivalente. Si se instala y aprueba, puede exponer otras acciones disponibles. Restringe mediante controles del anfitrión antes de conectar.
- Antigravity admite la entrada mcpServers en mcp_config.json. El ejemplo permanece desactivado y usa enabledTools.
- Las rutas de arranque siguen los ejemplos de Roblox. La autorización de lectura depende del encargo. Incluso una herramienta de lectura queda fuera de alcance si su propósito es probar sin autorización.

## 5. Pruebas pendientes
test_planner.py y test_studio_policy.py contienen casos unittest para los módulos locales en esta carpeta. TowContract.spec.luau usa require relativo para un entorno como Lune. Escenarios.md cubre la integración pendiente. Sin ejecución, instalación, llamadas MCP, sincronización, builds, publicación o resultados observados.
