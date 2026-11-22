"""Genera los recursos visuales base de la app (Guía 13 - Ejercicio 2).

Salidas en assets/icon/:
  icon.png             1024x1024, fondo opaco (App Store exige SIN transparencia)
  icon_foreground.png  1024x1024, transparente, dibujo dentro de la zona segura
                       (66% central) para el ícono adaptativo de Android
  splash.png           512x512, transparente, logo para flutter_native_splash
  feature_graphic.png  1024x500, gráfico de funciones para Google Play

Uso:  python tool/generar_icono.py
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

AZUL = (31, 58, 104, 255)      # #1F3A68 color de marca
BLANCO = (255, 255, 255, 255)
VERDE = (76, 175, 80, 255)
SALIDA = Path(__file__).resolve().parent.parent / "assets" / "icon"


def dibujar_logo(img: Image.Image, cx: int, cy: int, tam: int) -> None:
    """Portapapeles blanco con tres líneas y un check verde."""
    d = ImageDraw.Draw(img)
    w, h = int(tam * 0.70), int(tam * 0.86)
    x0, y0 = cx - w // 2, cy - h // 2
    r = int(tam * 0.08)
    d.rounded_rectangle([x0, y0, x0 + w, y0 + h], radius=r, fill=BLANCO)
    # pinza superior
    pw, ph = int(w * 0.45), int(tam * 0.10)
    d.rounded_rectangle([cx - pw // 2, y0 - ph // 2, cx + pw // 2, y0 + ph // 2],
                        radius=ph // 3, fill=AZUL, outline=BLANCO,
                        width=max(2, tam // 60))
    # líneas
    grosor = max(4, tam // 22)
    for i in range(3):
        ly = y0 + int(h * (0.30 + i * 0.20))
        d.rounded_rectangle([x0 + int(w * 0.36), ly - grosor // 2,
                             x0 + int(w * 0.85), ly + grosor // 2],
                            radius=grosor // 2, fill=AZUL)
        # casillas
        bx = x0 + int(w * 0.13)
        bs = int(tam * 0.10)
        d.rounded_rectangle([bx, ly - bs // 2, bx + bs, ly + bs // 2],
                            radius=bs // 5, outline=AZUL,
                            width=max(2, tam // 70))
    # check verde en la primera casilla
    ly = y0 + int(h * 0.30)
    bx = x0 + int(w * 0.13)
    bs = int(tam * 0.10)
    d.line([(bx + bs * 0.15, ly), (bx + bs * 0.45, ly + bs * 0.35),
            (bx + bs * 1.05, ly - bs * 0.55)],
           fill=VERDE, width=max(4, tam // 30), joint="curve")


def main() -> None:
    SALIDA.mkdir(parents=True, exist_ok=True)

    # 1. Ícono principal (opaco, sin transparencia)
    icon = Image.new("RGBA", (1024, 1024), AZUL)
    dibujar_logo(icon, 512, 530, 700)
    icon.convert("RGB").save(SALIDA / "icon.png")

    # 2. Foreground adaptativo (logo en zona segura ~66%)
    fg = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    dibujar_logo(fg, 512, 525, 520)
    fg.save(SALIDA / "icon_foreground.png")

    # 3. Logo del splash
    sp = Image.new("RGBA", (512, 512), (0, 0, 0, 0))
    dibujar_logo(sp, 256, 262, 400)
    sp.save(SALIDA / "splash.png")

    # 4. Feature graphic Play Store 1024x500
    fgph = Image.new("RGBA", (1024, 500), AZUL)
    dibujar_logo(fgph, 230, 255, 330)
    d = ImageDraw.Draw(fgph)
    try:
        titulo = ImageFont.truetype("arialbd.ttf", 84)
        sub = ImageFont.truetype("arial.ttf", 38)
    except OSError:
        titulo = sub = ImageFont.load_default()
    d.text((430, 165), "Pendientes", font=titulo, fill=BLANCO)
    d.text((432, 275), "Tus tareas, simples y privadas", font=sub,
           fill=(220, 228, 240, 255))
    fgph.convert("RGB").save(SALIDA / "feature_graphic.png")

    for f in sorted(SALIDA.iterdir()):
        with Image.open(f) as im:
            print(f"{f.name:22s} {im.size} {im.mode}")


if __name__ == "__main__":
    main()
