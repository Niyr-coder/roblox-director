# PrismaLab · entorno aislado
Desde esta carpeta usa Python 3.10+, Pillow, Lune, Rojo, StyLua y luau-lsp en PATH. En CI usa un checkout limpio, fija las versiones de tu entorno validado y ejecuta sin optimizaciones de Python.

    python -B ../../scripts/run.py --out ../resultados --candidate RUTA_AL_RBXL

Sin candidato se prueba solo la reconstrucción. Usa una carpeta nueva por ejecución. Conserva report.json, junit.xml y PrismaLab.rbxl junto a la revisión y versiones del agente. Un fallo local devuelve 1. El modo normal devuelve 0 al pasar. Añadir --release devuelve 2 si solo falta evidencia externa. La promoción requiere revisión externa separada. Nunca conviertas casos omitidos en aprobados. Para aislar un fallo ejecuta lune run property_test.luau y guarda semilla y paso. El candidato se contrasta por estructura y código, sin exigir igualdad binaria.

## Sesión privada
Abre una copia de PrismaLab.rbxl. Confirma con MCP qué Studio y lugar están activos, empieza Play y captura antes y después de cada acción. Detén Play antes de cambiar de modo. Si falta una herramienta usa los controles de Studio y registra qué quedó manual. Usa Server & Clients con dos jugadores para observar replicación. Conservar administradores y persistencia real desactivados en este ejemplo.

Recoge luz en el faro, guárdala desde la mochila y repite hasta reunir tres. Crea y equipa el objeto. Comprueba Lumen junto al personaje y después quita el equipo. Repite con una segunda cámara, reinicio del personaje y latencia. Registra versión, dispositivo, jugador, acción, esperado, observado y evidencia para cada fila de [aceptación](aceptacion.csv). El modelo en piezas es una visualización local. La autoridad sigue en el servidor.
