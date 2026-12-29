"""Contact sheet of all variants, labelled with the change and render time."""
import os
from PIL import Image, ImageDraw, ImageFont
rows = [l.rstrip("\n").split("|") for l in open("variants.txt") if l.strip()]
W, H = 640, 360
font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 22)
sheet = Image.new("RGB", (W * 4, (H + 34) * ((len(rows) + 3) // 4)), "black")
d = ImageDraw.Draw(sheet)
for i, (name, sets) in enumerate(rows):
    x, y = (i % 4) * W, (i // 4) * (H + 34)
    png = f"out/{i:02d}.png"
    took = open(f"out/{i:02d}.txt").read().strip() if os.path.exists(f"out/{i:02d}.txt") else "?"
    if os.path.exists(png):
        sheet.paste(Image.open(png).convert("RGB").resize((W, H)), (x, y + 34))
    d.text((x + 8, y + 5), f"{name}  {sets}  ({took}s)", font=font, fill="white")
sheet.save("sheet.jpg", quality=90)
