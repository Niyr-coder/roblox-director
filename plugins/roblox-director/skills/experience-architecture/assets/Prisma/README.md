# Puerto Prisma · laboratorio de precisión

Abre Prisma.rbxl en una sesión separada de Studio. Pulsa Play y captura la luz amarilla cuando cruza la zona central. Cuenta una por ciclo completo. El récord es global entre modos y la puntuación de ronda se reinicia al jugar otra edición. Es una prueba técnica del indicador, no incluye el mundo artístico del concepto de fotografía. La [matriz](../Conexiones.csv) enumera conexiones pendientes.

## Ensayo en Studio

1. Prueba solo y con dos clientes. En la vista de servidor selecciona ServerScriptService → Prisma. Cambia Open a false. Ambos controles deben pasar a pausa. Pon Season en 2 y vuelve a abrir. Marea tiene menos margen y otro período. Season 1 restaura Faro. Estos atributos afectan solo al servidor en ejecución.
2. Activa simulación de red. Registra FPS, demora, primer clic, recepción y resultado. El control debe recuperarse al consultar tras dos segundos. Si el servidor deja de responder del todo, el cliente sigue intentando leer y no hay modo sin conexión. Prueba un cambio de foco y mando, toque, pantalla estrecha y reaparición. La captura usa hora de recepción, por lo que falta validar equidad con latencia alta.
3. Persist es false por defecto. Se lee al arrancar el servidor. Para probar persistencia usa exclusivamente un universo privado de ensayo con acceso a API habilitado y Persist en true antes de iniciar. Verifica lectura, guardado periódico, salida y vuelta. El ejemplo guarda el mejor valor mediante máximo con esquema v1. Un fallo prolongado puede perder progreso. No usar esta lógica para saldo, transacciones ni recibos.
4. Antes de integrar conecta la telemetría, revisa perfiles de entrada y accesibilidad, valida carga en hardware y completa la matriz. No hay panel de administrador remoto ni publicación automática.

## Reconstrucción desde esta carpeta

    rojo build . -o Prisma.rbxl
    lune run test.luau
    lune run integration.luau

Usa Rojo y Lune. Los dobles de prueba simulan servicios y tiempo. No simulan render, red real ni DataStore. Los únicos scripts del lugar son Rules, Main y HUD. Los archivos de prueba quedan fuera del árbol de Rojo. Para una modalidad con reglas diferentes a cambiar el período y ancho, crea un módulo con iniciar, resolver y cerrar, y conserva el protocolo de sesión si sigue siendo compatible.
