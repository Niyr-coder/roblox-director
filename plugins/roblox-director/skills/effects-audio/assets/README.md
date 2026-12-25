# Sonidos originales de Pulso
Air prepara la acción, Hit es el contacto fuerte, Step el apoyo corto, No el rechazo y Chime0, Chime1 y Chime2 las notas del premio. JumpMix y TrotMix son las mezclas de vídeo. Se pueden escuchar en el HTML sin conexión. La reproducción del vídeo se controla aparte del simulador.

Los archivos WAV se generan con Python sin bibliotecas externas, en PCM mono de 16 bits a 48.000 Hz. Para reconstruir usa una copia de este directorio y ejecuta python -B sound.py. Se sustituyen los WAV y el informe sound.json. Para verificar duración, posiciones de eventos y contenido PCM ejecuta python -B check.py.

La secuencia de salto comienza en el índice 0. Aire en el cuadro 8, contacto en el 34 y notas en 42, 46 y 50. Cada cuadro equivale a 2.000 muestras. La detección verifica los datos del máster antes de la codificación. Los picos dBFS son de muestra. No son una medición de sonoridad percibida, de picos entre muestras ni de seguridad auditiva.

Para la prueba en Roblox sigue el [laboratorio](../../advanced-animation/assets/Pulso/README.md). Conserva las rutas de audio con IDs de recursos que tenga permiso de usar la experiencia. Una importación no está incluida.
