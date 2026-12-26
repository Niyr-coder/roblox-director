"""Forja de objetos por bloques para Roblox. Se ejecuta dentro de Blender 4.2 o superior.

  blender -b --python forja.py -- modelo.py carpeta_salida [--sin-fotos]

El modelo define META y construir(f). Espacio: y a lo largo del objeto, x a lo ancho, z el grosor.
Método de bloques adaptado de dotta-experiments (MIT, Copyright (c) 2026 aimrdy). Ver CREDITOS.md.
"""
import json, math, sys, struct, zlib, base64, runpy
from pathlib import Path
import numpy as np

TAU = math.pi * 2
def V(x=0, y=0, z=0): return np.array([x, y, z], float)
def unit(v): return v / (np.linalg.norm(v) or 1)
def lerp(a, b, k): return a + (b - a) * k
def hold(x, a=0, b=1): return max(a, min(b, x))
def smooth(a, b, x):
    k = hold((x - a) / (b - a)); return k * k * (3 - 2 * k)
def azar(x, y=0):
    """Ruido fijo: el mismo modelo sale siempre igual."""
    h = ((int(x) * 374761393) ^ (int(y) * 668265263)) & 0xffffffff
    h = ((h ^ (h >> 13)) * 1274126177) & 0xffffffff
    return (h ^ (h >> 16)) / 4294967295
def mancha(i, j, s):
    """Manchas de uno a tres texeles, como las deja un pincel."""
    return (azar((i >> 1) + s * 31, (j >> 1) + s * 17) - .5) * .6 + (azar(i + s * 57, j - s * 23) - .5) * .4
def liso(rampa, tono, borde=.16, caida=.12, rugoso=.12, s=1):
    """Pintor base: plano tranquilo, canto claro arriba, canto oscuro abajo."""
    def p(i, j, w, h, f):
        t = tono + mancha(i + f * 13, j, s) * rugoso - (j / max(1, h - 1) - .4) * caida
        if w > 3 and h > 2: t += borde if (j == 0 or i == 0) else -borde * .8 if (j == h - 1 or i == w - 1) else 0
        return rampa, t
    return p
def plano(rampa, tono): return lambda i, j, w, h, f: (rampa, tono)
def marco(pos, x, y, z):
    m = np.eye(4); m[:3, 0], m[:3, 1], m[:3, 2], m[:3, 3] = x, y, z, pos; return m
def pon(x=0, y=0, z=0, rx=0, ry=0, rz=0):
    cx, sx, cy, sy, cz, sz = math.cos(rx), math.sin(rx), math.cos(ry), math.sin(ry), math.cos(rz), math.sin(rz)
    X = np.array([[1, 0, 0], [0, cx, -sx], [0, sx, cx]]); Y = np.array([[cy, 0, sy], [0, 1, 0], [-sy, 0, cy]]); Z = np.array([[cz, -sz, 0], [sz, cz, 0], [0, 0, 1]])
    m = np.eye(4); m[:3, :3] = Z @ Y @ X; m[:3, 3] = (x, y, z); return m

class Lienzo:
    """Una sola textura para todo el objeto. Cada cara recibe su trozo, con un texel de margen."""
    def __init__(self, rampas, lado):
        self.n = lado; self.img = np.zeros((lado, lado, 3), np.uint8); self.x = self.y = self.fila = 0; self.vistos = {}
        self.r = {k: [tuple(int(c[i:i + 2], 16) for i in (0, 2, 4)) for c in v.split()] for k, v in rampas.items()}
        for k, v in self.r.items(): assert len(v) == 7, f'{k}: una rampa lleva siete tonos'
    def color(self, rampa, t):
        k = hold(round(t * 15) / 15) * 6; i = min(5, int(k)); a, b = self.r[rampa][i], self.r[rampa][i + 1]
        return [round(lerp(a[c], b[c], k - i)) for c in range(3)]
    def pinta(self, w, h, pintor, cara=0):
        w, h = max(1, round(w)), max(1, round(h))
        px = np.array([[self.color(*pintor(i, j, w, h, cara)) for i in range(w)] for j in range(h)], np.uint8)
        llave = (w, h, px.tobytes())
        if llave in self.vistos: return self.vistos[llave]
        if self.x + w + 2 > self.n: self.x, self.y, self.fila = 0, self.y + self.fila, 0
        if self.y + h + 2 > self.n: raise RuntimeError('La textura está llena: baja TEXEL o repite pintores')
        self.img[self.y:self.y + h + 2, self.x:self.x + w + 2] = np.pad(px, ((1, 1), (1, 1), (0, 0)), 'edge')
        r = self.vistos[llave] = (self.x + 1, self.y + 1, w, h); self.x += w + 2; self.fila = max(self.fila, h + 2); return r

class Pieza:
    """Un grupo que se mueve solo. `pivote` es el punto sobre el que gira en Studio."""
    def __init__(self, f, nombre, pivote, curva): self.f, self.nombre, self.pivote, self.curva, self.caras = f, nombre, pivote, curva, []
    def poli(self, pts, uv, centro=None):
        pts = [np.array(p, float) for p in pts]; uv = list(uv)
        if centro is not None:
            n = sum(np.cross(pts[k] - pts[0], pts[k + 1] - pts[0]) for k in range(1, len(pts) - 1))
            if np.dot(n, sum(pts) / len(pts) - centro) < 0: pts.reverse(); uv.reverse()
        if self.curva: pts = [self.f.curvar(p) for p in pts]
        self.caras.append((pts, uv))
    def cara(self, a, b, c, d, pintor, n=0, centro=None):
        """a abajo izq, b abajo der, c arriba der, d arriba izq, vistos desde fuera."""
        T = self.f.TEXEL; L = np.linalg.norm
        x, y, w, h = self.f.lienzo.pinta(max(L(a - b), L(d - c)) * T, max(L(a - d), L(b - c)) * T, pintor, n)
        self.poli([a, b, c, d], [(x, y + h), (x + w, y + h), (x + w, y), (x, y)], centro)
    def caja(self, w, h, d, pintor, m=None, sin=()):
        """Caras: 0 frente(+z) 1 atrás 2 derecha(+x) 3 izquierda 4 arriba 5 abajo."""
        m = np.eye(4) if m is None else m
        c = [(m @ [x * w / 2, y * h / 2, z * d / 2, 1])[:3] for z in (-1, 1) for y in (-1, 1) for x in (-1, 1)]
        for n, q in enumerate([(4, 5, 7, 6), (1, 0, 2, 3), (5, 1, 3, 7), (0, 4, 6, 2), (6, 7, 3, 2), (0, 1, 5, 4)]):
            if n not in sin: self.cara(*[c[k] for k in q], pintor, n, m[:3, 3])
    def torre(self, aros, corte, pintor, tapas=True):
        """Aros [y, medio ancho, medio grosor] con esquinas cortadas."""
        def aro(y, a, b):
            k = min(corte, a * .6, b * .6); return [V(x, y, z) for x, z in [(a - k, b), (a, b - k), (a, k - b), (a - k, -b), (k - a, -b), (-a, k - b), (-a, b - k), (k - a, b)]]
        A = [aro(*q) for q in aros]
        for k in range(len(A) - 1):
            c = (sum(A[k]) + sum(A[k + 1])) / 16
            for i in range(8): self.cara(A[k][(i + 1) % 8], A[k][i], A[k + 1][i], A[k + 1][(i + 1) % 8], pintor, i, c)
        if tapas:
            for r, q, s in ((A[0], aros[0], 1), (A[-1], aros[-1], -1)):
                T = self.f.TEXEL; x, y, w, h = self.f.lienzo.pinta(q[1] * 2 * T, q[2] * 2 * T, pintor, 8)
                self.poli(r, [(x + (p[0] / q[1] + 1) / 2 * w, y + (p[2] / q[2] + 1) / 2 * h) for p in r], V(0, q[0] + s * .1, 0))
    def vara(self, p, q, r0, r1, pintor, giro=.5, plana=1):
        """Un palo de cuatro caras entre dos puntos. Con r1 cercano a 0 es una punta."""
        t = unit(q - p); u = unit(np.cross(t, V(0, 0, 1) if abs(t[2]) < .9 else V(1, 0, 0))); w = np.cross(t, u)
        def aro(c, r): return [c + (u * math.cos(giro + k * TAU / 4) + w * math.sin(giro + k * TAU / 4) * plana) * r * 1.414 for k in range(4)]
        self.tira([aro(p, r0), aro(q, r1)], pintor)
    def tira(self, aros, pintor, tapas=(True, True)):
        """Piel continua entre aros de igual número de puntos. pintor(i, j, w, h, lado, tramo) o de cinco argumentos."""
        n = len(aros[0]); largo = pintor.__code__.co_argcount == 6
        for k in range(len(aros) - 1):
            A, B = aros[k], aros[k + 1]; c = (sum(A) + sum(B)) / (2 * n); p = (lambda i, j, w, h, f, k=k: pintor(i, j, w, h, f, k)) if largo else pintor
            for i in range(n): self.cara(A[i], A[(i + 1) % n], B[(i + 1) % n], B[i], p, i, c)
        for r, on, otro in ((aros[0], tapas[0], aros[1]), (aros[-1], tapas[1], aros[-2])):
            if on and np.linalg.norm(r[0] - r[2]) > .02 and n == 4: self.cara(*r, (lambda i, j, w, h, f: pintor(i, j, w, h, 0, 0)) if largo else pintor, 0, sum(otro) / n)
    def triangulos(self): return sum(len(p) - 2 for p, _ in self.caras)

class Forja:
    TEXEL = 20
    def __init__(self, meta):
        self.TEXEL = meta.get('texel', 20); self.lienzo = Lienzo(meta['rampas'], meta.get('textura', 512)); self.k = meta.get('curva', 0); self.piezas = []
    def curvar(self, v):
        s, x = v[1], v[0]; a = math.atan(2 * self.k * s); return V(self.k * s * s + math.cos(a) * x, s - math.sin(a) * x, v[2])
    def pieza(self, nombre, pivote=(0, 0, 0), curva=True):
        p = Pieza(self, nombre, V(*pivote), curva); self.piezas.append(p); return p

def png(ruta, a):
    h, w = a.shape[:2]; crudo = b''.join(b'\0' + a[j].tobytes() for j in range(h))
    def t(n, d): return struct.pack('>I', len(d)) + n + d + struct.pack('>I', zlib.crc32(n + d))
    Path(ruta).write_bytes(b'\x89PNG\r\n\x1a\n' + t(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0)) + t(b'IDAT', zlib.compress(crudo, 9)) + t(b'IEND', b''))

def revisar(f, meta):
    """Errores que se ven en Roblox y no siempre en una foto."""
    malas = []; total = 0
    for p in f.piezas:
        n = p.triangulos(); total += n
        if n > 20000: malas.append(f'{p.nombre}: {n} triángulos, el máximo por malla es 20000')
        for pts, _ in p.caras:
            if np.linalg.norm(sum(np.cross(pts[k] - pts[0], pts[k + 1] - pts[0]) for k in range(1, len(pts) - 1))) < 1e-7: malas.append(f'{p.nombre}: cara sin área'); break
    return total, malas

def a_roblox(f, meta, salida):
    """Datos para levantar la pieza en Studio sin subir nada: vértices sueltos, caras planas y textura."""
    e = meta.get('escala', .4); usada = f.lienzo.y + f.lienzo.fila; alto = 2 ** math.ceil(math.log2(usada)); img = f.lienzo.img[:alto]
    paleta, ind = np.unique(img.reshape(-1, 3), axis=0, return_inverse=True); assert len(paleta) <= 65536
    d = {'nombre': meta['nombre'], 'ancho': f.lienzo.n, 'alto': alto, 'paleta': base64.b64encode(paleta.tobytes()).decode(), 'bytes': 1 if len(paleta) <= 256 else 2, 'piezas': []}
    for p in f.piezas:
        piv = f.curvar(p.pivote) if p.curva else p.pivote; b = bytearray(); n = 0
        for pts, uv in p.caras:
            for k in range(1, len(pts) - 1):
                for q in (0, k, k + 1): b += struct.pack('<5f', *((pts[q] - piv) * e), uv[q][0] / f.lienzo.n, uv[q][1] / alto)
                n += 1
        d['piezas'].append({'nombre': p.nombre, 'pivote': [round(float(x) * e, 5) for x in piv], 'triangulos': n, 'datos': base64.b64encode(bytes(b)).decode()})
    d['pixeles'] = base64.b64encode(ind.astype(np.uint8 if d['bytes'] == 1 else '<u2').tobytes()).decode()
    mod = Path(salida) / 'studio'; mod.mkdir(exist_ok=True)
    for v in mod.glob('*.lua*'): v.unlink()
    def parte(nombre, txt): # un ModuleScript no pasa de 200 000 caracteres
        l = [txt[i:i + 150000] for i in range(0, len(txt), 150000)]
        for i, s in enumerate(l): (mod / f'{nombre}_{i + 1}.luau').write_text(f'return "{s}"\n', encoding='utf8', newline='\n')
        return len(l)
    lua = [f'return {{ nombre = "{d["nombre"]}", ancho = {d["ancho"]}, alto = {alto}, bytes = {d["bytes"]}, paleta = "{d["paleta"]}", pixeles = {parte("pixeles", d["pixeles"])}, piezas = {{']
    for q in d['piezas']: lua.append(f'\t{{ nombre = "{q["nombre"]}", triangulos = {q["triangulos"]}, pivote = Vector3.new({", ".join(map(str, q["pivote"]))}), partes = {parte(q["nombre"], q["datos"])} }},')
    (mod / 'Ficha.luau').write_text('\n'.join(lua) + '\n} }\n', encoding='utf8', newline='\n')
    grande = img.repeat(meta.get('ampliar', 2), 0).repeat(meta.get('ampliar', 2), 1); png(Path(salida) / 'textura.png', grande)

def escena(f, meta, salida, fotos=True):
    import bpy
    from mathutils import Vector
    bpy.ops.wm.read_homefile(use_empty=True, load_ui=False); sc = bpy.context.scene; e = meta.get('escala', .4)
    img = bpy.data.images.load(str(Path(salida) / 'textura.png')); img.pack(); alto = img.size[1] / meta.get('ampliar', 2); N = f.lienzo.n
    mat = bpy.data.materials.new('Bloques'); mat.use_nodes = True; nt = mat.node_tree; bs = next(q for q in nt.nodes if q.type == 'BSDF_PRINCIPLED'); tx = nt.nodes.new('ShaderNodeTexImage'); tx.image = img; tx.interpolation = 'Closest'
    nt.links.new(tx.outputs[0], bs.inputs['Base Color']); bs.inputs['Roughness'].default_value = .75; bs.inputs['Specular IOR Level'].default_value = .15
    B = lambda v: (v[0], -v[2], v[1]); obs = []
    for p in f.piezas:
        piv = f.curvar(p.pivote) if p.curva else p.pivote; vs, fs, uvs = [], [], []
        for pts, uv in p.caras: fs.append(range(len(vs), len(vs) + len(pts))); vs += [B((q - piv) * e) for q in pts]; uvs += [(u / N, 1 - v / alto) for u, v in uv]
        me = bpy.data.meshes.new(p.nombre); me.from_pydata(vs, [], [list(x) for x in fs]); l = me.uv_layers.new(name='UV')
        for i, u in enumerate(uvs): l.data[i].uv = u
        me.materials.append(mat); o = bpy.data.objects.new(p.nombre, me); o.location = B(piv * e); sc.collection.objects.link(o); obs.append(o)
    bpy.context.view_layer.update()
    bpy.ops.export_scene.gltf(filepath=str(Path(salida) / (meta['nombre'] + '.glb')), export_format='GLB', export_yup=True)
    if not fotos: return
    sc.render.engine = 'CYCLES'; sc.cycles.samples = 24; sc.cycles.use_denoising = True; sc.view_settings.view_transform = 'Standard'
    try:
        pr = bpy.context.preferences.addons['cycles'].preferences
        for t in ('OPTIX', 'CUDA', 'HIP'):
            try: pr.compute_device_type = t
            except TypeError: continue
            pr.get_devices(); [setattr(d, 'use', True) for d in pr.devices]
            if any(d.type == t for d in pr.devices): sc.cycles.device = 'GPU'; break
    except Exception: pass
    w = bpy.data.worlds.new('Noche'); sc.world = w; w.use_nodes = True; bg = next(q for q in w.node_tree.nodes if q.type == 'BACKGROUND'); r, g, b = (int(meta.get('fondo', '14202a')[i:i + 2], 16) / 255 for i in (0, 2, 4))
    lp = w.node_tree.nodes.new('ShaderNodeLightPath'); mx = w.node_tree.nodes.new('ShaderNodeMix'); mx.data_type = 'RGBA'; w.node_tree.links.new(lp.outputs['Is Camera Ray'], mx.inputs['Factor']); mx.inputs['A'].default_value = (.44, .42, .56, 1); mx.inputs['B'].default_value = (r ** 2.2, g ** 2.2, b ** 2.2, 1); w.node_tree.links.new(mx.outputs['Result'], bg.inputs['Color'])
    cam = bpy.data.objects.new('Camara', bpy.data.cameras.new('Camara')); sc.collection.objects.link(cam); sc.camera = cam; cam.data.type = 'ORTHO'
    sol = bpy.data.objects.new('Sol', bpy.data.lights.new('Sol', 'SUN')); sc.collection.objects.link(sol); sol.data.energy = 2.9; sol.data.angle = .05; sol.data.color = (1, .96, .9)
    from mathutils import Matrix
    sc.render.resolution_x, sc.render.resolution_y = meta.get('foto', (900, 900)); hechas = []
    for nombre, (mira, desde, alto_v, giro) in meta['vistas'].items():
        # `desde` es la dirección hacia la cámara; `giro` inclina el encuadre; `alto_v` es lo que cabe a lo alto, en unidades del modelo
        d = Vector(B(unit(V(*desde)))); m = Vector(B(f.curvar(V(*mira)) * e)); z = d; x = Vector((0, 0, 1)).cross(z); x = x.normalized() if x.length > .01 else Vector((1, 0, 0)); y = z.cross(x)
        R = Matrix((x, y, z)).transposed().to_4x4() @ Matrix.Rotation(math.radians(giro), 4, 'Z'); cam.matrix_world = Matrix.Translation(m + d * 30) @ R; cam.data.ortho_scale = alto_v * e * max(1, sc.render.resolution_x / sc.render.resolution_y); cam.data.clip_end = 100
        L = R @ Vector((-.5, .74, .62)); sol.matrix_world = L.to_track_quat('Z', 'Y').to_matrix().to_4x4()
        ruta = Path(salida) / 'fotos' / f'{nombre}.png'; sc.render.filepath = str(ruta); bpy.ops.render.render(write_still=True); hechas.append(ruta)
    ims = []
    for r in hechas:
        im = bpy.data.images.load(str(r)); a = np.array(im.pixels[:]).reshape(im.size[1], im.size[0], 4)[::-1, :, :3]; ims.append((a * 255).round().astype(np.uint8))
    c = 2 if len(ims) <= 4 else 3; ims += [np.zeros_like(ims[0])] * (-len(ims) % c); png(Path(salida) / 'fotos' / 'hoja.png', np.vstack([np.hstack(ims[i:i + c]) for i in range(0, len(ims), c)]))

def main():
    a = sys.argv[sys.argv.index('--') + 1:]; sal = Path(a[1]).resolve(); (sal / 'fotos').mkdir(parents=True, exist_ok=True)
    sys.modules['forja'] = sys.modules[__name__]
    m = runpy.run_path(a[0]); meta = m['META']; f = Forja(meta); m['construir'](f)
    for v in (sal / 'fotos').glob('*.png'): v.unlink()
    total, malas = revisar(f, meta)
    for p in f.piezas: print(f'  {p.nombre}: {p.triangulos()} triángulos')
    print(f'TOTAL {total} triángulos · textura usada hasta la fila {f.lienzo.y + f.lienzo.fila} de {f.lienzo.n}')
    if malas: print('ERRORES\n  ' + '\n  '.join(malas)); sys.exit(1)
    a_roblox(f, meta, sal); escena(f, meta, sal, '--sin-fotos' not in a); print('LISTO', sal)

if __name__ == '__main__': main()
