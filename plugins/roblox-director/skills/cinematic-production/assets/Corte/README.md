# Corte · receta del montaje
wide.mp4 y vertical.mp4 son estudios originales. Los fragmentos pixel se dibujan desde el generador de Marea. Las tomas 3D proceden de los renders originales de Pulso, reflejados horizontalmente para mantener la dirección. No son capturas de partida. Las pistas de pasos e impacto proceden de Pulso. La melodía se sintetiza en film.py. El atlas se genera por separado y se mantiene libre de tipografía.

Con Python 3, Pillow, FFmpeg y ffprobe disponibles en PATH ejecuta `python -B check.py`. Para regenerar copia el árbol de skills del ZIP y ejecuta `python -B film.py` aquí. Requiere la fuente Bahnschrift de Windows o definir MAREA_FONT con una fuente local compatible y autorizada. Revisa el espaciado de BRUMA después de cambiarla. No se redistribuyen fuentes. film.py reemplaza las dos películas, el PCM y shots.json en la copia. Si cambias los cortes revisa también es.vtt y los marcadores del manual.

| Cuadros a 24 fps | Evidencia | Sonido |
|---|---|---|
| 0–71 | Trote pixel, faro y llamada | Inicio de melodía |
| 72–119 | Perfil 3D | Pasos |
| 120–215 | Salto, impacto en 154 | Aire, golpe, notas |
| 216–287 | Reposo y marca | Resolución musical |

No hay diálogo. Los subtítulos españoles describen los hitos. Mantén las dos relaciones de aspecto separadas. En móvil revisa que la interfaz del destino no cubra el texto. No se ha publicado ni validado con audiencia. Para una campaña real reemplaza el material conceptual por capturas fieles según el destino.
