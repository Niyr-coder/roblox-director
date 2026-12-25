# Eco · Contrato de una señal de puerto
Fuentes para un lugar de ejemplo con suelo y spawn cercanos al origen. No se ha construido, abierto ni probado el lugar. El puerto y el agua son contexto narrativo. El único objeto físico que crea el ejemplo es una baliza. Reserva el nombre EcoBeacon.

## Integración futura
default.project.json describe la jerarquía para Rojo. En Studio la correspondencia manual es una carpeta ReplicatedStorage/Eco con los ModuleScripts Policy y Catalog, un Script EcoServer en ServerScriptService y un LocalScript EcoClient en StarterPlayerScripts. Los spec quedan fuera del proyecto. No lances nada al consultar esta guía.

En la carpeta Eco define antes de iniciar dos atributos string MusicAsset y BellAsset con valores rbxassetid:// seguidos de IDs de audio con permiso para esa experiencia. No se distribuyen grabaciones, licencias ni IDs de terceros. Usa una cama musical perfectamente cíclica y una señal corta, de preferencia menor que dos segundos. Si faltan se conserva la ruta textual. El reemplazo en caliente de archivos no está implementado.

En el LocalScript usa atributos numéricos Music y Effects entre 0 y 1. Valores iniciales sugeridos 0,25 y 0,6. Para fijar idioma usa atributo string Locale, por ejemplo es-MX o en-US. En su ausencia se usa RobloxLocaleId. El catálogo local cubre español e inglés y vuelve a inglés para otros idiomas. Es una muestra de integración sin selector gráfico ni guardado de ajustes. La interfaz es estática para todos los usuarios.

## Contrato de tiempo
El servidor valida proximidad, personaje, línea de visión y ventana de activación. Publica Signal como tiempo de inicio. Ese valor también identifica el aviso. Durante doce segundos los clientes muestran la acción aunque falte la baliza local. La campana espacial se admite una sola vez durante los primeros 1,5 segundos si está disponible. La música baja al 35 % de la ganancia elegida durante la alerta y recupera la preferencia vigente. Esta atenuación es escalonada. Para producción aplicar la envolvente de A06.

La música usa la edad de Epoch módulo TimeLength al iniciar y no corrige deriva posterior. Se supone velocidad uno y bucle del archivo completo. Policy.boundary e intense son utilidades opcionales para compases y tensión, fuera del flujo de la demo. El cliente actualiza a intervalos aproximados de 100 ms. No usar este intervalo para sincronización rítmica precisa. Para ampliar, separar eventos de preferencias, disponibilidad y sustitución de cámara del reloj de presentación.

## Riesgos y decisiones
El ejemplo supone una sola fuente y alerta de alcance global. En mundos grandes limita la entrega por zona y relevancia. No conviertas cada fuente en un bucle Heartbeat. El aviso visual global sería inapropiado para una posición enemiga secreta. Port.server fija sus coordenadas y no crea mapa, navegación ni evacuación. La disponibilidad física de suelo y la mezcla en dispositivo quedan pendientes. Ante una incidencia conserva versión, idioma, canal, estado y resultado esperado, sin registrar contenido del jugador.
