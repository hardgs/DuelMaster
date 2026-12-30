#!/usr/bin/env python3
"""Generates a Yu-Gi-Oh-style card back at /home/z/my-project/dm/public/assets/cards/back.png
Dark bronze/obsidian with a gold millennium-style emblem and diagonal shimmer."""
from PIL import Image, ImageDraw
import math

W, H = 421, 614  # classic card aspect (~59:86)
img = Image.new("RGBA", (W, H), (0, 0, 0, 0))
d = ImageDraw.Draw(img)

# base card with rounded corners
R = 22
d.rounded_rectangle([0, 0, W - 1, H - 1], radius=R, fill=(24, 20, 14, 255))

# outer gold frame
frame = (196, 154, 64)
frame_hi = (244, 208, 110)
frame_lo = (120, 88, 30)
d.rounded_rectangle([3, 3, W - 4, H - 4], radius=R - 3, outline=frame_lo, width=6)
d.rounded_rectangle([7, 7, W - 8, H - 8], radius=R - 6, outline=frame, width=5)
d.rounded_rectangle([11, 11, W - 12, H - 12], radius=R - 10, outline=frame_hi, width=2)

# inner panel: deep brown/obsidian
d.rounded_rectangle([20, 20, W - 21, H - 21], radius=R - 14, fill=(38, 30, 20, 255))

# diagonal shimmer bands (subtle)
for i, off in enumerate(range(-H, W + H, 56)):
    color = (46, 37, 26, 255) if i % 2 == 0 else (34, 27, 19, 255)
    d.polygon([(off, 20), (off + 26, 20), (off + 26 + H, H - 20), (off + H, H - 20)], fill=color)

# re-clip shimmer inside the panel by re-drawing panel border
d.rounded_rectangle([20, 20, W - 21, H - 21], radius=R - 14, outline=frame, width=3)

# center emblem: eye + pyramid (millennium style)
cx, cy = W // 2, H // 2 - 10

# glow
for r in range(150, 20, -6):
    a = int(10 + (150 - r) * 0.12)
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=(196, 154, 64, a // 3))

# pyramid
pyr = [(cx, cy - 105), (cx - 92, cy + 70), (cx + 92, cy + 70)]
d.polygon(pyr, fill=(52, 42, 26, 255), outline=frame, width=4)
d.line([cx, cy - 105, cx, cy + 70], fill=frame_lo, width=3)
d.line([cx, cy - 105, cx - 92, cy + 70], fill=frame_lo, width=2)
d.line([cx, cy - 105, cx + 92, cy + 70], fill=frame_lo, width=2)

# eye
eye_w, eye_h = 108, 58
d.ellipse([cx - eye_w // 2, cy - eye_h // 2 - 6, cx + eye_w // 2, cy + eye_h // 2 - 6],
          fill=(226, 186, 96, 255), outline=frame_hi, width=4)
# pupil
d.ellipse([cx - 20, cy - 30, cx + 20, cy + 12], fill=(28, 20, 8, 255))
# vertical slit
d.line([cx, cy - 26, cx, cy + 8], fill=(10, 8, 4, 255), width=5)
# brow
d.arc([cx - 74, cy - 76, cx + 74, cy + 16], 200, 340, fill=frame_hi, width=6)

# corner ornaments
for ox, oy in ((36, 36), (W - 36, 36), (36, H - 36), (W - 36, H - 36)):
    d.ellipse([ox - 10, oy - 10, ox + 10, oy + 10], outline=frame_hi, width=3)
    d.ellipse([ox - 4, oy - 4, ox + 4, oy + 4], fill=frame)

# bottom label plate
d.rounded_rectangle([W // 2 - 90, H - 84, W // 2 + 90, H - 44], radius=10,
                    fill=(20, 16, 10, 255), outline=frame, width=2)

img.save("/home/z/my-project/dm/public/assets/cards/back.png")
print("back.png written", img.size)
