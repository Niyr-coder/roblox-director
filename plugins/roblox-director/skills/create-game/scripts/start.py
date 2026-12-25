"""Local project kickoff. Python 3.10+, no network and no external packages."""
from pathlib import Path
import argparse, json, subprocess, sys
def main():
    cli=argparse.ArgumentParser(description="Roblox Director · inicio y reanudación")
    cli.add_argument("accion",choices=["/create-game","create-game","resume","journey","audit","audit-game","/audit-game","continúa","continua","registrar-correccion"])
    cli.add_argument("--root",type=Path,default=Path.cwd())
    for name in ["name","idea","audience","device","loop","scope","style","team"]:
        cli.add_argument("--"+name,default="")
    cli.add_argument("--write",action="store_true",help="Escribir planificación y memoria en el proyecto")
    cli.add_argument("--quests",action="store_true",help="Incluir ficha de misiones")
    cli.add_argument("--procedural",action="store_true",help="Incluir ficha de mundo")
    cli.add_argument("--audio",action="store_true",help="Ficha de mezcla")
    cli.add_argument("--access",action="store_true",help="Ficha de acceso")
    cli.add_argument("--safety",action="store_true",help="Ficha de protección")
    cli.add_argument("--growth",action="store_true",help="Fichas de mercado y crecimiento")
    cli.add_argument("--production",action="store_true",help="Ficha de producción")
    cli.add_argument("--tooling",action="store_true",help="Ficha de herramientas")
    cli.add_argument("--sessions",action="store_true",help="Ficha de sesión multiserver")
    cli.add_argument("--factory",action="store_true",help="Ficha de fábrica y producción ausente")
    cli.add_argument("--trading",action="store_true",help="Ficha de propiedad y comercio")
    cli.add_argument("--building",action="store_true",help="Ficha de vivienda y construcción")
    cli.add_argument("--vehicles",action="store_true",help="Ficha de movilidad")
    cli.add_argument("--complete-init",metavar="ID",help="Finalizar solo un borrador compatible, requiere resume y --write")
    args=cli.parse_args()
    import runpy
    kickoff=runpy.run_path(str(Path(__file__).with_name("kickoff36.py")))
    root=args.root.resolve()
    project=Path(__file__).resolve().parents[2]/"studio/scripts/project.py"
    folder=root/"DirectorPlan"
    journal=root/".roblox-director"/"journal.json"
    memory=root/".roblox-director"
    journey=runpy.run_path(str(Path(__file__).with_name("journey.py")))
    if args.accion in ("continúa","continua","registrar-correccion"):
        helper=runpy.run_path(str(Path(__file__).with_name("specialist.py")))
        state=None
        if kickoff["present"](memory,True):
            state=kickoff["journal_state"](project,root)
        if kickoff["present"](folder,True):
            manifest,_=kickoff["manifest"](folder)
            if manifest and manifest.get("project") and state and manifest["project"]!=state["project"]:
                raise ValueError("El plan y el diario pertenecen a proyectos distintos.")
        if args.accion=="registrar-correccion":
            if not args.write:raise ValueError("El registro de una corrección requiere --write.")
            result=helper["close"](root,state,json.load(sys.stdin))
        else:
            result=helper["assignment"](root,state)
        print(json.dumps(result,ensure_ascii=True,indent=2))
        return
    if args.accion in ("audit-game","/audit-game"):
        if args.complete_init:raise ValueError("Elige una sola operación.")
        link=kickoff["present"](folder,True) and kickoff["present"](folder/"direccion.json")
        improvement=runpy.run_path(str(Path(__file__).with_name("mejoras.py")))
        if link:
            data=journey["collect"](root,project,kickoff)
            items=data["improvements"]
        else:
            items=improvement["plan"](root)
        audit=runpy.run_path(str(Path(__file__).with_name("audit_game.py")))
        audit["deliver"](root,args.write,dict(items=items,html=improvement["panel"](items,data["areaProgress"] if link else None)),link)
        if args.write and link:
            print(journey["write_panel"](folder,data))
        return
    if args.accion in ("journey","audit"):
        if args.complete_init or (args.accion=="audit" and args.write):
            raise ValueError("Auditoría de lectura. Para preparar el panel usa journey --write.")
        if args.accion=="journey" and not kickoff["present"](folder,True) and (root/"audit-game.review.json").is_file():
            improvement=runpy.run_path(str(Path(__file__).with_name("mejoras.py")))
            items=improvement["plan"](root)
            if args.write:
                runpy.run_path(str(Path(__file__).with_name("audit_game.py")))["deliver"](root,True,dict(items=items,html=improvement["panel"](items)),False)
            else:
                print(json.dumps({"project":root.name,"improvements":items},ensure_ascii=True,indent=2))
            return
        data=journey["collect"](root,project,kickoff)
        if args.accion=="journey" and args.write:
            if not kickoff["present"](folder,True):raise ValueError("Falta DirectorPlan. Resolver primero el inicio.")
            print(journey["write_panel"](folder,data))
        else:
            print(json.dumps(data,ensure_ascii=True,indent=2))
        return
    if args.complete_init is not None:
        if args.accion!="resume" or not args.write or any(getattr(args,k) for k in kickoff["OPTIONS"]) or any(getattr(args,k) for k in ("name","idea","audience","device","loop","scope","style","team")):
            raise ValueError("Completar requiere resume --write --complete-init ID sin opciones de contenido.")
        kickoff["recover"](root,project,args.complete_init)
        journey["write_panel"](folder,journey["collect"](root,project,kickoff))
        print("Inicio completado",folder)
        return
    if kickoff["present"](folder,True) or kickoff["present"](memory,True) or args.accion=="resume":
        kickoff["report"](root,project,args)
        return
    fields={k:" ".join(getattr(args,k).split()) for k in ["name","idea","audience","device","loop","scope","style","team"]}
    questions={"idea":"¿Qué fantasía y acción quieres ofrecer? También puedes pedir tres oportunidades.",
    "audience":"¿Quién va a jugar y con quién?","device":"¿Qué dispositivo priorizamos?",
    "team":"¿Con qué equipo, tiempo y recursos contamos?","loop":"¿Qué decisión invita a repetir?",
    "scope":"¿Qué debe funcionar en la primera prueba?","style":"¿Qué referencias visuales quieres explorar?"}
    pending=[q for k,q in questions.items() if not fields[k]]
    name=fields["name"] or "Proyecto sin título"
    print("Proyecto",name,"\n", "\n".join(pending[:4]) or "Revisar la prueba de la primera interacción.")
    if not args.write:return
    if not fields["idea"]: raise ValueError("Falta la idea. Usa la vista previa o define --idea.")
    if any((root/n).exists() for n in ["default.project.json","src","game.project.json"]) or any(root.glob("*.rbxl*")):
        raise ValueError("Se detectó código o un lugar. Revisa el proyecto existente antes de generar un plan nuevo.")
    root.mkdir(parents=True,exist_ok=True)
    identity="game-"+__import__("uuid").uuid4().hex[:12]
    files={}
    def save(file,content):
        if file in files:raise ValueError("Ficha repetida")
        files[file]=content
    skill_root=Path(__file__).resolve().parents[2]
    feature=(skill_root/"systems-integration/assets/Funcion.md").read_text(encoding="utf8")
    control=(skill_root/"player-controller/assets/Control.md").read_text(encoding="utf8")
    save("integracion.md",feature.format(resultado=fields["loop"] or fields["idea"],alcance=fields["scope"] or "Por delimitar"))
    save("control.md",control.format(dispositivo=fields["device"] or "Por definir"))
    planning=["integracion.md","control.md"]
    if args.quests:
        save("misiones.md",(skill_root/"quest-design/assets/Mision.md").read_text(encoding="utf8"))
        planning.append("misiones.md")
    if args.procedural:
        save("mundo.md",(skill_root/"procedural-worlds/assets/Mundo.md").read_text(encoding="utf8"))
        planning.append("mundo.md")
    for enabled,filename,template in [(args.audio,"mezcla.md","interactive-audio/assets/Mezcla.md"),(args.access,"acceso.md","global-access/assets/Acceso.md")]:
        if enabled:
            save(filename,(skill_root/template).read_text(encoding="utf8"))
            planning.append(filename)
    for enabled,filename,template in [(args.safety,"proteccion.md","player-safety/assets/Proteccion.md"),(args.growth,"crecimiento.md","growth-intelligence/assets/Crecimiento.md"),(args.growth,"mercado.md","growth-intelligence/assets/Cuaderno.md")]:
        if enabled:
            save(filename,(skill_root/template).read_text(encoding="utf8"))
            planning.append(filename)
    for enabled,filename,template in [(args.production,"produccion.md","production-direction/assets/Produccion.md"),(args.tooling,"herramientas.md","studio-tooling/assets/Herramientas.md")]:
        if enabled:
            save(filename,(skill_root/template).read_text(encoding="utf8"))
            planning.append(filename)
    for enabled,filename,template in [(args.sessions,"sesion.md","session-routing/assets/Sesion.md"),(args.factory,"fabrica.md","factory-simulation/assets/Fabrica.md")]:
        if enabled:
            save(filename,(skill_root/template).read_text(encoding="utf8"))
            planning.append(filename)
    for enabled,filename,template in [(args.trading,"propiedad.md","trade-integrity/assets/Propiedad.md"),(args.building,"vivienda.md","persistent-building/assets/Vivienda.md")]:
        if enabled:
            save(filename,(skill_root/template).read_text(encoding="utf8"))
            planning.append(filename)
    if args.vehicles:
        save("movilidad.md",(skill_root/"vehicle-physics/assets/Movilidad.md").read_text(encoding="utf8"))
        planning.append("movilidad.md")
    def answer(key):
        return fields[key] or "Pendiente de definir con el equipo"
    gdd = f"""# Diseño de {name}

## Promesa y audiencia
{answer("idea")}

Público previsto · {answer("audience")}
Dispositivo prioritario · {answer("device")}
Dirección artística inicial · {answer("style")}

## Primera partida y alcance
Acción repetible · {answer("loop")}
Corte F-001 · {answer("scope")}
Capacidad del equipo · {answer("team")}

## Decisiones que faltan
{chr(10).join("- "+q for q in pending) or "Revisar las hipótesis del primer recorrido."}

## Contratos y producción
Vincular F-001 a integracion.md, control.md y arquitectura.md. En roadmap.md identificar quién consume cada hito y qué incertidumbre justifica su orden. En pruebas.md conservar el caso esperado de fallo o reanudación.

## Próxima actualización
Documentar el primer contenido reutilizable, coste de producción, compatibilidad de perfiles y retirada del evento. Asociar al diario los cambios de promesa, propiedad o alcance.
"""
    save("diseno.md",gdd)
    save("decisiones.md", (skill_root/"create-game/assets/Decisiones.md").read_text(encoding="utf8"))
    save("arte.md",(skill_root/"art-direction/assets/Biblia40.md").read_text(encoding="utf8"))
    save("actualizacion.md",(skill_root/"liveops-content/assets/Actualizacion.md").read_text(encoding="utf8"))
    planning.extend(["diseno.md","decisiones.md","arte.md","actualizacion.md"])
    save("direccion.json",json.dumps({"format":1,"project":identity,"preparedBy":"1.0.0","phase":"discovery","journalRevision":0,"firstFeature":"F-001","planningFiles":planning,"brief":fields,"questions":pending,"evidence":[]},ensure_ascii=False,indent=2))
    save("brief.md","# "+name+"\n\n"+fields["idea"]+"\n\n"+"\n".join("- "+label+" · "+(fields[key] or "Por definir") for label,key in [("Público","audience"),("Dispositivo","device"),("Bucle","loop"),("Alcance","scope"),("Arte","style"),("Equipo","team")])+"\n\n## Preguntas abiertas\n\n"+"\n".join("- "+q for q in pending)+"\n\n## Investigación\n\nRegistrar enlaces, fecha, observación, hipótesis, evidencia contraria y prueba. No se han consultado fuentes desde este script.")
    save("arquitectura.md",f"""# Contratos de {name}

Primera acción por probar · {fields['loop'] or 'por concretar con el jugador'}.

| Recorrido | Dueño propuesto | Fallo a ensayar |
|---|---|---|
| Entrada y señal inmediata | Cliente | Doble toque y vuelta |
| Regla y resolución | Servidor | Dos actores reclaman el mismo recurso |
| Datos durables si proceden | Perfil del jugador | Confirmación perdida y versión futura |
| Presentación | Cliente | Respuesta anterior a la ronda |
| Actualizaciones | Responsable por asignar | Retirar contenido sin perder derechos |

Pendiente identificar datos, contratos, entregas entre servicios, pruebas reales y permisos. No hay implementación todavía.""")
    save("roadmap.md",f"""# Hoja de ruta provisional

1. Documentar la fantasía y el público con tres comparables y un contraejemplo.
2. Definir el recorrido de {fields['scope'] or 'la acción principal'} y el criterio de repetición voluntaria.
3. Conectar entrada, servidor, presentación, recuperación y persistencia justificada.
4. Especificar criterios de UI, audio, accesibilidad, dispositivos, seguridad, rendimiento y trazas, sin ejecutarlos.
5. Preparar primera actualización, métrica, soporte, pausa y reversión. No publicar sin autorización.

Equipo y plazo · {fields['team'] or 'pendientes'}. Cada etapa requiere evidencia antes de declararse completa.""")
    save("pruebas.md",f"""# Pruebas de {name}

## F-001 · Solo preparar. Ejecución reservada al usuario.\n\n- [ ] Indicar productor, consumidor, versión y recuperación de cada enlace.\n- [ ] Definir comportamiento al cerrar un menú, interrumpir un plano o reaparecer.\n- [ ] Registrar el resultado esperado y dejar la evidencia pendiente.\n\n## Entregas y analítica\n\n- [ ] Identificar experiencia, lugares, entornos independientes y revisión de reversión.\n- [ ] Registrar candidato, informe de CI, criterio de pausa y aprobador antes de publicar.\n- [ ] Definir evento confirmado, población, unidad, ventana, privacidad y métrica de control.\n- [ ] Validar un duplicado, una sesión interrumpida y una cohorte sin madurar.\n\n## Mundo y dirección artística\n\n- [ ] Registrar cámara inicial, escala del avatar, ruta principal, alternativa y recuperación.\n- [ ] Crear tablero con fuentes, derechos, principios y descartes. Definir siluetas y paleta por función.\n- [ ] Probar el recorrido en bloques y comparar aparición, cruce y regreso en móvil antes del detalle.\n\n## Modelado y personajes\n\n- [ ] Clasificar destino, referencias por vista, silueta y apoyos. Registrar piezas intercambiables.\n- [ ] Acordar escala, niveles de detalle, pesos, clips, accesorios compatibles y presupuesto de copias.\n- [ ] Reimportar en limpio y comprobar pose, movimiento y permisos en Studio antes de distribuir.\n\n## Movimiento y efectos\n\n- [ ] Fijar intención, poses, apoyos, reloj y marcadores por acción. Adjuntar referencia y alternativa.\n- [ ] Separar anticipo, confirmación, rechazo y cancelación. Probar mensajes duplicados y tardíos.\n- [ ] Medir legibilidad, voces y coste en dispositivo con movimiento reducido, sin sonido y con concurrencia. Registrar regresión y recuperación.\n\n## Interfaz y marca\n\n- [ ] Definir tarea, rutas, foco, estados, tokens, rejilla e idiomas. Probar cancelación, retorno y duplicados.\n- [ ] Contrastar la promesa de portada con el primer objetivo. Conservar autoría, referencias, recortes y variantes.\n- [ ] Adjuntar pruebas de mando, tacto, lectura y resultados por superficie. Registrar qué queda sin validar.\n\n## Ilustración y cine\n\n- [ ] Si hay arte 2D, fijar referencias, permisos, escala, paleta, pivote, rectángulos y tiempos. Verificar fondos y contacto.\n- [ ] Si hay cinemática, guardar plan de cámara, propiedad, salida, streaming y alternativa accesible. Ensayar el salto y el retorno.\n- [ ] Si hay tráiler, verificar tomas contra jugabilidad, subtítulos, audio y exportaciones por destino. Registrar pruebas y permisos pendientes.\n\n## Decisión del usuario\n\nSolo preparar escenarios. No ejecutar pruebas, CI, MCP ni Studio sin petición expresa del usuario.\n\n## IA y combate\n\n- [ ] Definir conocimiento, memoria, comportamiento, recuperación y presupuesto de agentes.\n- [ ] Especificar entrada, estado, autoridad, ventanas, física, efectos, cancelación y reconciliación.\n- [ ] Si hay pixel art, documentar Pinterest, referencias originales, movimiento, ángulos, color y técnica antes de dibujar.\n\n## Arte técnico\n\n- [ ] Fijar dispositivo mínimo, calidad, cámara y tamaño proyectado.\n- [ ] Registrar copias simultáneas, límites por variante y escena, material compartido y criterio de lectura.\n- [ ] Comparar capturas y p95/p99 de la misma ruta en hardware físico. Registrar sustituto y reversión.\n\nPlataforma objetivo · {fields['device'] or 'pendiente'}.

- [ ] Registrar si se entiende la acción sin guía.
- [ ] Probar una sesión individual y la audiencia compartida si procede.
- [ ] Repetir una operación y verificar el resultado una sola vez.
- [ ] Cambiar de dispositivo o foco y recuperar control.
- [ ] Ensayar pérdida de conexión y actualización.

Guardar para cada ensayo la versión, condición, resultado, evidencia y nueva prueba del fallo.""")
    kickoff["create"](root,project,identity,files)
    print("Panel",journey["write_panel"](folder,journey["collect"](root,project,kickoff)))
    print("Plan inicial",folder)
if __name__=="__main__":
    try:main()
    except (ValueError,OSError,subprocess.CalledProcessError) as e:sys.exit(str(e))
