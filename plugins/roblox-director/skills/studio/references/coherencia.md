# Coherencia · Conservar intención entre sistemas

## Establecer referencias comprobables
La coherencia mantiene las propiedades que hacen reconocible y comprensible el juego. Una evolución puede cambiar su silueta de manera deliberada. Define para cada familia qué permanece, qué se permite variar, dónde está la fuente de referencia y qué evidencia probaría una ruptura. Evita convertir una preferencia provisional en regla global.

| Dominio | Invariante de ejemplo | Prueba de integración |
|---|---|---|
| Identidad de la mascota | Orejas expresivas, ojos ámbar y gesto al detectar salida | Comparar reposo, giro extremo, nuevo accesorio e icono pequeño |
| Mundo y cámara | Lectura clara del siguiente apoyo desde la altura prevista | Recorrer la misma ruta en pantalla estrecha y con calidad baja |
| UI y controles | La acción primaria usa el mismo significado en cada tema | Alternar tema, idioma y entrada con una ventana abierta |
| Motion, VFX y SFX | El impacto coincide con el contacto y se oye una sola vez | Reproducir acierto, fallo, cancelación y dos clientes |
| Gameplay y economía | La oferta entrega el beneficio anunciado una vez | Comparar ficha, catálogo, recibo y saldo tras reconectar |
| Código y datos | Un solo dueño del estado y compatibilidad con perfil anterior | Probar lectura antigua, migración repetida y desconexión |
| Marketing y medición | La promesa existe en la versión jugable y los eventos mantienen significado | Reproducir el plano y verificar el embudo por versión |

## Del concepto al dato
Nombra por función. Por ejemplo, ui.action.primary representa el acento de interacción, no todos los objetos azules. Vincula el valor a la hoja de estilos o tabla real del proyecto. En Roblox los tokens y temas de estilo permiten compartir valores entre componentes. Comprueba cada árbol que los use, incluidos contraste, estados de foco y error. No inventes un segundo catálogo de valores si el juego ya tiene uno. Un registro puede apuntar a la versión del contrato y a sus pruebas.

Para un sprite, registra resolución lógica, pivote y márgenes junto al atlas. Para un rig, registra pose de referencia, uniones, rango y marcadores. Para una compra, conserva el identificador de producto, alcance y servicio responsable, sin datos personales. Para paquetes de Studio verifica la versión por lugar y si alguna copia está modificada antes de propagar cambios.

## Analizar impacto
1. Localiza la regla y su autoridad, por ejemplo pet.signal en arte. Busca consumidores en componentes, configuraciones, lugares, animaciones, tienda, materiales promocionales y pruebas. No des por hecho que los vínculos del registro están completos.
2. Distingue contradicción de excepción. «Variante nocturna» requiere un alcance explícito. «Toda la familia usa ahora otro gesto» es una sustitución. Si dos decisiones aprobadas discrepan y la petición actual no lo resuelve, plantea la incompatibilidad concreta y avanza con lo independiente.
3. Crea un cambio coordinado. Primero prueba una instancia y una excepción. Después actualiza los consumidores autorizados, con comparación antes y después. No publiques todos los paquetes por analogía.
4. Enlaza cada tarea a las claves de regla realmente usadas. Al sustituir un valor, el registro devuelve las tareas afectadas a revisión y deja esperando las dependientes. Las coincidencias entre claves distintas, activos o texto libre necesitan revisión del agente.
5. Si falla la integración, preserva la versión recuperable. Distingue restaurar un lugar de reconciliar cambios en datos persistentes. No propagues una reversión de perfiles por restaurar un mapa.

**Ejemplo de conflicto.** Un sombrero tapa las orejas de la mascota guía. La regla de navegación exige conservar el gesto. Antes de cambiar la señal del juego prueba aberturas en la copa y un perfil bajo. Conserva la opción que deje leer el gesto en máxima rotación y no tape el salto. Si el creador quiere que se comuniquen señales mediante la cola, actualiza primero la decisión global, revisa animación, tutorial y cosméticos, y vuelve a probar.

**Base documental.** [Design Tokens Format](https://www.designtokens.org/tr/2025.10/format/), [estilos de Roblox](https://create.roblox.com/docs/ui/styling) y [paquetes](https://create.roblox.com/docs/projects/assets/packages). La nomenclatura y el análisis de impacto son convenciones locales.
