# Equipar una criatura después de comprarla

El contrato de compra produce un derecho duradero. El de equipamiento consume una copia disponible. La presentación reconstruye ambas vistas. Si la compra sigue incierta, la acción de equipar espera el derecho confirmado.

## Ejemplo de transición

Perfil de ejemplo con revisión 8, copia bruma-17 disponible y registro de operaciones vacío. Equipar con ID op-A, base 8 y esa copia produce un candidato con revisión 9. El adaptador persiste ese candidato. Si la escritura queda incierta, consulta la fuente duradera. Repetir op-A sobre el estado confirmado con sus parámetros originales devuelve already_applied y revisión 9. Usar op-A con otra copia devuelve id_conflict. Una operación nueva con base 8 sobre revisión 9 devuelve stale.

## Frontera de integración

El adaptador de servidor identifica perfil y actor, valida tipo, longitud y límites de los datos, normaliza la orden y comprueba que el escritor conserva su sesión. La clave debe corresponder al perfil del actor. La tabla owned representa disponibilidad en este modelo mínimo. Para comercio y vivienda incluir reserva, ubicación y generación de propiedad en la misma decisión consistente. Si se reparten claves, diseñar conciliación antes de permitir transferencias.

Equipo.propose recibe datos normalizados y confiables. Se puede reevaluar sobre la versión actual de un agregado. El adaptador solo anuncia éxito tras conocer la confirmación duradera. Conservar el resultado de la última transformación efectiva y distinguir la revisión histórica de la operación de la revisión actual del perfil. El consumidor reabre la vista desde el estado vigente. Fijar antes de producción política de conservación para operations, límite de revisión numérica, catálogo y migración. El ejemplo mantiene las operaciones en memoria dentro del agregado y carece de adaptador DataStore instalado.

## Cambio de versión

Si v2 admite dos compañeros, un lector v1 solo entiende una ranura. Primero definir cuál representa la ranura principal y qué escrituras del cliente antiguo se pueden aceptar. Versionar la nueva orden para que actualizar la primera ranura preserve la segunda. Si se retira v2, un escritor v1 incompatible debe dejar el perfil intacto y derivar a recuperación. Registrar los lugares que aún alojan lectores antiguos.

## Ocho capacidades aplicadas

Recuperar la regla de montaje vigente. Investigar el recibo y la semántica de persistencia. Comparar autoequipar y ofrecer una elección. Elegir según el control del jugador. Cuestionar qué ocurre al cerrar la tienda antes del acuse. Coordinar propiedad, equipo y cámara. Recuperar el antecedente de respuestas tardías. Entregar al siguiente especialista el contrato y los casos pendientes.
