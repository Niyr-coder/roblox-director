# Puerto Nácar · mapa de prueba
Abre una copia de PuertoNacar.rbxl en Studio y pulsa Play. Activa con los controles del ProximityPrompt las lámparas del jardín, arco y taller en cualquier orden. Termina en la del muelle. El HUD muestra avance personal. No hay premios, guardado permanente ni cambios de luz compartida. El océano decorativo no tiene colisión. Al caer se utiliza la recuperación normal del motor. El progreso dura una conexión. La torre no tiene interior.

Desde una copia de esta carpeta con Python 3.10+, Rojo 7.4.4, StyLua y Lune 0.11.2 en PATH se puede regenerar el proyecto. map.py reemplaza default.project.json en esa copia.

    python -B map.py
    python -B test_map.py
    stylua --check .
    rojo build . -o PuertoNacar.rbxl
    lune run test.luau PuertoNacar.rbxl

render.py reconstruye las piezas en Blender 5.2 y produce tres vistas de estudio. Usa una carpeta de salida nueva. Bloques.png es un estudio anterior al añadido de las dos señales. Ninguna vista se presenta como captura del motor.

    blender --background --factory-startup --python-exit-code 1 --python render.py -- NUEVA_CARPETA

La cuadrícula usa vecinos ortogonales, dos studs de margen y obstáculo sólido hasta seis de altura. No simula salto, cámara ni físicas. En Studio prueba con dos clientes, distintos tamaños de avatar y controles táctiles. Registra si encuentran el arco sin leer la pista, caídas, tiempo hasta elegir y fallos de interacción antes de cambiar otra variable. Las piezas decorativas atraviesan al avatar en este prototipo. Comprueba el efecto de añadir colisionadores en árboles y cajas antes de producción.
