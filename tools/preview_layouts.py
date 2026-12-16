#!/usr/bin/env python3
"""Render RaidCompass schematic layouts to PNG files for a quick visual check.

Usage (repo root): lua tools/dump_layouts.lua [extra.lua ...] | python3 tools/preview_layouts.py OUTDIR
"""
import sys, os
from PIL import Image, ImageDraw

W, H = 900, 600
out = sys.argv[1] if len(sys.argv) > 1 else "layout_preview"
os.makedirs(out, exist_ok=True)

insts, cur = [], None
for line in sys.stdin:
    f = line.rstrip("\n").split("\t")
    if f[0] == "INST":
        cur = {"key": f[1], "name": f[2], "nodes": {}, "paths": [], "labels": []}
        insts.append(cur)
    elif f[0] == "NODE":
        cur["nodes"][f[1]] = dict(x=float(f[2]), y=float(f[3]), kind=f[4], boss=f[5], label=f[6])
    elif f[0] == "PATH":
        cur["paths"].append(f[1:])
    elif f[0] == "LABEL":
        cur["labels"].append((float(f[1]), float(f[2]), f[3]))

COL = {"entrance": (60, 230, 80), "stairs": (100, 180, 255), "portal": (200, 100, 255)}
for inst in insts:
    img = Image.new("RGB", (W, H), (40, 31, 20))
    d = ImageDraw.Draw(img)
    P = lambda n: (n["x"] * W, n["y"] * H)
    for path in inst["paths"]:
        pts = [P(inst["nodes"][i]) for i in path if i in inst["nodes"]]
        d.line(pts, fill=(215, 185, 115), width=3)
    for x, y, t in inst["labels"]:
        d.text((x * W, y * H), t, fill=(190, 160, 100), anchor="mm")
    for nid, n in inst["nodes"].items():
        x, y = P(n)
        if n["boss"]:
            d.ellipse((x - 8, y - 8, x + 8, y + 8), fill=(230, 40, 25))
            d.text((x + 11, y), n["boss"], fill=(255, 255, 255), anchor="lm")
        elif n["kind"]:
            c = COL.get(n["kind"], (255, 255, 255))
            d.ellipse((x - 7, y - 7, x + 7, y + 7), outline=c, width=3)
            d.text((x, y + 10), n["label"] or n["kind"], fill=c, anchor="mt")
    d.text((8, 8), inst["name"], fill=(255, 210, 0))
    img.save(os.path.join(out, inst["key"] + ".png"))
print(f"{len(insts)} layouts rendered to {out}")
