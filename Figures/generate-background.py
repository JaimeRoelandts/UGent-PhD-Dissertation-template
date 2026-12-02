#!/usr/bin/env python3
"""Generate the placeholder cover background (Mandelbrot zoom, 2560x1121).

Usage: python3 scripts/generate_background.py
Output: Figures/Background.png
Requires: numpy, pillow
Licence: MIT (code), CC0 (generated image)
"""

import numpy as np
from PIL import Image

W, H   = 2560, 1121     # final size
SS     = 2              # supersampling factor (1 = off, 3 = very smooth but slow/memory hungry)
MAXIT  = 1500
BAIL   = 1e3            # large bailout => smoother colouring

# Zoom region (Seahorse Valley). Change centre/width to explore.
cx, cy = -0.743643887037151, 0.131825904205330
width  = 0.004
height = width * H / W

w, h = W * SS, H * SS
x = np.linspace(cx - width / 2,  cx + width / 2,  w)
y = np.linspace(cy - height / 2, cy + height / 2, h)
c = x[None, :] + 1j * y[:, None]

z     = np.zeros_like(c)
alive = np.ones(c.shape, bool)
mu    = np.zeros(c.shape)

for i in range(MAXIT):
    z[alive] = z[alive] ** 2 + c[alive]
    esc = alive & (np.abs(z) > BAIL)
    mu[esc] = i + 1 - np.log2(np.log(np.abs(z[esc])))   # smooth iteration count
    alive &= ~esc

# Cosine palette (Inigo Quilez): colour = a + b*cos(2*pi*(c*t + d))
def palette(t):
    a = np.array([0.45, 0.50, 0.60])
    b = np.array([0.45, 0.40, 0.40])
    cc = np.array([1.0, 1.0, 1.0])
    d = np.array([0.55, 0.65, 0.80])   # shifts the hues towards blue/teal
    return a + b * np.cos(2 * np.pi * (cc * t[..., None] + d))

t   = np.log1p(mu) * 0.9               # log scaling spreads colours over the filaments
rgb = palette(t)
rgb[alive] = [0.02, 0.04, 0.10]        # interior: very dark navy

# Downsample in float (no intermediate 8-bit rounding)
rgb = rgb.reshape(H, SS, W, SS, 3).mean(axis=(1, 3))

# Soft vignette for depth
yy, xx = np.mgrid[0:H, 0:W]
r = np.hypot((xx - W / 2) / (W / 2), (yy - H / 2) / (H / 2))
rgb *= (1.0 - 0.25 * np.clip(r - 0.4, 0, 1) ** 2)[..., None]

# Triangular-noise dithering, then quantise to 8 bits
rng = np.random.default_rng(1)
noise = rng.random(rgb.shape) + rng.random(rgb.shape) - 1.0
out = np.clip(rgb * 255 + noise, 0, 255).round().astype(np.uint8)

Image.fromarray(out).save("Background.png", dpi=(300, 300))

