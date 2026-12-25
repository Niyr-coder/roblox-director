# PrismaPulse · laboratorio aislado
Conserva el juego anterior por separado. Abre PrismaPulse.rbxl en una copia de Studio. Persist, AnalyticsEnabled y permisos administrativos están desactivados. El flujo suma tres luces, las deposita en la mochila, fabrica y equipa a Lumen. Puede haber depósitos automáticos. No uses el laboratorio sobre datos reales.

## Reproducir CI desde esta carpeta
Herramientas de referencia en Windows con Python 3.10+, Pillow 12.2.0, Rojo 7.4.4, Lune 0.11.2, StyLua 2.6.0 y luau-lsp 1.70.1 en PATH. Conserva el árbol completo de skills. Usa rutas de salida nuevas fuera del paquete.

    python -B ../../scripts/ci.py --out RUTA_NUEVA --revision laboratorio-19 --rollback laboratorio-18

Con --candidate RUTA_RBXL usa un candidato existente. La salida incluye qa/report.json, qa/junit.xml y review.json. El código 0 de ci.py corresponde a revisión local completada. El expediente sigue bloqueado. Para comprobar la barrera de publicación usa

    python -B ../../scripts/release.py RUTA_RBXL RUTA_REPORTE_QA --revision laboratorio-19 --rollback laboratorio-18 --require-release

El resultado 1 señala expediente inválido y 2 bloqueo por revisión externa. El SHA-256 permite cotejar archivos. La procedencia del informe y la existencia de la reversión se verifican por separado. El ejemplo no firma ni publica. assess en release.py recibe ventanas independientes ordenadas con secuencia, porcentaje expuesto, sesiones, sesiones con error, pérdidas confirmadas y recorridos completos. Simula una política, sin cambiar exposición real.

## Integración continua opcional
[Plantilla](../ci.example.yml) para un repositorio cuya raíz sea Director-19. Antes de activarla en .github/workflows, revisa el commit de checkout, restringe el grupo de runners a repositorios de confianza y prepara una máquina efímera de Windows con esas herramientas. Solo ejecuta sobre main protegida mediante disparo manual. No configures credenciales de publicación. La plantilla imprime el expediente. Para promover el binario conserva el conjunto exacto de archivos en almacenamiento controlado antes de destruir el runner. En la edición portátil adapta plugins/roblox-director/skills a .agents/skills. No se ha ejecutado en GitHub.

## Aceptación externa
Sigue la [matriz](aceptacion.csv). Sin permisos de publicación mantén AnalyticsEnabled desactivado. En una experiencia privada publicada y autorizada, prepara una variante independiente con este atributo en Vault, comprueba el destino, documenta la revisión y valida eventos en Creator Dashboard. La inspección de este laboratorio exige que el candidato de ejemplo esté desconectado. No cambies ese control para aprobar una variante real. Usa una política propia del entorno.

El flujo de servidor usa una sesión de embudo distinta del bloqueo de datos. Son cuatro hitos en orden en la misma conexión. Un jugador que equipa una mascota anterior sin depositar ni fabricar no llega al último paso. La apertura ocurre tras la carga del perfil. Para medir errores anteriores usa otra señal. La ruta indica equipar después de fabricar, no necesariamente equipar el mismo ejemplar. Los callbacks de UpdateAsync no emiten eventos. Tras un error de envío la muestra queda incompleta y se advierte una vez en esa sesión. La entrega es de mejor esfuerzo. No mide usuarios únicos, ingresos ni D1 por sí sola.
