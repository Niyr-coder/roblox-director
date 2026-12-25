[Continuidad 0.36](continuidad.md) · [Relevo y recuperación](lectura36.md). Mantener el diario existente y separar el contenido preparado de cualquier ejecución.

**El usuario decide cuándo ejecutar pruebas.** Prepara guías, código y casos propuestos. «Con pruebas» significa escribirlas. No ejecutes pruebas, validadores, CI, simulaciones ni abras Studio o MCP para probar salvo petición expresa. Las instrucciones de prueba de cualquier guía describen una fase opcional. Esta regla prevalece sobre indicaciones de ejecución automática y se transmite a otros agentes.

# Registro local · Instrucciones de operación

## Uso
[project.py](../scripts/project.py) usa Python 3.10+ y biblioteca estándar. Lee o actualiza únicamente .roblox-director/journal.json en la carpeta de juego indicada. No lo pongas dentro de una carpeta sincronizada como scripts por Rojo. Conserva un respaldo versionado antes de cambios importantes. Con proyectos que tengan otro expediente, trabaja sobre el existente y evita duplicarlo.

Prueba reproducible en PowerShell desde la carpeta Director-05 ya descomprimida. Utiliza una carpeta de demostración nueva, nunca cargues el ejemplo como política de un juego real.

```powershell
$tool = Resolve-Path ./plugins/roblox-director/skills/studio/scripts/project.py
$example = Resolve-Path ./plugins/roblox-director/skills/studio/assets/example-change.json
$demo = New-Item -ItemType Directory -Path ./refugio-demo
python $tool $demo.FullName init refugio-demo
python $tool $demo.FullName preview $example
python $tool $demo.FullName apply $example
python $tool $demo.FullName status
python $tool $demo.FullName status art
python $tool $demo.FullName history
```

En otro proyecto sustituye la carpeta y el identificador. Usa un identificador único y estable por juego. init rechaza un registro existente. status es de lectura. El filtro opcional de especialidad incluye su área y global. nextLocal y openCritical son del proyecto entero. Consulta la vista sin filtro para comprobar dependencias cruzadas. Si el proyecto tiene varias copias, verifica también la raíz y la versión. Los datos son locales y en texto claro.

## Escribir un lote
Lee rev de status. Prepara un archivo JSON UTF-8 con project, rev, actor y events. [Ejemplo inicial](../assets/example-change.json). Para T1, después de una verificación real, un segundo lote tendría esta forma ilustrativa.

```json
{
  "project":"refugio-demo",
  "rev":1,
  "actor":"art",
  "events":[
    {"op":"done","id":"T1","build":"demo-2","evidence":"Simulación didáctica de comparación a izquierda y derecha"}
  ]
}
```

Revisa preview con el lote nuevo y solo después aplica el mismo archivo con apply. Confirma status. Las cadenas de evidencia deben indicar referencias verificables. El programa valida estructura y dependencias, no la veracidad de la evidencia. Las revisiones de cada regla y cierre se representan como par de número de lote y posición desde cero dentro del lote.

## Campos de cada evento
Todas las entradas llevan op e id. Usa claves estables de hasta 100 caracteres con letras ASCII, números, guiones, puntos, dos puntos o guiones bajos. Los textos admiten Unicode.

| op | Otros campos obligatorios | Efecto |
|---|---|---|
| rule | area, value, reason, source | Regla confirmada. Para sustituirla añadir replaces con el valor anterior exacto |
| note | area, text, source, build, status | Observación observed, propuesta proposed o retirada retired. Reutilizar la clave actualiza la vista y conserva historial |
| issue | area, severity, build, symptom, repro, expected | Abrir caso critical, major o minor |
| verify | build, cause, fix, before, after, adjacent, test | Documentar evidencia de fallo previo, resultado corregido y control vecino |
| reopen | build, evidence | Reabrir caso verificado sin borrar el antecedente |
| task | area, goal, acceptance, priority, mode, deps, rules, issues | Prioridad entera 1–5, modo local o external, tres listas de claves existentes, se permite [] |
| block | reason | Detener tarea por una causa explícita |
| resume | Ninguno adicional | Quitar el bloqueo y recalcular dependencias |
| done | build, evidence | Registrar cierre comprobado o nueva revisión de una tarea |

Registra las dependencias antes de sus consumidoras. Una tarea que exige una incidencia verificada debe incluirla en issues. No asignes ese requisito a la tarea que corrige el propio defecto. Las tareas que ya existían no adquieren vínculos automáticamente. Para frenar una tarea anterior usa block y documenta el control necesario. Los cambios de alcance se representan con una tarea nueva y un bloqueo explicado de la anterior.

## Leer el resultado
- ready indica candidata local. manual corresponde a una operación externa pendiente. waiting espera tareas o incidencias. blocked requiere resolver un motivo. done tiene cierre registrado. review requiere nueva validación por una dependencia modificada.
- nextLocal incluye solo candidatas locales y revisiones locales. Verifica alcance y riesgos antes de actuar. Una revisión externa no entra en esa lista. El programa rechaza cerrar hitos externos con incidencias críticas abiertas.
- Los cambios de reglas o verificaciones vinculadas invalidan tareas cerradas y afectan a sus dependientes. No hay comparación automática de dibujos o texto libre. Una tarea no vinculada necesita revisión humana o del agente.
- Salida 2 indica entrada inválida, bloqueo o conflicto. No se aplica medio lote. Con cambios concurrentes vuelve a consultar y reconcilia. Si queda writing.lock tras una interrupción, verifica que no haya ningún escritor activo antes de gestionar el bloqueo. No borres bloqueos automáticamente.
- El registro usa reemplazo local y comprobación de revisión. No es una base distribuida ni un sistema de permisos. No modifiques el JSON persistente a mano. Las copias en equipos distintos requieren coordinación de versiones. Si hay corrupción, evita nuevas escrituras y recupera una copia comprobada.

[Pruebas aisladas](../scripts/test_project.py) · [Control de cobertura](../scripts/check_coverage.py). Ambos se ejecutan con Python sin argumentos.
