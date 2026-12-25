# Bruma · mensajero de Puerto Nácar
Ejemplo original para estudiar una mascota de experiencia. Los modelos son independientes del lugar Puerto Nácar y del Marketplace. El bolso forma parte de la malla cercana. La pose de reposo mueve cabeza y cola. El ejemplo no incluye ciclo de marcha, rig facial, huesos independientes de piernas ni montaje automático en un jugador.

## Archivos
En model están Bruma.blend, Cerca y Lejos en GLB y FBX, una paleta de 128 × 128, renders de estudio y dos informes. La escena maestra guarda Cerca con la acción Bruma_Idle. Los dos niveles se generan desde el mismo script. Mantén cualquier edición manual en una copia antes de reconstruir. En el maestro hay varias superficies cerradas superpuestas en una misma malla. Los colores comparten zonas UV. Para pintar detalles únicos crea un desplegado independiente.

## Reconstrucción
Desde esta carpeta, en una copia y con Blender 5.2.2 y Python 3.10+ disponibles en PATH. build.py limpia su escena, por eso se usa un proceso nuevo. Elige un directorio vacío.

    blender --background --factory-startup --python-exit-code 1 --python build.py -- revision
    blender --background --factory-startup --python-exit-code 1 --python inspect_rig.py -- revision
    python -B audit.py

audit.py revisa los GLB entregados en model. Para validar otra revisión usa una copia de esta carpeta con esa revisión como model. Los recuentos exactos son pruebas de regresión del ejemplo. Si cambia el diseño revisa la diferencia antes de sustituir esos valores. El inspector reimporta cuatro archivos con la visualización auxiliar de huesos de glTF desactivada. Compara jerarquía, pesos, UV, movimiento en extremos y cierre del bucle. Las dimensiones son unidades de la escena reimportada en Blender.

## Aceptación pendiente en Roblox
1. En una experiencia privada de prueba abre el Importador 3D. Revisa Cerca.fbx primero. Conserva el esqueleto personalizado. No conviertas esta criatura en avatar humano. Registra unidades, frente y altura junto al avatar del proyecto.
2. Comprueba una malla por variante, color y textura. Si falta el mapa revisa la referencia a Palette.png y la configuración de importación. Inspecciona normales y sombras desde atrás.
3. Selecciona el Model importado y ejecuta [CheckStudio.luau](CheckStudio.luau) desde la barra de comandos en modo edición. Es una lectura estructural. Una jerarquía distinta requiere inspeccionar las opciones del importador. Repite con el otro nivel.
4. Revisa el clip en el editor de animación, el origen, el extremo de la cola y el contacto del cuello. Si la animación requiere importación separada usa el FBX con el rig correspondiente. Confirma propiedad y permisos antes de reproducir en otra experiencia. No se incluyen IDs publicados.
5. Ensaya el cambio de detalle conservando posición, orientación y fase de animación. Si el bolso tiene valor jugable o comercial, decide cómo mantener su lectura a distancia. Comprueba móvil y dos jugadores. No deduzcas tiempos de GPU a partir de triángulos.
