"""生成开机动画预览 GIF，并提取标志主色"""
import io
import os
import zipfile
from collections import Counter

from PIL import Image

ROOT = os.path.dirname(os.path.abspath(__file__))
src = Image.open(os.path.join(ROOT, "boot_logo.png")).convert("RGB")

# 取标志的主色
small = src.resize((160, 160))
px = [p for p in list(small.getdata()) if sum(p) > 90]
c = Counter(px).most_common(6)
print("主色:", ["#%02X%02X%02X" % p for p, _ in c])

# 开机动画预览 GIF
frames = []
zpath = os.path.join(ROOT, "..", "aosp", "vendor", "quiddre", "branding", "bootanimation", "bootanimation.zip")
with zipfile.ZipFile(zpath) as zf:
    names = sorted(n for n in zf.namelist() if n.endswith(".png"))
    for n in names:
        im = Image.open(io.BytesIO(zf.read(n))).convert("RGB").resize((270, 585), Image.LANCZOS)
        frames.append(im)
frames += [frames[-1]] * 8
gif = os.path.join(ROOT, "boot_preview.gif")
frames[0].save(gif, save_all=True, append_images=frames[1:], duration=33, loop=0, optimize=True)
print("boot_preview.gif", round(os.path.getsize(gif) / 1024), "KB")
