# Contrato de combate reutilizable

Completar antes de escribir código para un proyecto concreto. No activar Studio, ejecución automática ni pruebas. Vincular el contrato con las guías de IA, inventario, redes, animación y controles del proyecto.

| Decisión | Qué debe quedar escrito |
|---|---|
| Escenario | PvE, PvP, cooperativo, entrenamiento, objetivo, autoridad y consecuencia de desconexión. |
| Actor | Identificador, vida o generación, equipo, facción, estados de capacidad y permisos de uso. |
| Entrada | Verbo, fase, dispositivo, secuencia, origen permitido, límites, coste y respuesta ante rechazo. |
| Habilidad | Versión, recurso, inicio, advertencia, compromiso, ventana activa, recuperación, recarga, cancelación y reembolso. |
| Geometría | Unidades, eje, forma, origen, región vulnerable, cobertura, grupos de colisión y límite angular. |
| Resolución | Orden de defensa y daño, fuentes acumulables, prioridad de efectos y regla de simultaneidad. |
| Física | Propietario de red, masa, límites de desplazamiento, impulso o restricción y responsable de retirar fuerzas. |
| Presentación | Marcadores, confirmación, recuperación ante duplicados, sonido, lectura sin color y alternativa estática. |
| Operación | Coste por agente, número de consultas, políticas de saturación, canal de métricas, versión y reversión. |

## Ejemplo limitado de Vigía
Cliente → Action(personaje, secuencia, verbo) → Arena comprueba la instancia y los datos observados por el servidor → Combat autoriza o descarta → alcance, orientación y cobertura → salud del Vigía → texto de resultado al jugador.

Brain → Windup con usuario y vida fijados → Strike → distancia y visión actuales → protección de aparición → guardia → Bruma → daño al Humanoid e impulso. No se cambia de víctima después del aviso.

La muestra es PvE, con un jefe y una mascota por jugador. No hay inventario real, moneda, persistencia, compensación histórica, proyectiles replicados ni garantía para PvP. El barrido matemático es una función independiente. El servidor usa la orientación actual de un personaje con movimiento de Roblox. En un entorno competitivo falta un modelo de movimiento y reconciliación acorde al juego.

## Escenarios propuestos para cuando el usuario pida ejecutarlos
- Enviar una guardia válida y un corte durante su bloqueo. Esperar una guardia y ningún ataque.
- Salir del alcance durante la preparación. Esperar evasión sin gasto de cobertura.
- Bruma tras un muro. Esperar que la distancia por sí sola no proteja al jugador.
- Dos usuarios en una baliza. Esperar una sola curación por reloj de recarga.
- Desconectar al objetivo durante Windup. Esperar que el golpe caduque sin transferirse al otro usuario.
- Baja de vida durante Windup. Esperar que el siguiente compromiso adopte la fase nueva.
- Introducir una puerta nueva en una ruta. Esperar que el plan anterior deje de mover al agente hacia un obstáculo.
- Variar población, entrada y latencia. Definir presupuesto y métricas antes de medir. No extrapolar capacidad desde una función pura.
