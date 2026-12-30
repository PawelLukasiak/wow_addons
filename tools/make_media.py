"""Generates small TGA textures used by RaidCompass (run from repo root)."""
import math, struct

def write_tga(path, size, pixel_fn):
    header = struct.pack('<BBBHHBHHHHBB', 0, 0, 2, 0, 0, 0, 0, 0, size, size, 32, 8 | 0x20)
    data = bytearray()
    for y in range(size):
        for x in range(size):
            r, g, b, a = pixel_fn(x + 0.5, y + 0.5, size)
            data += bytes((b, g, r, a))
    with open(path, 'wb') as f:
        f.write(header + bytes(data))

def clamp(v):
    return max(0, min(255, int(round(v))))

def dot(x, y, s):
    c = s / 2
    d = math.hypot(x - c, y - c) / c  # 0 centre .. 1 edge
    if d > 1.0:
        return 0, 0, 0, 0
    edge = clamp((1.0 - d) / 0.08 * 255)
    if d > 0.72:  # dark outline
        return 0, 0, 0, min(edge, 230)
    return 255, 255, 255, 255

def ring(x, y, s):
    c = s / 2
    d = math.hypot(x - c, y - c) / c
    if 0.70 <= d <= 0.95:
        a = min(1.0, (d - 0.70) / 0.06, (0.95 - d) / 0.06)
        return 255, 255, 255, clamp(a * 255)
    return 0, 0, 0, 0

def floor(x, y, s):  # plain disc: overlapping ones merge into corridors
    c = s / 2
    d = math.hypot(x - c, y - c) / c
    return 255, 255, 255, clamp((1.0 - d) / 0.08 * 255)

write_tga('RaidCompass/Media/dot.tga', 32, dot)
write_tga('RaidCompass/Media/floor.tga', 32, floor)
write_tga('RaidCompass/Media/ring.tga', 64, ring)
print('ok')
