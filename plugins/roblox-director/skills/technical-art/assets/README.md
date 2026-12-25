# Laboratorio de arte técnico
Desde esta carpeta con Python 3.10 o posterior, sin dependencias para la auditoría

    python -B ../scripts/audit.py budget.json
    python -B ../scripts/test_audit.py

Para otro juego copia budget.json en su propia carpeta. Define una entrada por variante, archivo relativo dentro de la carpeta y límites de triángulos por escena activa del archivo, instancias de malla, primitivas, materiales declarados, píxeles PNG declarados y bytes de archivo. En scenes registra copias por variante, incluso cero, y techo combinado de triángulos. Los límites de Lumen son hipótesis para una mascota repetida. Deben acordarse por familia y dispositivo. Incluye casos de cambio de nivel y solapamiento si hay fundidos.

La salida JSON incluye hashes, cargas geométricas y desviaciones. Código 0 indica que pasa el presupuesto local, 1 señala excesos y 2 un error de entrada o perfil fuera de alcance. La validación completa de glTF, los derechos y la aprobación en Roblox requieren pasos separados. La cuenta de píxeles lee cabeceras y no decodifica la imagen.

Perfil de laboratorio para GLB 2.0 estático de hasta 64 MiB con un BIN interno, triángulos, atributos contiguos, materiales explícitos y texturas PNG internas. Sin formatos comprimidos de geometría, extensiones, animaciones, rigs ni morphs. Cuenta cada nodo de la escena elegida aunque reutilice malla. No predice culling, memoria GPU, llamadas de render ni tiempo de cuadro.

Para regenerar los ejemplos trabaja en una copia de esta carpeta con Blender 5.2.2. build.py usa el maestro lumen.json y la rutina de model.py, sustituye los derivados locales y reimporta ambos GLB.

    blender --background --factory-startup --python-exit-code 1 --python build.py

No ejecutes model.py directamente en esta copia. La paleta es de 128 × 128. Los GLB son rígidos. Los PNG de muestra son renders de Blender. PrismaLab sigue usando piezas locales. Para sustituirlas se necesita importación autorizada, revisar IDs y permisos y adaptar el constructor de Companion.client.luau en una copia. Conserva el indicador de equipamiento como alternativa si la malla no llega.

Para comparar tiempos de cuadro usa el protocolo de performance-engineering. Conserva por captura la revisión, dispositivo, escena, población, cámara, calidad, repeticiones, p95 y p99 en ms, memoria, evidencia visual, defectos, decisión y versión de reversión.
