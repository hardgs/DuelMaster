#!/usr/bin/env python3
"""Generates a proper default avatar PNG (dark obsidian disc + gold duelist silhouette)."""
from PIL import Image, ImageDraw

S = 256
img = Image.new("RGBA", (S, S), (0, 0, 0, 0))
d = ImageDraw.Draw(img)

# background disc
d.ellipse([0, 0, S, S], fill=(21, 28, 48, 255))
d.ellipse([0, 0, S, S], outline=(196, 154, 64, 255), width=8)

# subtle inner glow
for r in range(110, 20, -6):
    a = int(4 + (110 - r) * 0.08)
    d.ellipse([S/2 - r, S/2 - r + 8, S/2 + r, S/2 + r + 8], fill=(242, 197, 61, a // 4))

fg = (232, 197, 110, 255)
# head
d.ellipse([S/2 - 42, 62, S/2 + 42, 146], fill=fg)
# shoulders / body arc
d.pieslice([S/2 - 88, 128, S/2 + 88, 312], 180, 360, fill=fg)

img.save("/home/z/my-project/dm/public/assets/avatars/default.png")
print("default.png written", img.size)
