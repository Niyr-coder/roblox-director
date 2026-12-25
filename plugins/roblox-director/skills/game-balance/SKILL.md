---
name: game-balance
description: "Roblox · Dificultad, atributos, jefes y equidad. Parámetros de reto por contexto y límites."
---
# Game Balancing & Difficulty Design

**Solo el usuario decide cuándo ejecutar pruebas.** Sin solicitud expresa de ejecución, prepara casos sin correr pruebas, validadores, CI, simulaciones, comparaciones, compilaciones de comprobación, Studio ni MCP para probar. Las instrucciones de prueba heredadas son escenarios pendientes. Sigue los [permisos](../studio/references/permisos.md) también al entrar directamente. Consultar una guía no autoriza delegar, editar Studio, activar servicios o publicar.

## Responsabilidad y consultas

Principal · 06 · [Índice](../studio/references/indice.md)

**Entrega.** Parámetros de reto por contexto y límites. Decide dentro de su dominio. Devuelve el contrato al solicitante.

Consulta solo si cambia esta decisión. Vuelve con la restricción aplicable y evita reabrir la misma consulta.

- Ventanas de daño → [combat-engineering](../combat-engineering/SKILL.md).
- Decisión enemiga → [npc-intelligence](../npc-intelligence/SKILL.md).
- Emparejamiento → [session-routing](../session-routing/SKILL.md).

## Criterio común

Aplica el [protocolo de ocho capacidades](../studio/references/protocolo.md). Recupera memoria y antecedentes de errores. Investiga incertidumbres, crea alternativas si hay margen, elige por criterio explícito y cuestiona el riesgo principal sin probar. Asegura coherencia con otros consumidores y dirige el siguiente paso dentro del alcance autorizado. Reutiliza evidencia de la misma revisión. Si el cambio requiere registrar decisiones, sigue [operaciones](../studio/references/operaciones.md) solo con escritura autorizada.

Para esta área recupera escenario, unidades, matriz objetivo y versión de configuración.

Si hay ramas interdependientes, evidencia compartida o un relevo, aplica la [coordinación de producción](../production-direction/references/orquestacion.md). Conserva un solo responsable de la síntesis. Consulta por turnos sin delegar salvo autorización explícita. Una propuesta nunca inicia trabajo por sí sola.

Al retomar esta área, sigue [continuidad de proyecto](../studio/references/continuidad.md). Recupera global, game-balance y sus antecedentes declarados. Si hay etiquetas anteriores, conserva su identidad. Antes de escribir resuelve discrepancias de raíz, plan y revisión. Un relevo no concede permisos.

Si la decisión cambia un dato compartido, identifica productor, consumidor y recuperación con los [contratos de integración](../systems-integration/references/contratos.md). Conserva su versión en la ficha de función.

Para cambios de navegación, espera, cámara o feedback consulta [coherencia de experiencia](../interface-systems/references/coherencia39.md).

Para una decisión visual compartida consulta [dirección artística y calidad](../art-direction/references/direccion40.md).

Si cambia el cliente, el destino o la conexión MCP, aplica [el protocolo entre clientes](../studio-tooling/references/clientes41.md).

Si el cambio llega a jugadores existentes consulta [actualizaciones y mantenimiento](../liveops-content/references/mantenimiento42.md).

Para documentar la cobertura de una entrega, consulta el [expediente 1.0](../automated-qa/assets/Candidata/Protocolo.md). Preparación y ejecución tienen estados independientes.

<!-- fin-comun -->

## Procedimiento
Empieza por el síntoma y su población. Distingue error técnico, desequilibrio de acceso, habilidad previa y ventaja de la regla. Recupera datos de partida si están disponibles. No inventes tasas reales. Declara el modelo y sus límites. Compara antes y después, al menos un umbral y un perfil adverso. Preserva la identidad de cada rol. Una media global de victorias no basta para justificar cambios.

Entrega una recomendación acotada, condición que la invalidaría, prueba reproducible, efectos secundarios y reversión. Usa la [ficha de balance](assets/balance.md) y el [modelo exacto de impactos](scripts/combat.py). Para botín cruza con [Reward Systems](../reward-systems/SKILL.md), para estados con [Mecánicas](../game-mechanics/SKILL.md), para curvas con [Progresión](../game-progression/SKILL.md) y para presentación con [Game Loops](../game-loops/SKILL.md).

Consulta el [caso integrado y sus fuentes](../game-balance/references/casos.md) cuando ayude a decidir. Distingue afirmaciones públicas de mecánicas propuestas y resultados medidos.

Para trabajar en Studio sigue [MCP](../studio/SKILL.md). Lee solo los capítulos aplicables. Cada comparable resume una ficha pública, las intervenciones y cifras de ejemplo son propuestas originales. Verifica condiciones vigentes antes de ejecutar cambios.

## Guías de decisión

- [B01 · Objetivos de balance y población](references/B01.md) — Balance simétrico y asimétrico, Principiante, habitual y especialista, Rango de diseño y límites de daño.
- [B02 · Atributos, mitigación y umbrales](references/B02.md) — Reducción plana y porcentual, Vida efectiva y rendimientos decrecientes, Umbrales discretos y sobreimpacto.
- [B03 · Armas, tiempo de derrota y precisión](references/B03.md) — Ráfaga, DPS y TTK, Precisión, dispersión y distancia, Críticos, zonas y variación.
- [B04 · Habilidades, control y combinaciones](references/B04.md) — Disponibilidad y economía de acciones, Stun, invulnerabilidad y agencia, Combinaciones, cancelaciones y reembolsos.
- [B05 · Enemigos, oleadas y encuentros PvE](references/B05.md) — Presupuesto de amenaza, Ritmo de oleadas y acumulación, Percepción, persecución y retorno.
- [B06 · Jefes, fases y grupos de distintos tamaños](references/B06.md) — Telegrafía y respuesta posible, Umbrales e invulnerabilidad, Escalado cooperativo.
- [B07 · PvP, emparejamiento y justicia](references/B07.md) — Habilidad e incertidumbre, Equipos, grupos y mapas, Latencia y capacidad de cola.
- [B08 · Metajuego, clases y opciones dominantes](references/B08.md) — Matriz de enfrentamientos, Selección, abandono y experiencia previa, Diversidad efectiva y sinergias.
- [B09 · Curva de reto y adaptación dinámica](references/B09.md) — Dimensiones de dificultad, Regulador con histéresis, Director de ritmo.
- [B10 · Balance fuera del combate](references/B10.md) — Obby, carreras y vehículos, Puzles y deducción, Idle, creación y roles sociales.
- [B11 · Power creep, equipo y ventaja comercial](references/B11.md) — Presupuesto de poder, Mascotas, sinergia y acumulación, Conservar contenido y derechos.
- [B12 · Simulación, telemetría y cambios seguros](references/B12.md) — Diseño de experimentos de simulación, Autoridad, trazas y calidad de datos, Parches, intervalos y reversión.
