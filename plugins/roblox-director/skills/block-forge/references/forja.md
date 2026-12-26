# Usar la forja

Requiere Blender 4.2 o superior. La Katana Jade se generó con 5.2.

```
blender -b --python scripts/forja.py -- modelo.py salida
```

Añade `--sin-fotos` para generar solo los archivos.

## El modelo

`modelo.py` define `META` y `construir(f)`. El eje Y recorre el objeto a lo largo, X es el ancho y Z el grosor.

| Campo de `META` | Uso |
| --- | --- |
| `nombre` | Nombre del modelo y del archivo |
| `rampas` | Siete tonos por material |
| `texel` | Texeles por unidad. Valor normal 20 |
| `textura` | Lado de la textura. Valor normal 512 |
| `ampliar` | Aumento de `textura.png` para que Roblox no la difumine |
| `escala` | Studs por unidad del modelo |
| `curva` | Curvatura general. Cero para objetos rectos |
| `vistas` | Punto que mira, dirección de la cámara, alto visible y giro |

## Lo que entrega

| Archivo | Uso |
| --- | --- |
| `fotos/hoja.png` | Todas las vistas juntas para revisar |
| `<nombre>.glb` | Modelo final, con una malla por pieza y la textura incluida |
| `textura.png` | La textura única |
| `studio/` | Datos para verlo en Studio sin subirlo |

La forja se detiene si una cara no tiene área, si una malla pasa de 20 000 triángulos o si la textura se llena.
