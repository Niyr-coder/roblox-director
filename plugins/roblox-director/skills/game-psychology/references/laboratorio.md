# Prueba de aprendizaje · ¿mejoró el tutorial?

Usa [cohort.py](../scripts/cohort.py) desde la carpeta game-psychology con Python 3.10 o posterior. No necesita paquetes ni envía datos. Recibe cantidades agregadas en un **recorrido anidado**. Cada persona cuenta una sola vez por paso, todos los pasos son obligatorios para pasar al siguiente y la ventana de observación es idéntica. No introduzcas números de clics, eventos repetidos ni un embudo que permite saltarse la prueba de transferencia.

```powershell
python -B scripts/cohort.py --a 100 80 60 48 24 --b 100 90 81 36 22
python -B scripts/test_cohort.py
```

## Ejemplo sintético

| Paso | A · pista opcional | B · guía constante |
|---|---:|---:|
| Nuevos elegibles | 100 | 100 |
| Intentan la acción | 80 | 90 |
| Primer éxito | 60 | 81 |
| Resuelven otra situación sin pista | 48 | 36 |
| Inician otra vuelta opcional tras resolver | 24 | 22 |

**Lectura.** El primer éxito sobre entradas sube 21 puntos porcentuales. La transferencia sobre entradas cae 12 puntos y la repetición total cae 2 puntos. Entre quienes sí resolvieron, la repetición sube del 50 % al 61,1 %. Esta última cifra describe una población seleccionada y no permite concluir que la guía constante motive más. En B llegan más personas al primer éxito pero un conjunto diferente pasa la prueba posterior.

**Explicaciones rivales.** La guía puede ocultar la regla. También puede haber cambiado la dificultad del segundo mapa, la mezcla de dispositivos o el registro de éxitos. Comprueba la versión y los eventos. Si el tutorial permite saltar el segundo mapa, este cálculo deja de servir. Modela cada camino por separado.

**Siguiente experimento.** Compara una pista al segundo fallo frente a una permanente. Mismo segundo mapa, población y ventana. Define antes de ver resultados la diferencia útil en transferencia por persona elegible, el daño máximo aceptable en primer éxito y la muestra necesaria según la unidad de asignación. Si varios jugadores comparten la solución, revisa el efecto de grupo. El programa calcula diferencias descriptivas, sin significación, causalidad, diagnóstico individual ni predicción de retención.

## Guion para observar sin dirigir

- Antes de empezar anota versión, experiencia previa en el género, dispositivo, configuración de accesibilidad y situación social sin identificar a la persona.
- En silencio observa primera mirada inferible por cámara, primer intento, obstáculo, ayuda activada y reacción. Una cámara orientada no demuestra atención.
- Después pregunta «¿Qué intentabas conseguir?», «¿Qué creías que ocurriría?» y «¿Qué intentarías en otra sala?». No sugieras la solución con la pregunta.
- Presenta una variante con la misma regla y apariencia diferente. Si se vuelve a evaluar en una fecha posterior, registra cuántos no volvieron. No confundas recuerdo inmediato con retención diferida.
- Conserva contradicciones. Que alguien diga que lo entendió y luego falle puede revelar un problema motor. Si describe mal la regla pero logra avanzar, pudo seguir señales sin aprenderla.

[Lectura sobre rendimiento y aprendizaje](https://pubmed.ncbi.nlm.nih.gov/25910388/) · [Embudo de Roblox](https://create.roblox.com/docs/production/analytics/funnel-events) · [Experimentos](https://create.roblox.com/docs/production/experiments).
