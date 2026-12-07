#!/usr/bin/env python3
"""从小邮蜂透明原图生成 App 品牌头像、iOS 图标和 Android 分层图标。"""

import json
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageOps

ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "assets"
RES = ROOT / "android/app/src/main/res"
CREAM = "#fff1cc"
LANCZOS = Image.Resampling.LANCZOS


def save_square(image, size, path):
    image.resize((size, size), LANCZOS).save(path, optimize=True)


def main():
    source_path = ROOT / "packages/beecount_business_ui/assets/post_bee/hello.png"
    with Image.open(source_path) as image:
        source = image.convert("RGBA")
    # 特写在小尺寸下仍能看清触角、眼睛和蓝领巾。自适应前景保留完整轮廓。
    portrait = source.crop((77, 11, 443, 377)).resize((1024, 1024), LANCZOS)
    launcher = Image.new("RGB", portrait.size, CREAM)
    launcher.paste(portrait, mask=portrait.getchannel("A"))
    mark = launcher.convert("RGBA")
    rounded = Image.new("L", mark.size)
    ImageDraw.Draw(rounded).rounded_rectangle((0, 0, 1023, 1023), radius=258, fill=255)
    mark.putalpha(rounded)
    for name, size in [("logo2.png", 800), ("logo_216.png", 216), ("logo_512.png", 512)]:
        save_square(mark, size, ASSETS / name)
    launcher.save(ASSETS / "icon/launcher_legacy.png", optimize=True)

    foreground = Image.new("RGBA", (1024, 1024))
    foreground.alpha_composite(source.resize((960, 960), LANCZOS), (32, 32))
    foreground.save(ASSETS / "icon/adaptive_foreground.png", optimize=True)
    # Android 按 alpha 单色着色。用人物实轮廓并镂空脸上的眼睛和笑纹。
    alpha = source.getchannel("A")
    face = (151, 126, 359, 262)
    details = ImageOps.grayscale(source.crop(face)).point(lambda v: max(0, min(255, (132 - v) * 7)))
    alpha.paste(ImageChops.subtract(alpha.crop(face), details), face[:2])
    mono = Image.new("RGBA", foreground.size)
    glyph = Image.new("RGBA", source.size, "black")
    glyph.putalpha(alpha)
    mono.alpha_composite(glyph.resize((960, 960), LANCZOS), (32, 32))
    mono.save(ASSETS / "icon/adaptive_monochrome.png", optimize=True)
    sample = Image.new("RGB", (512, 256))
    for index, (background, ink) in enumerate([("#e4e8fa", "#3d527e"), ("#35425c", "#d9e4ff")]):
        tile = Image.new("RGB", (256, 256), background)
        tile.paste(ink, (0, 0, 256, 256), mono.getchannel("A").resize(tile.size, LANCZOS))
        sample.paste(tile, (index * 256, 0))
    sample.save(ASSETS / "icon/preview_themed.png")
    for pattern, image in [("mipmap-*/ic_launcher.png", launcher),
                           ("drawable-*/ic_launcher_foreground.png", foreground),
                           ("drawable-*/ic_launcher_monochrome.png", mono)]:
        for path in RES.glob(pattern):
            with Image.open(path) as existing:
                size = existing.width
            save_square(image, size, path)
    ios = ROOT / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    for entry in json.loads((ios / "Contents.json").read_text())["images"]:
        if "filename" in entry:
            pixels = round(float(entry["size"].split("x")[0]) * int(entry["scale"][:-1]))
            save_square(launcher, pixels, ios / entry["filename"])


if __name__ == "__main__":
    main()
