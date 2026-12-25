# Pulso · laboratorio de movimiento y confirmación

El archivo Pulso.rbxl contiene una esfera de prueba y una interfaz. Los dos vídeos de Bruma son estudios separados en Blender. El simulador de corte y cápsula es HTML local. Ninguno publica modelos, animaciones ni sonidos. No son sistemas de compras ni de combate.

## Ejecutar en Studio
Abre una copia del lugar y usa Play. Prueba Normal, Lenta, Rechazo y Tardía. Las esperas de servidor son 0,24, 1,1, 0,24 y 2,6 s. La vista vence a los 2 s. Cancela en espera y vuelve a pulsar tras 0,25 s. Una solicitud descartada por el limitador de 0,18 s puede vencer sin respuesta. La prueba confirma únicamente una señal visual local.

El botón de reducción se suma al ajuste del sistema. Sin movimiento se mantiene la señal textual. La esfera y sus partículas se dibujan respecto de la cámara. No son proyectiles físicos. El ejemplo usa 18 piezas de efecto reutilizables y una esfera por cliente. Para probar sonido en una copia privada autorizada importa Hit.wav y No.wav y asigna sus IDs numéricos como cadenas a HitAudio y NoAudio en StarterPlayerScripts/PulseView. El lugar distribuido tiene IDs vacíos y permanece en silencio.

Comprueba dos clientes, mando, móvil, desactivar efectos a mitad del pulso, respuesta fuera de orden, pérdida del personaje y reconexión. El contador de un cliente no debe moverse por la prueba de otro. Conserva vídeo y perfil de CPU y GPU de cada dispositivo antes de aprobar.

## Pruebas locales
Desde esta carpeta, en una copia con Rojo, StyLua, luau-lsp y Lune disponibles en PATH

    stylua --check .
    luau-lsp analyze --platform standard Motion.luau Policy.luau
    lune run test.luau
    rojo build . -o Pulso.rbxl
    lune run verify.luau Pulso.rbxl

Los tests de Luau comprueban secuencias y movimiento matemático. verify.luau inspecciona el binario y coteja cuatro scripts con sus fuentes. No ejecuta el render ni los servicios de Studio.

## Recrear los vídeos originales
Requiere el árbol completo de habilidades o el paquete Pulso-22, Blender 5.2.2, FFmpeg y FFprobe, Python 3.10+. Trabaja sobre una copia. render.py abre un archivo con Blender en proceso aislado. Elige una carpeta nueva de fotogramas. La reanudación omite archivos existentes. encode.py reemplaza vídeos y carteles dentro de esta carpeta.

    blender --background --factory-startup --python-exit-code 1 --python render.py -- frames jump
    blender --background --factory-startup --python-exit-code 1 --python render.py -- frames trot
    python -B ../../../effects-audio/assets/sound.py
    python -B encode.py frames

El render depende de la topología de Bruma 0.21. Para el trote, el algoritmo deforma las cuatro superficies de patas por índice y fase diagonal. Es un estudio de apoyo en plano y no un clip esquelético de marcha para importar. Si cambia la malla, identifica de nuevo las superficies. El salto usa una curva parabólica, escala compensada, respuesta amortiguada y animación de cabeza y cola en tres dimensiones. Las chispas y ondas se generan dentro de Blender. Ambos vídeos duran cuatro segundos a 24 fps.

## Criterio de cierre
Los archivos de esta carpeta no requieren el MCP para las pruebas locales. Si está disponible, comprueba el lugar activo antes de usar Studio, detén Play antes de editar y registra en el diario las pruebas sin ejecutar. La generación de archivos no autoriza a publicar.
