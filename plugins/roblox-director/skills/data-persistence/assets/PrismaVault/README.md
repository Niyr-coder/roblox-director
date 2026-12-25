# PrismaVault · capturar, guardar, fabricar y equipar

Abre PrismaVault.rbxl en una sesión independiente de Studio. Captura al cruzar el centro, una luz por ciclo. Abre Mochila, pulsa Guardar luces si aún están pendientes y crea Lumen por tres luces. Usa la tarjeta para cambiar de ejemplar y prueba Equipar, Retirar y Proteger. La apariencia de laboratorio es un contorno luminoso del personaje. Las luces y mascotas son gratuitas. El reciclaje solo existe en pruebas de dominio.

## Dos entornos

- Persist=false por defecto. Guarda en memoria del servidor. Al salir y volver al mismo servidor puede mantenerse la cuenta. Apagarlo o cambiar de servidor pierde esos datos. El modo local conserva las claves visitadas mientras vive el proceso y no está pensado para uso público.
- Persist=true activa DataStoreService en el arranque. Para validarlo usa exclusivamente una experiencia privada separada con datos de ensayo y acceso a API autorizado. Configura el atributo Persist de ServerScriptService → Vault antes de Play. Usa el almacén PrismaVault_test_1 y claves user_ seguidas de UserId. No conectes un entorno de producción al laboratorio.

## Contrato

Server.server → Inbox → Vault.server → Profile → Inventory → VaultWire → Bag.client. La rama pública PrismaWire conserva las rondas del faro. El perfil es independiente de la ronda. La revisión de perfil cambia por mutación de bolsa. La secuencia de vista también cambia ante avisos sin gasto. Las operaciones del cliente requieren revisión y el ID de selección. La cantidad de depósito se obtiene en servidor. Proteger bloquea reciclaje y permite equipar. El identificador p1 es local a cada perfil.

El adaptador usa un dueño de sesión y una única operación en vuelo por jugador. El perfil se confirma en una sola clave. Hay margen de 120 s con renovación al quedar 70 s o menos. El depósito automático sucede en intervalos variables mientras haya capacidad. Los errores persistentes bloquean cambios y requieren reentrada. Los materiales no depositados se pueden perder tras caída, salida sin espacio, bloqueo o interrupción del cierre. El modo de práctica permite seguir capturando durante indisponibilidad del perfil. No lo uses para pagos.

## Código y reproducción desde esta carpeta

- [Inventory](Inventory.luau) valida la pila, los doce huecos y las referencias de equipamiento.
- [Profile](Profile.luau) transforma, migra, detecta conflictos y permite repetir la última operación.
- [Inbox](Inbox.luau) recibe solo capturas nuevas de [Server](Server.server.luau).
- [Vault](Vault.server.luau) gestiona actualizaciones y sesiones. [Mochila](Bag.client.luau) representa la vista privada.
- [Pruebas de dominio](test.luau), [integración](integration.luau) y [verificación del archivo](verify.luau).

    stylua --check .
    luau-lsp analyze --platform standard Inventory.luau Profile.luau Inbox.luau Protocol.luau Round.luau Scope.luau
    lune run test.luau
    lune run integration.luau
    rojo build . -o PrismaVault.rbxl
    lune run verify.luau PrismaVault.rbxl

## Pruebas pendientes en Studio

1. Dos clientes distintos. Capturar y fabricar con uno. El otro ve el marcador de equipo, nunca la mochila ajena. Morir y comprobar una sola apariencia tras reaparecer.
2. Entrar en dos servidores privados con un ensayo controlado de la misma clave. El segundo espera la liberación o recibe bloqueo. No hay toma forzada. Confirmar relevo tras caducidad y rechazo del escritor anterior.
3. Medir esperas, solicitudes, presupuesto y tamaño serializado en carga normal y cierre masivo. Comprobar el trabajo periódico, reentrada, controles táctiles, mando y accesibilidad. El doble local no ejecuta el programador periódico ni representa hardware.
4. Probar lectura fallida, error tras commit, perfil v1, esquema desconocido, capacidad máxima y restauración selectiva. Conservar evidencia y realizar conciliación antes de habilitar pagos o transferencias.

Las pruebas de Lune sustituyen DataStore, red, scheduler y componentes visuales. No verifican disponibilidad, latencia, permisos, fidelidad de render ni cuotas. Faltan recibos durables, buzón de desbordamiento, intercambio, auditoría histórica, límites globales de escritura y restauración operativa.
