# Contrato de recompensa

## Diseño
- Acción y evidencia de servidor, población elegible, alternativas y momento de uso.
- Parte fija, posiciones aleatorias, dependencia, pesos, resultados finales, filtros y fallback.
- Duplicados, piezas protegidas, máximo, buzón y transferencia.
- Regla de garantía, contador, reinicio, procedencia de la moneda y restricciones.
- Presentación normal y reducida, omisión, tiempo hasta uso y recuperación.

| Resultado de ejemplo | Peso | Intervalo inclusivo | Al garantizar |
|---|---|---|---|
| Concha | 70 | 1–70 | 0 % |
| Ancla | 25 | 71–95 | 0 % |
| Farol | 5 | 96–100 | 100 % |

## Modelo gratuito de ejemplo
Desde reward-systems ejecuta **lune run scripts/test_reward.luau**. Reward.luau tiene dos funciones. pick selecciona una posición por suma acumulada entera. apply recibe un perfil normalizado, ID estable, revisión esperada y entero de 1 a 100 fijado por servidor para la operación. Tras 19 resultados seguidos sin farol, el siguiente es un farol. Una obtención anticipada también reinicia el contador.

El ID debe identificar de manera única la misma victoria y la misma fuente en una cuenta. El modelo usa una única tabla v1. Un ID conocido devuelve el artículo guardado. candidate es un estado propuesto. El modelo no verifica derecho a victoria, no opera sobre datos reales y no usa Robux. No envíes el ticket desde cliente ni generes un ticket nuevo por reintento. El historial ilustrativo necesita una estrategia de capacidad y migración antes de producción.

## Prueba de integración en servidor
1. Verifica identidad, orden, contribución y revisiones. Si el perfil no está cargado, no inventes un saldo.
2. Coordina el escritor del perfil. Vuelve a validar la operación bajo el estado vigente. Persiste en conjunto resultado, historial, contador y abonos relacionados. Si la revisión está obsoleta, reconcilia antes de continuar.
3. Solo después de confirmar comunica el resultado. Prueba desconexión, estado antiguo, operación repetida, inventario lleno y servicio externo no disponible.
4. Contrasta entregas contra operaciones autorizadas y contabiliza uso posterior. Si no coinciden, preserva la traza y corrige la causa antes de compensar.
5. Si existe cualquier conexión comercial, vuelve a revisar las [reglas vigentes de Roblox](https://create.roblox.com/docs/production/monetization/paid-random-items). Este ejemplo no implementa un flujo de pago.
