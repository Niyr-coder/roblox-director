# Ficha de retorno

## Contrato de medición
- Pregunta, hipótesis principal, explicación rival y señal que las distingue.
- Población elegible, fecha inicial, zona, última fecha completa, fechas sin cobertura y criterio de visita.
- Variante asignada, momento de exposición, canal original, dispositivo y versión.
- Numerador, denominador, unidad de asignación, precisión, métrica principal y guardas.
- Decisión prevista, límites de daño, reversión y fecha de revisión.

## Instrumentación propuesta para el puerto

| Evento propio | Disparador verificable | Uso |
|---|---|---|
| Entrada | El servidor recibe al jugador | Inicio del embudo de acceso |
| Muelle disponible | Perfil válido y control comprobado | Distinguir inicio técnico |
| Viaje resuelto | Resultado aceptado con identificador único | Hito lineal |
| Marca creada | El usuario elige un destino permitido | Evento opcional independiente |
| Ruta reanudada | Se inicia un viaje hacia ese destino en otra visita | Diagnóstico de continuidad |

Son etiquetas del proyecto. Separa los campos de análisis acotados de identificadores operativos internos. Revisa las guías de [embudos](https://create.roblox.com/docs/production/analytics/funnel-events) y [eventos personalizados](https://create.roblox.com/docs/production/analytics/custom-events). Evita incluir textos privados, nombres o identificadores personales en eventos de ejemplo.

## Herramienta local de cohortes
Desde player-retention ejecuta **python scripts/retention.py assets/ejemplo.csv 2026-01-08**. Para señalar un hueco de cobertura añade otra fecha al final, por ejemplo **2026-01-03**. Usa Python 3.10 o posterior. El ejemplo es sintético.

- key identifica una cuenta mediante una clave local seudónima. first es la verdadera primera fecha conocida de la experiencia. active es una fecha con actividad y channel es el origen inicial estable. Las fechas usan AAAA-MM-DD en la misma zona. El archivo incluye D0 para todas las altas, incluso las que nunca vuelven.
- La herramienta elimina duplicados por cuenta y día. Devuelve una fila por fecha de alta, canal y métrica. D1-D7 significa al menos una visita entre esas fechas inclusive. Los intervalos son de Wilson al 95 % en escala 0–1.
- No infieras el alta de la primera fila de un extracto recortado. Si faltan altas completas el programa no puede reconstruirlas. Verifica cobertura con otra fuente. Evita cargar nombres reales, conversaciones o datos innecesarios. Esta herramienta no accede a Roblox.
- Las métricas puntuales con fecha aún no cerrada se marcan pendientes. Las ventanas con huecos declarados se marcan sin cobertura. Una fecha sin visitas cuenta como cero solo si garantizas que se registró correctamente. No promedies intervalos entre cohortes.
