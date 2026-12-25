"""Sobre interno para proponer lecturas. Sin transporte, tokens ni ejecución."""
from dataclasses import dataclass
from math import isfinite

@dataclass(frozen=True)
class Snapshot:
    client: str
    server: str
    session: str
    project: str
    studio_id: str
    place_id: str
    revision: int
    mode: str
    captured: float
    catalog: tuple[str,...]

READ_ONLY=frozenset(("get_studio_state","search_game_tree","inspect_instance",
                     "script_read","script_search","script_grep"))

def propose(expected:Snapshot,current:Snapshot,tool:str,*,now:float,allow_read:bool):
    if allow_read is not True: raise PermissionError("Lectura fuera de alcance")
    if not isinstance(tool,str) or tool not in READ_ONLY: raise PermissionError("Acción no contemplada")
    if expected!=current: raise ValueError("Renovar contexto de destino")
    if current.server!="Roblox_Studio" or current.mode!="Edit":
        raise ValueError("Servidor o modelo no permitido en este perfil")
    for value in (current.project,current.client,current.session,current.studio_id,current.place_id):
        if not isinstance(value,str) or not value.strip() or value.strip()!=value:
            raise ValueError("Identidad incompleta")
    if not current.place_id.isascii() or not current.place_id.isdecimal() or current.place_id.startswith("0"):
        raise ValueError("Se requiere ID de lugar publicado")
    if type(current.revision) is not int or current.revision<0: raise ValueError("Revisión")
    if not all(type(v) in (int,float) and isfinite(v) and v>=0 for v in (now,current.captured)):
        raise ValueError("Reloj")
    if not 0<=now-current.captured<=30: raise ValueError("Instantánea vencida")
    if not isinstance(current.catalog,tuple) or current.catalog.count(tool)!=1:
        raise ValueError("Capacidad ausente o ambigua")
    return {"intent":"read_proposal","tool":tool,"studio_id":current.studio_id,
            "project":current.project,"place_id":current.place_id,"revision":current.revision,
            "needs_host_schema":True,"executes":False}
