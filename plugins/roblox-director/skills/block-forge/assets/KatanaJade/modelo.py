"""Katana Jade. Acero frío, un dragón pequeño que sube por la hoja y todo inclinado hacia el jade."""
import math
import numpy as np
from forja import V, unit, lerp, hold, smooth, azar, mancha, liso, plano, marco, pon, TAU

META = dict(
    nombre='KatanaJade', texel=20, textura=512, ampliar=2, escala=.4, curva=.0068, fondo='0f1c22',
    rampas=dict( # de oscuro a claro; el matiz cambia por el camino
        acero='141a2e 2a3a55 48647f 7296a8 a3c4c8 d6ebe4 fbfff6',
        jade='08222e 0d4048 12665c 1f9670 4cc684 9ceb9f e6ffd0',
        vientre='4a2a24 7d4b30 b27a40 dcab5a f3d384 fdeeb6 fffbe6',
        oro='2e1520 5e2c25 96522a cc8433 f0b84d ffe08a fff8d6',
        hierro='0c1220 151f30 213245 36505f 55757f 86a5a6 c4dad2',
        seda='071a26 0b2c3a 11444f 1c6267 338482 62ab9e a5d6bf',
        piel='4a3f52 7b6d78 ab9c9a d3c6b4 efe4cc fbf5e4 ffffff',
        coral='3a0c22 6e1730 ab2c3a dd4c43 f87d5a ffb288 ffe3c4',
    ),
    foto=(900, 900),
    vistas={ # mira, desde, alto que cabe, giro del encuadre
        'frente': ((0, 3.3, 0), (0, 0, 1), 13.6, 45), 'atras': ((0, 3.3, 0), (0, 0, -1), 13.6, -45),
        'cabeza': ((0, 7, 0), (-.35, .15, 1), 3.4, 20), 'guarda': ((0, .1, 0), (.5, .75, 1), 3.4, 20),
        'puno': ((0, -2, 0), (-.4, .05, 1), 4.2, 20), 'canto': ((0, 3.3, 0), (1, .1, .15), 13.6, 45),
    })

PUNTA, POMO, MEDIO = 10.9, -3.1, .36
FILO = [(0, -MEDIO), (7.4, -MEDIO), (9.1, -.27), (9.9, -.17), (10.5, -.02), (PUNTA, .15), (PUNTA + .34, MEDIO - .015)]
def filo(s):
    i = 0
    while i < len(FILO) - 2 and s > FILO[i + 1][0]: i += 1
    a, b = FILO[i], FILO[i + 1]; return lerp(a[1], b[1], hold((s - a[0]) / (b[0] - a[0])))

def hoja(f):
    p = f.pieza('Hoja'); T = f.TEXEL; cima = PUNTA + .34
    def acero(i, j, w, h, _):
        x = -MEDIO + (i + .5) / T; s = (h - j - .5) / T; punta = smooth(8.5, PUNTA, s)
        d = 0 if x < filo(s) else min(math.hypot(x - filo(s + k / T), k / T) for k in range(-6, 7)) * T
        raro = azar(i * 7 + 3, (j + i * 11) >> 3); largo = .06 if raro > .93 else -.05 if raro < .05 else mancha(i, j, 3) * .02
        base = lerp(-.1, .05, hold(s / 5)) + punta * .06
        ola = (4.4 + math.sin(s * 2.1) * 1.3) * (1 - punta * .45)
        if d < 1.05: return 'acero', 1 if azar(j >> 2, 5) > .72 else .92
        if d < 2.05: return 'jade', .86 + largo
        if abs(d - ola) < .62: return 'jade', .6 + largo # línea del temple
        if d < ola: return 'acero', .62 + base + largo * .6
        if d < ola + 1.3: return 'acero', .46 + base + largo * .5
        if .8 < s < 8.9:
            if i == 10: return 'acero', .08
            if i == 11: return 'acero', .62 + base
        if i >= w - 1: return 'acero', .22
        return 'acero', (.33 if i > 10 else .37) + base + largo
    x0, y0, w, h = f.lienzo.pinta(MEDIO * 2 * T, cima * T, acero); uv = lambda v: (x0 + (v[0] + MEDIO) / (MEDIO * 2) * w, y0 + (cima - v[1]) / cima * h)
    filas = [7.4 * k / 6 for k in range(7)] + [8.25] + [q[0] for q in FILO[2:]]
    def corte(s):
        e = filo(s); k = smooth(9, PUNTA + .3, s); fin = s > PUNTA + .1; b = MEDIO - .01 * k
        return dict(e=e, r=lerp(e, b, .52), b=b, tr=.006 if fin else lerp(.11, .055, k), tb=.006 if fin else lerp(.085, .04, k), te=.006)
    for s, u in zip(filas, filas[1:]):
        a, b = corte(s), corte(u)
        for z in (1, -1):
            for q, r, tq, tr in (('e', 'r', 'te', 'tr'), ('r', 'b', 'tr', 'tb')):
                l = [V(a[q], s, a[tq] * z), V(a[r], s, a[tr] * z), V(b[r], u, b[tr] * z), V(b[q], u, b[tq] * z)]
                p.poli(l, [uv(v) for v in l], V(l[0][0], (s + u) / 2, -z))
        p.cara(V(a['b'], s, a['tb']), V(a['b'], s, -a['tb']), V(b['b'], u, -b['tb']), V(b['b'], u, b['tb']), liso('acero', .34, borde=.1), 0, V(0, s, 0))
        p.cara(V(a['e'], s, -.006), V(a['e'], s, .006), V(b['e'], u, .006), V(b['e'], u, -.006), plano('acero', 1), 0, V(1, s, 0))
    # collar de oro que abraza la hoja
    lima = lambda i, j, w, h, c: ('oro', .88 if j == 0 else .42 if j == h - 1 else .5 if (i + j) % 6 == 0 else .62 + mancha(i, j, 5) * .05)
    def grabado(i, j, w, h, c):
        if c in (3, 7) and w > 8 and 1 < j < h - 2 and abs(i - (w - 1) / 2) + abs(j - (h - 1) / 2) * 1.4 < w * .3: return 'jade', .74 if abs(i - (w - 1) / 2) < 1.6 else .5
        return lima(i, j, w, h, c)
    p.torre([(.1, .47, .19), (.5, .46, .175)], .06, grabado); p.torre([(.5, .43, .15), (.6, .42, .145)], .05, plano('oro', .84))

def guarda(f):
    p = f.pieza('Guarda'); T = f.TEXEL; N = 24; R = 1.2
    def aro(k): # cuatro lóbulos partidos por muescas, hechos con rectas
        out = []
        for i in range(N):
            a = i / N * TAU + TAU / 48; m = abs(((a / TAU * 4) % 1) - .5) * 2; r = lerp(1.12, .86, m ** 2.2) - k; out.append((math.cos(a) * r, math.sin(a) * r * .94))
        return out
    fuera, dentro = aro(0), aro(.17)
    def cara(i, j, w, h, _): # olas de jade sobre hierro
        x, z = (i + .5) / T - R, (j + .5) / T - R; r = math.hypot(x, z / .94); m = abs(((math.atan2(z, x) / TAU * 4) % 1) - .5) * 2
        d = lerp(1.12, .86, m ** 2.2) - .17 - r # distancia al aro
        if .05 < d < .11: return 'jade', .8
        if .11 < d < .16: return 'jade', .45
        return 'hierro', .24 + mancha(i, j, 7) * .05
    mx, my, w, h = f.lienzo.pinta(R * 2 * T, R * 2 * T, cara); uv = lambda v: (mx + (v[0] + R) / (2 * R) * w, my + (v[2] + R) / (2 * R) * h); y = -.02
    banda = lambda i, j, w, h, _: ('oro', (.86, .66, .6, .42)[min(3, int(j / max(1, h - 1) * 3.01))] + (.08 if azar(i >> 1, j + 40) > .85 else 0))
    for s in (1, -1):
        o = [V(x, y + s * .13, z) for x, z in fuera]; i = [V(x, y + s * .13, z) for x, z in dentro]; b = [V(x, y + s * .06, z) for x, z in dentro]; lejos = V(0, y - s * 9, 0)
        for k in range(N):
            n = (k + 1) % N; p.cara(i[k], i[n], o[n], o[k], banda, 0, lejos); l = [V(0, y + s * .06, 0), b[k], b[n]]; p.poli(l, [uv(v) for v in l], lejos)
            m = (b[k] + b[n]) / 2; p.cara(b[k], b[n], i[n], i[k], plano('oro', .3), 0, m * V(2, 1, 2))
    for k in range(N):
        a, b = fuera[k], fuera[(k + 1) % N]; p.cara(V(a[0], y - .13, a[1]), V(b[0], y - .13, b[1]), V(b[0], y + .13, b[1]), V(a[0], y + .13, a[1]), liso('oro', .6, borde=.22, caida=.2, s=9 + k % 3), 0, V(0, y, 0))
    for yy, a, b, r, t in ((.09, .58, .34, 'oro', .68), (-.22, .56, .36, 'oro', .68)): p.torre([(yy, a, b), (yy + .07, a, b)], .12, liso(r, t, borde=.1))

def empunadura(f):
    p = f.pieza('Empunadura', (0, -1.6, 0)); arriba, pie, a, b = -.5, -2.75, .27, .2
    p.torre([(pie, a, b), (lerp(pie, arriba, .5), a * .92, b * .92), (arriba, a, b)], .08, lambda i, j, w, h, c: ('piel', .6 + (.1 if (i + j) % 2 else -.12) + mancha(i, j, 2) * .12), False)
    p.torre([(arriba - .02, .33, .25), (-.21, .345, .26)], .09, liso('hierro', .4, borde=.12, s=4))
    for y in (arriba - .03, -.27): p.torre([(y, .36, .28), (y + .07, .36, .28)], .095, liso('oro', .66, borde=.12))
    n = 6; paso = (arriba - pie) / n; inc = math.atan2(paso, a * 2 + .03)
    def cinta(s):
        def q(i, j, w, h, c):
            m = min(w, h); k = j if h <= w else i; return 'seda', (.36 if 1 < c < 4 else .54) + ((.18 if k == 0 else -.18 if k == m - 1 else 0) if m > 2 else 0) + (.08 if azar(i + s * 9, j + s * 5) > .88 else 0)
        return q
    for c in (1, -1):
        for k in range(n):
            y = pie + (k + .5) * paso; cruza = (1 if k % 2 else -1) * c
            for d in (1, -1): p.caja((a * 2 - .02) / math.cos(inc), .18, .06, cinta(k + 3 + d), pon(0, y, (b + (.055 if d == cruza else .015) + (k % 2) * .008) * c, 0, 0, inc * d))
    for x in (1, -1):
        for k in range(n + 1): p.caja(.1, .26 if k % n else .16, b * 2 + .11, cinta(k), pon(x * (a + .004), pie + k * paso + (.05 if k == 0 else -.05 if k == n else 0), 0))
    for k, c in ((4, 1), (2, -1)): # escama de jade engastada
        y, z = pie + k * paso, (b + .06) * c; p.caja(.26, .26, .07, liso('oro', .72), pon(0, y, z, 0, 0, TAU / 8)); p.caja(.15, .15, .13, liso('jade', .72, borde=.2), pon(0, y, z, 0, 0, TAU / 8))
    p.torre([(POMO - .02, .21, .15), (POMO + .12, .33, .25), (pie, .345, .265)], .1, liso('hierro', .38, borde=.12, s=6)); p.torre([(pie - .03, .36, .28), (pie + .05, .36, .28)], .095, liso('oro', .66, borde=.12))
    for x in (-.09, .09): p.caja(.05, .16, .07, liso('oro', .66), pon(x, POMO - .07, 0))
    p.caja(.23, .05, .07, liso('oro', .76), pon(0, POMO - .15, 0))

VUELTAS, BASE, CIMA = 2.25, 1.0, 6.5
def camino(t):
    a = -.25 * TAU + (t - 1) * VUELTAS * TAU + TAU / 2; k = smooth(0, .1, t); return V(math.cos(a) * (.42 + .16 * k), lerp(BASE, CIMA, t) + math.sin(t * 9) * .06, math.sin(a) * (.15 + .15 * smooth(0, .5, t)))
def dragon(f):
    p = f.pieza('Dragon', (0, 4, 0)); n = 60; aros = []; info = []
    for k in range(n + 1):
        t = k / n; c = camino(t); d = unit(camino(min(1, t + .004)) - camino(max(0, t - .004))); o = V(c[0], 0, c[2] * 1.7); o = unit(o - d * np.dot(o, d)); l = np.cross(d, o)
        g = lerp(.05, .235, smooth(0, .5, t)) * lerp(1, .82, smooth(.8, 1, t)); aros.append([c + l * g + o * g * .85, c - l * g + o * g * .85, c - l * g - o * g * .85, c + l * g - o * g * .85]); info.append((c, d, o, l, g))
    def piel(i, j, w, h, lado, k):
        if lado == 0: return 'jade', (.7 if j == 0 else .44 if j == h - 1 else .56) + (-.12 if i in (0, w - 1) else 0) + (.08 if azar(k, i) > .8 else 0) # lomo: una hilera de escamas por tramo
        if lado == 2: return 'jade', .22
        q = i / max(1, w - 1); q = q if lado == 1 else 1 - q # los costados bajan del lomo al vientre
        if q > .6: return 'vientre', .66 if j else .46
        return 'jade', .5 - q * .2 + (.1 if j == 0 else 0) + mancha(i + k * 7, j, 5) * .1
    p.tira(aros, piel)
    for k in range(5, n - 2, 2): # cresta
        c, d, o, l, g = info[k]; b = c + o * g * .8; p.vara(b, b + o * (.1 + g * .55) - d * .1, .02 + g * .2, .008, lambda i, j, w, h, q: ('coral', .72 - j / max(1, h) * .3), giro=TAU / 8)
    c, d, *_ , g = info[0] # cola de llama
    for s, z in ((.6, 0), (.42, .2), (.42, -.2)): e = unit(-d + V(0, -.1, z)); p.vara(c, c + e * s * .55, .035, .07, liso('coral', .55)); p.vara(c + e * s * .55, c + e * s, .07, .008, liso('coral', .75))
    for k, s in ((47, 1), (36, -1), (20, 1), (10, -1)): # patas que agarran la hoja
        c, d, o, l, g = info[k]; h = c + l * s * g * .7; m = h + l * s * .2 + o * .12; q = m - o * .3 + l * s * .04
        p.vara(h, m, .085, .065, liso('jade', .5)); p.vara(m, q, .07, .055, liso('jade', .6))
        for z in (-1, 0, 1): e = q + d * z * .06; p.vara(e, e - o * .1 + d * z * .06 - l * s * .06, .025, .006, plano('oro', .8))
    cabeza(f, info[-1])

def cabeza(f, fin):
    c, d, *_ = fin; F = unit(V(-.6, .12, 1)); U = unit(V(0, 1, 0) - F * F[1]); X = np.cross(U, F); K = 1.45; o = c + V(-.04, .3, .24)
    p = f.pieza('Cabeza', c); M = marco(o, X * K, U * K, F * K); L = lambda x, y, z: (M @ [x, y, z, 1])[:3]; en = lambda *a: M @ pon(*a); vara = lambda a, b, r, q, *z, **y: p.vara(a, b, r * K, q * K, *z, **y)
    p.vara(c - d * .12, L(0, -.02, -.05), .19, .25, liso('jade', .48))
    def craneo(i, j, w, h, c): return ('jade', (.74 if c == 4 else .56) + (.12 if j == 0 else -.1 if j == h - 1 else 0) + mancha(i, j, 21) * .1)
    p.caja(.5, .36, .44, craneo, en(0, .03, .0)); p.caja(.36, .17, .42, craneo, en(0, -.02, .4)) # cráneo y hocico
    p.caja(.3, .07, .36, lambda i, j, w, h, c: ('coral', .3), en(0, -.12, .36)); p.caja(.3, .08, .42, liso('vientre', .62), en(0, -.24, .33, .3)) # boca abierta y mandíbula
    p.caja(.12, .03, .3, plano('coral', .72), en(0, -.17, .4, .22))
    for s in (1, -1):
        p.caja(.09, .05, .12, liso('jade', .66), en(s * .1, .08, .53))
        ojo = lambda i, j, w, h, c, s=s: ('jade', 0) if c == 0 and i in ((1, 2) if s > 0 else (w - 3, w - 2)) and j else ('oro', 1 if j else .85)
        p.caja(.17, .15, .1, ojo, en(s * .165, .165, .215)); p.caja(.22, .06, .2, liso('oro', .7), en(s * .185, .265, .19, .15, 0, s * .32)) # ojo y ceja
        for z, k in ((.56, .1), (.44, .06), (.33, .06)): vara(L(s * .14, -.09, z), L(s * .14, -.09 - k, z), .024, .008, plano('piel', .9))
        vara(L(s * .13, -.2, .5), L(s * .13, -.11, .52), .022, .007, plano('piel', .9))
        a, b, e = L(s * .15, .18, -.05), L(s * .27, .42, -.26), L(s * .24, .74, -.34); vara(a, b, .062, .048, liso('oro', .56)); vara(b, e, .048, .012, liso('oro', .8)); vara(b, L(s * .42, .5, -.3), .034, .01, liso('oro', .72)) # cuernos
        vara(L(s * .24, .04, -.08), L(s * .5, .12, -.3), .075, .01, liso('jade', .66), plana=.5) # oreja
        q = [L(s * .17, -.02, .56), L(s * .32, -.12, .66), L(s * .46, -.22, .58), L(s * .58, -.2, .42)]
        for k in range(3): vara(q[k], q[k + 1], .02 - k * .005, .015 - k * .005, plano('vientre', .8 + k * .06)) # bigotes
        for k, (y, z, g) in enumerate(((-.1, -.12, .3), (.06, -.2, .38), (-.24, -.06, .24))): vara(L(s * .19, y, z), L(s * (.24 + g * .5), y - .06, z - g), .075, .01, liso('coral', .58 + k * .07), plana=.6) # melena
    for k in range(3): vara(L(0, .17, .08 - k * .13), L(0, .36 - k * .03, -.1 - k * .15), .06, .01, liso('coral', .74 - k * .06), giro=TAU / 8)
    vara(L(0, -.27, .42), L(0, -.45, .34), .055, .01, liso('coral', .66))

def borla(f):
    y0 = POMO - .15; p = f.pieza('Borla', (0, y0, 0), True); y = y0
    for k in range(5): p.caja(.08, .15, .08, lambda i, j, w, h, c, k=k: ('coral', .42 + ((i + j) % 2) * .16), pon(0, y - .07, 0, 0, .4 * k)); y -= .135
    p.torre([(y - .24, .1, .1), (y - .13, .16, .16), (y - .02, .1, .1)], .05, liso('jade', .7, borde=.2)); y -= .24
    p.torre([(y - .14, .15, .15), (y, .12, .12)], .04, liso('oro', .7)); y -= .13
    for a in range(3):
        for b in range(3):
            l = .62 + azar(a, b + 7) * .16; p.caja(.085, l, .085, lambda i, j, w, h, c, s=a * 3 + b: ('coral', .66 - j / h * .28 + mancha(i, j, s) * .2), pon((a - 1) * .088, y - l / 2, (b - 1) * .088, (1 - b) * .05, 0, (a - 1) * .05))

def construir(f): hoja(f); guarda(f); empunadura(f); dragon(f); borla(f)
