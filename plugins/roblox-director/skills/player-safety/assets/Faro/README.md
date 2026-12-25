# Faro · Material de integración, sin ejecutar

Faro es un concepto original de rescate marítimo. Aquí se entregan módulos para una experiencia existente y un ejercicio de adquisición con cifras inventadas. No se incluye una simulación de barcos, panel administrativo, servicio de apelaciones público, creatividades renderizadas ni campaña activa.

## Servidor Roblox
Ubica Review, Rescue y ServerAdapter como ModuleScripts hermanos en ServerScriptService/Faro. Mantén los spec fuera del juego. La factoría ServerAdapter recibe una función que resuelve permisos actuales desde servidor y un booleano para habilitar explícitamente la analítica. Usar una instancia por servidor. Ejemplo de integración futura sin emisión de eventos.

    local factory = require(game.ServerScriptService.Faro.ServerAdapter)
    local app = factory(function(_player) return "none" end, false)

La función de ejemplo deniega todo acceso administrativo. Antes de habilitar funciones reales se necesita una fuente autorizada de roles. No confíes en nombres, rangos ni IDs de actor declarados por cliente. Enruta llamadas solo a través de controlador de servidor con límites de frecuencia antes de consultas costosas. No expongas el módulo completo como remoto.

- app.intake(player, targetUserId, category) admite un objetivo presente y una categoría cerrada de harassment, fraud, danger o conduct. El actor procede de la conexión. Devuelve received, duplicate, limited, invalid o full. No recibe texto. No envía denuncias a Roblox. Ofrece siempre las rutas oficiales de bloqueo y reporte.
- app.review(player, 0, 0, "list") devuelve resúmenes pendientes sin identidades al rol review. Para review se admiten dismiss y refer con ID y revisión. Para appeal se admiten uphold y reopen sobre un caso revisado y por otra persona. La segunda revisión necesita ID y revisión del flujo de trabajo interno. La muestra no incluye una bandeja de apelaciones ni ejecuta sanciones. Tras reviewed se incrementa revisión en uno. Un expediente real necesita evidencia legítima y revisiones auditables antes de cualquier medida.
- app.prune() retira entradas vencidas. También se purga en operaciones de la cola. En producción programar mantenimiento desde el propietario. El prototipo caduca a los 1800 segundos y pierde el estado al cerrar servidor. Ocupa hasta 128 registros contando los revisados y reserva los últimos 16 para danger. Son condiciones ilustrativas. No es una solución de urgencias ni una cola duradera. Para escalar, serializa mutaciones por expediente, usa revisión condicional, custodia separada, plazos justificados y reconciliación entre servidores. Mantén la vía oficial visible si la cola se satura.
- app.step(player, name) recibe hechos de dominio confirmados en este orden. Entered al incorporar al jugador elegible, Departed al salir, Attached al enganchar y Delivered al completar. Si se habilita la emisión usa LogFunnelStepEvent con un GUID por jugador y sesión. submitted indica que la llamada local retornó, sin asegurar ingestión. Un fallo incierto congela esa secuencia para evitar duplicados. El juego sigue funcionando. No usar para contabilizar usuarios nuevos, atribuir portadas ni decidir recompensas.
- Al finalizar el servicio llama app.destroy() y libera la instancia. Separa el acceso a moderación del análisis. No exportes reportes, identidades ni acciones al CSV.

## Análisis local de cohortes
cohorts.py usa solo biblioteca estándar de Python 3. Lee un CSV agregado con la cabecera exacta de ficticio.csv y emite JSON por salida estándar al invocarlo explícitamente con la ruta del archivo como primer argumento. Sin red, escritura o compra de anuncios. No lee automáticamente exportaciones de Creator Hub. El analista debe mapear definiciones compatibles antes de aplicarlo.

Cada fila describe una sola cohorte disjunta de jugadores nuevos. id único de cohorte, source canal, revision versión y age_days días de observación completos del miembro más reciente según el calendario de la métrica. impressions solo cuando las altas estén atribuidas a esas impresiones. new_players son altas únicas, activated quienes entregaron en la ventana fijada y d7 quienes volvieron en el día definido. D7 es independiente de activated. Mantén vacíos los datos que falten. El corte de edad requiere además que la fuente esté consolidada. Si hay retrasos deja el campo en blanco.

spend es gasto en cost_unit. net30 y variable30 son ingreso neto antes de publicidad y costes variables, y costes variables separados en net_unit. No dupliques deducciones. Usa una unidad homogénea autorizada para comparar. No se convierten monedas. Las tasas se expresan como fracciones decimales y null indica cálculo no disponible. El cociente net_over_spend30 utiliza ingreso neto, distinto del ROAS bruto. El analizador no acredita incrementalidad, comparabilidad entre canales ni significación estadística.

## Pruebas en espera
Review.spec.luau y Rescue.spec.luau están previstos para Lune mediante require relativo. test_cohorts.py usa unittest. Escenarios.md cubre integración y aceptación futura. Sin ejecución ni evidencia de funcionamiento.
