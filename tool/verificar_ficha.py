"""Verifica límites de caracteres de la ficha (docs/EJ4_ficha_tiendas.md)
y genera los recursos gráficos con el tamaño exacto que pide cada tienda.

Uso: python tool/verificar_ficha.py
"""
import re
from pathlib import Path

from PIL import Image

RAIZ = Path(__file__).resolve().parent.parent
FICHA = (RAIZ / "docs" / "EJ4_ficha_tiendas.md").read_text(encoding="utf-8")

# (sección, título del campo, límite)
CAMPOS = [
    ("A.", "Nombre de la app", 30),
    ("A.", "Descripción breve", 80),
    ("A.", "Descripción completa", 4000),
    ("B.", "Nombre", 30),
    ("B.", "Subtítulo", 30),
    ("B.", "Texto promocional", 170),
    ("B.", "Palabras clave", 100),
]


def bloque(seccion: str, titulo: str) -> str:
    parte = FICHA[FICHA.index(f"## {seccion}"):]
    m = re.search(rf"### {re.escape(titulo)}[^\n]*\n```\n(.*?)\n```", parte, re.S)
    if not m:
        raise SystemExit(f"No se encontró el campo {titulo}")
    return m.group(1)


ok = True
print(f"{'Campo':38s} {'Largo':>6s} {'Límite':>7s}")
for seccion, titulo, limite in CAMPOS:
    texto = bloque(seccion, titulo)
    largo = len(texto)
    estado = "OK" if largo <= limite else "EXCEDE"
    ok &= largo <= limite
    tienda = "Play" if seccion == "A." else "App Store"
    print(f"{tienda + ' · ' + titulo:38s} {largo:6d} {limite:7d}  {estado}")

kw = bloque("B.", "Palabras clave").split(",")
assert len(kw) == len(set(kw)), "Palabras clave repetidas"

# Recursos gráficos para las tiendas
salida = RAIZ / "store"
salida.mkdir(exist_ok=True)
icono = Image.open(RAIZ / "assets/icon/icon.png").convert("RGB")
icono.resize((512, 512), Image.LANCZOS).save(salida / "play_icon_512.png")
icono.save(salida / "appstore_icon_1024.png")
Image.open(RAIZ / "assets/icon/feature_graphic.png").save(
    salida / "play_feature_graphic_1024x500.png")
for f in sorted(salida.glob("*.png")):
    with Image.open(f) as im:
        print(f"store/{f.name:34s} {im.size} {im.mode}")

raise SystemExit(0 if ok else 1)
