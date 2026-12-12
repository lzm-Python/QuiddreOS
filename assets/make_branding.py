"""Quiddre Mobile OS 品牌资源生成：开机动画与默认壁纸"""
import io
import os
import zipfile

from PIL import Image, ImageEnhance, ImageFilter

ROOT = os.path.dirname(os.path.abspath(__file__))
PROJ = os.path.dirname(ROOT)
W, H = 1080, 2340
FPS = 30
FRAMES = 45

logo = Image.open(os.path.join(ROOT, "boot_logo.png")).convert("RGBA")
# 裁掉大片留白，只保留标志主体
bbox = logo.getbbox()
if bbox:
    logo = logo.crop(bbox)
logo.thumbnail((int(W * 0.46), int(H * 0.46)), Image.LANCZOS)

part = []
for i in range(FRAMES):
    t = i / (FRAMES - 1)
    # 缓出曲线，先快后慢
    e = 1 - (1 - t) ** 3
    scale = 0.86 + 0.14 * e
    alpha = min(1.0, e * 1.35)

    canvas = Image.new("RGB", (W, H), (0, 0, 0))
    fw = max(1, int(logo.width * scale))
    fh = max(1, int(logo.height * scale))
    mark = logo.resize((fw, fh), Image.LANCZOS)

    if alpha < 1.0:
        a = mark.split()[3].point(lambda v: int(v * alpha))
        mark.putalpha(a)

    # 冷光辉散
    glow = mark.filter(ImageFilter.GaussianBlur(radius=22))
    gl = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    gl.paste(glow, ((W - fw) // 2, (H - fh) // 2), glow)
    gl = ImageEnhance.Brightness(gl).enhance(0.55)
    canvas = Image.alpha_composite(canvas.convert("RGBA"), gl)

    layer = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    layer.paste(mark, ((W - fw) // 2, (H - fh) // 2), mark)
    canvas = Image.alpha_composite(canvas, layer).convert("RGB")

    part.append(canvas)

# 打包成 bootanimation.zip，必须用 STORED 不压缩
boot_dir = os.path.join(PROJ, "aosp", "vendor", "quiddre", "branding", "bootanimation")
os.makedirs(boot_dir, exist_ok=True)
out_zip = os.path.join(boot_dir, "bootanimation.zip")

with zipfile.ZipFile(out_zip, "w", zipfile.ZIP_STORED) as z:
    z.writestr("desc.txt", f"{W} {H} {FPS}\np 1 0 part0\n")
    for i, frame in enumerate(part):
        buf = io.BytesIO()
        frame.save(buf, format="PNG", optimize=True)
        z.writestr(f"part0/{i:04d}.png", buf.getvalue())

print("bootanimation.zip", round(os.path.getsize(out_zip) / 1024 / 1024, 1), "MB", len(part), "frames")

# 默认壁纸：1080x2340 webp，放进框架覆盖层
wp = Image.open(os.path.join(ROOT, "wallpaper_source.png")).convert("RGB")
wp = wp.resize((W, H), Image.LANCZOS)
wp_dir = os.path.join(
    PROJ, "aosp", "device", "quiddre", "quiddre_x86_64",
    "overlay", "frameworks", "base", "core", "res", "res", "drawable-nodpi",
)
os.makedirs(wp_dir, exist_ok=True)
wp_path = os.path.join(wp_dir, "default_wallpaper.webp")
wp.save(wp_path, format="WEBP", quality=92)
print("default_wallpaper.webp", round(os.path.getsize(wp_path) / 1024, 1), "KB")
