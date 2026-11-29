#!/usr/bin/env python3
"""
Hijra audio factory (V11).

Synthesises every sound of "On the road of the Hijrah" with real DSP (numpy/scipy):
  * 5 stereo ambience beds   (seamless loops, 44.1 kHz)
  * mono one-shots           (birds, owl, doves, goat bleat, cave drips, torch crackle)
  * 8 variants x 4 surfaces  of footsteps

and writes small OGG Vorbis files to  assets/hijra_audio/ .
Everything is analysed (loudness, peak, loop seam, stereo width, spectrum) so the result can be
checked without listening.   Usage:   python3 tools/hijra_audio_factory.py [out_dir]
"""
import json
import os
import sys

import numpy as np
import scipy.signal as sg
import soundfile as sf

SR = 44100
OUT = sys.argv[1] if len(sys.argv) > 1 else "assets/hijra_audio"


# ----------------------------------------------------------------------------- helpers
def rng(seed):
    return np.random.default_rng(seed)


def white(n, r):
    return r.standard_normal(n)


def sos_bp(lo, hi, order=2):
    return sg.butter(order, [lo, hi], btype="band", fs=SR, output="sos")


def sos_lp(fc, order=2):
    return sg.butter(order, fc, btype="low", fs=SR, output="sos")


def sos_hp(fc, order=2):
    return sg.butter(order, fc, btype="high", fs=SR, output="sos")


def filt(x, sos):
    return sg.sosfilt(sos, x)


def pink(n, r):
    X = np.fft.rfft(white(n, r))
    f = np.arange(len(X), dtype=float)
    f[0] = 1.0
    X /= np.sqrt(f)
    x = np.fft.irfft(X, n)
    return x / (np.std(x) + 1e-12)


def smooth_noise(n, r, fc):
    """Slow random curve in 0..1 (low-passed noise)."""
    x = filt(white(n, r), sos_lp(fc, 2))
    x = x - x.min()
    return x / (x.max() + 1e-12)


def loopify(x, fade):
    """Return a seamless loop of length len(x)-fade (equal-power cross-fade of tail into head)."""
    n = len(x) - fade
    out = x[:n].copy()
    t = np.linspace(0, np.pi / 2, fade)
    out[:fade] = x[:fade] * np.sin(t) + x[n:n + fade] * np.cos(t)
    return out


def pan_gains(p):
    """Equal-power pan, p in -1..1."""
    a = (p + 1) * np.pi / 4
    return np.cos(a), np.sin(a)


def fade_edges(x, a=0.004, b=0.03):
    n = len(x)
    ia, ib = int(a * SR), int(b * SR)
    if ia > 0:
        x[:ia] *= np.linspace(0, 1, ia)
    if ib > 0:
        x[-ib:] *= np.linspace(1, 0, ib)
    return x


def cave_ir(seconds=1.9, seed=5, decay=0.42, bright=3500):
    r = rng(seed)
    n = int(seconds * SR)
    t = np.arange(n) / SR
    ir = white(n, r) * np.exp(-t / decay)
    ir = filt(ir, sos_lp(bright, 2))
    ir[: int(0.004 * SR)] *= np.linspace(0, 1, int(0.004 * SR))
    return ir / np.sqrt(np.sum(ir ** 2))


def reverb(x, ir, wet):
    y = sg.fftconvolve(x, ir)[: len(x) + len(ir) // 2]
    out = np.zeros(len(y))
    out[: len(x)] += x * (1 - wet)
    out += y * wet * 1.6
    return out


# ----------------------------------------------------------------------------- beds
def wind_pair(n, seed, strength=1.0, whistle=0.3, air=0.25, low=1.0):
    """Stereo wind: the gust envelope is shared (one air mass), the noise is independent per ear."""
    renv = rng(seed)
    env = smooth_noise(n, renv, 0.16)
    env = 0.22 + 0.78 * env ** 1.7
    flutter = 1 + 0.12 * filt(white(n, renv), sos_lp(7, 2)) / 0.3
    chans = []
    for k in range(2):
        r = rng(seed * 31 + 7 + k * 101)
        lo = filt(pink(n, r), sos_lp(520)) * (0.45 + 0.55 * env) * low
        mid = filt(white(n, r), sos_bp(380, 1500)) * env ** 1.3 * 0.55
        ai = filt(white(n, r), sos_bp(2200, 6500)) * env ** 2.3 * air
        wh = (filt(white(n, r), sos_bp(940, 1040, 3)) + 0.7 * filt(white(n, r), sos_bp(1480, 1600, 3))) * env ** 4.0 * whistle * 3.0
        chans.append((lo * 0.42 + mid * 1.15 + ai * 1.2 + wh) * flutter * strength)
    return chans


def cricket_pulse(carrier, r):
    ln = int(0.011 * SR)
    t = np.arange(ln) / SR
    env = np.exp(-t / 0.0021) * np.minimum(1, t / 0.0004)
    return np.sin(2 * np.pi * carrier * t + r.uniform(0, 6.28)) * env


def cricket(n, r, carrier, pulse_rate, group, period, gain):
    out = np.zeros(n)
    cur = int(r.uniform(0, period) * SR)
    pulse = cricket_pulse(carrier, r)
    while cur < n:
        k = int(r.integers(group[0], group[1] + 1))
        for i in range(k):
            pos = cur + int(i / pulse_rate * SR)
            if pos + len(pulse) < n:
                out[pos:pos + len(pulse)] += pulse * gain * r.uniform(0.75, 1.0)
        cur += int(period * SR * r.uniform(0.9, 1.1))
    return out


def crickets_stereo(n, seed, count, gain=1.0, carrier=(4300, 5200), period=(0.42, 0.68)):
    r = rng(seed)
    L = np.zeros(n)
    R = np.zeros(n)
    for i in range(count):
        c = cricket(n, r, r.uniform(*carrier), r.uniform(26, 38), (3, 5), r.uniform(*period), r.uniform(0.35, 1.0) * gain)
        gl, gr = pan_gains(r.uniform(-0.95, 0.95))
        # distance: far crickets are duller (slight low-pass) and quieter
        if r.random() < 0.5:
            c = filt(c, sos_lp(r.uniform(5500, 8000), 1)) * 0.8
        L += c * gl
        R += c * gr
    return L, R


def cicadas_stereo(n, seed, count=3, gain=1.0):
    r = rng(seed)
    L = np.zeros(n)
    R = np.zeros(n)
    t = np.arange(n) / SR
    for i in range(count):
        nz = filt(white(n, r), sos_bp(r.uniform(3200, 4200), r.uniform(5200, 7200), 2))
        buzz = 0.55 + 0.45 * np.sin(2 * np.pi * r.uniform(70, 110) * t + np.cumsum(r.standard_normal(n)) * 0.0006)
        sw = smooth_noise(n, r, 0.12)
        bout = np.clip((sw - r.uniform(0.38, 0.5)) * 4, 0, 1)
        c = nz * buzz * bout * gain * r.uniform(0.5, 1.0)
        gl, gr = pan_gains(r.uniform(-0.9, 0.9))
        L += c * gl
        R += c * gr
    return L, R


def palm_rustle(n, seed, gain=1.0):
    """Palm fronds: band-limited noise with fast random flutter, driven by a gust envelope."""
    out = []
    renv = rng(seed)
    env = smooth_noise(n, renv, 0.2) ** 1.5
    for k in range(2):
        r = rng(seed * 17 + k * 91)
        base = filt(white(n, r), sos_bp(2500, 7000, 2))
        base2 = filt(white(n, r), sos_bp(900, 2600, 2)) * 0.5
        flut = np.clip(filt(white(n, r), sos_lp(16, 2)) * 3.0 + 0.6, 0, 1.6)
        out.append((base + base2) * flut * (0.1 + env * 0.9) * gain)
    return out


def finalize_bed(L, R, fade, target_lufs, coherence=0.18):
    """High-pass (before looping, so the filter start-up transient is not in the loop), mix a little
    shared signal for natural coherence, make the seamless loop, loudness-normalise."""
    sos = sos_hp(65, 2)
    L, R = filt(L, sos), filt(R, sos)
    m = 0.5 * (L + R)
    L = (1 - coherence) * L + coherence * m
    R = (1 - coherence) * R + coherence * m
    L = loopify(L, fade)
    R = loopify(R, fade)
    st = np.stack([L, R], 1)
    import pyloudnorm as pyln
    meter = pyln.Meter(SR)
    loud = meter.integrated_loudness(st)
    st = st * 10 ** ((target_lufs - loud) / 20)
    peak = np.max(np.abs(st))
    if peak > 0.89:
        st *= 0.89 / peak
    return st


SEC = 22
FADE = int(2.5 * SR)


def bed_night():
    n = SEC * SR + FADE
    wl, wr = wind_pair(n, 11, strength=1.0, whistle=0.35, air=0.2)
    cl, cr = crickets_stereo(n, 12, 9, gain=0.075)
    return finalize_bed(wl + cl, wr + cr, FADE, -27.0)


def bed_day():
    n = SEC * SR + FADE
    wl, wr = wind_pair(n, 21, strength=0.85, whistle=0.2, air=0.35, low=0.7)
    zl, zr = cicadas_stereo(n, 22, 3, gain=0.05)
    hiss = [filt(white(n, rng(23 + k)), sos_bp(3000, 9000)) * 0.004 for k in range(2)]
    return finalize_bed(wl + zl + hiss[0], wr + zr + hiss[1], FADE, -28.0)


def bed_oasis():
    n = SEC * SR + FADE
    wl, wr = wind_pair(n, 31, strength=0.55, whistle=0.0, air=0.1, low=0.5)
    pl, pr = palm_rustle(n, 32, gain=0.09)
    return finalize_bed(wl + pl, wr + pr, FADE, -29.0)


def bed_dusk():
    n = SEC * SR + FADE
    wl, wr = wind_pair(n, 41, strength=0.65, whistle=0.1, air=0.15, low=0.7)
    cl, cr = crickets_stereo(n, 42, 6, gain=0.05, carrier=(3700, 4600), period=(0.55, 0.85))
    return finalize_bed(wl + cl, wr + cr, FADE, -29.0)


def bed_cave():
    n = SEC * SR + FADE
    r = rng(51)
    out = []
    for k in range(2):
        rr = rng(51 + k * 13)
        rumble = filt(pink(n, rr), sos_bp(60, 180, 2)) * 0.25
        air = filt(white(n, rr), sos_bp(220, 1400, 2)) * (0.10 + 0.10 * smooth_noise(n, r, 0.1))
        hiss = filt(white(n, rr), sos_bp(2000, 6000)) * 0.004
        # a faint room tone: two slowly beating low modes
        t = np.arange(n) / SR
        mode = 0.02 * np.sin(2 * np.pi * 63.0 * t) + 0.015 * np.sin(2 * np.pi * 63.7 * t + 1.0)
        out.append(rumble + air + hiss + mode)
    return finalize_bed(out[0], out[1], FADE, -33.0, coherence=0.3)


# ----------------------------------------------------------------------------- one-shots (mono)
def peak_norm(x, db):
    p = np.max(np.abs(x)) + 1e-12
    return x * (10 ** (db / 20) / p)


def chirp_syllable(f0, f1, dur, r, fm=0.0, fm_rate=0.0):
    n = int(dur * SR)
    t = np.arange(n) / SR
    f = f0 + (f1 - f0) * (t / dur) ** 1.3
    if fm:
        f = f + fm * np.sin(2 * np.pi * fm_rate * t)
    ph = 2 * np.pi * np.cumsum(f) / SR
    env = np.sin(np.pi * t / dur) ** 1.5
    return (np.sin(ph) + 0.25 * np.sin(2 * ph)) * env


def bird(seed):
    r = rng(seed)
    parts = []
    for i in range(int(r.integers(3, 7))):
        f0 = r.uniform(3000, 5200)
        f1 = f0 * r.uniform(0.7, 1.4)
        parts.append(chirp_syllable(f0, f1, r.uniform(0.04, 0.11), r, fm=r.uniform(0, 250), fm_rate=r.uniform(20, 55)))
        parts.append(np.zeros(int(r.uniform(0.03, 0.09) * SR)))
    x = np.concatenate(parts)
    x = filt(x, sos_hp(1500, 2))
    return peak_norm(fade_edges(x), -9)


def dove(seed):
    r = rng(seed)
    f0 = r.uniform(470, 540)
    notes = [(0.16, 0.8), (0.42, 1.0), (0.42, 0.95), (0.28, 0.7)]
    parts = []
    for d, a in notes:
        n = int(d * SR)
        t = np.arange(n) / SR
        glide = 1 + 0.06 * np.sin(np.pi * t / d) - 0.05 * t / d
        ph = 2 * np.pi * np.cumsum(f0 * glide) / SR
        tone = np.sin(ph) + 0.45 * np.sin(2 * ph) + 0.2 * np.sin(3 * ph)
        env = np.minimum(1, t / 0.07) * np.exp(-t / (d * 0.9)) * a
        env *= np.minimum(1, (d - t) / 0.06)  # taper to zero: no click at the note end
        breath = filt(white(n, r), sos_bp(300, 900)) * 0.04
        parts.append((tone * 0.5 + breath) * env)
        parts.append(np.zeros(int(0.09 * SR)))
    x = np.concatenate(parts)
    x = filt(x, sos_lp(2600, 2))
    x = reverb(x, cave_ir(1.0, seed, 0.18, 3000), 0.18)
    return peak_norm(fade_edges(x), -9)


def owl(seed):
    r = rng(seed)
    parts = []
    for d, g in [(0.30, 0.8), (0.22, 0.0), (0.28, 0.9), (0.85, 1.0)]:
        n = int(d * SR)
        if g == 0.0:
            parts.append(np.zeros(n))
            continue
        t = np.arange(n) / SR
        f0 = (385 + r.uniform(-10, 10)) * (1 - 0.07 * (t / d) ** 1.5)
        ph = 2 * np.pi * np.cumsum(f0) / SR
        tone = np.sin(ph) + 0.32 * np.sin(2 * ph) + 0.1 * np.sin(3 * ph)
        env = np.sin(np.pi * np.minimum(1, t / d)) ** 1.2 * g
        parts.append(tone * env * (1 + 0.04 * np.sin(2 * np.pi * 5.5 * t)))
    x = np.concatenate(parts)
    x = filt(x, sos_lp(1800, 2))
    x = reverb(x, cave_ir(1.2, seed + 3, 0.3, 2200), 0.14)
    return peak_norm(fade_edges(x, 0.01, 0.08), -9)


def bleat(seed):
    r = rng(seed)
    dur = r.uniform(0.9, 1.35)
    n = int(dur * SR)
    t = np.arange(n) / SR
    f0 = r.uniform(380, 470) * (1.08 - 0.28 * (t / dur) ** 0.8)
    vib = 1 + 0.035 * np.sin(2 * np.pi * r.uniform(5, 8) * t)
    jitter = 1 + 0.02 * filt(white(n, r), sos_lp(60, 1)) / 0.15
    ph = np.cumsum(f0 * vib * jitter) / SR
    saw = 2 * (ph - np.floor(ph)) - 1
    pulses = np.diff(saw, prepend=0)
    pulses = np.clip(pulses, -1, 1)
    am = 0.55 + 0.45 * np.sin(2 * np.pi * r.uniform(26, 36) * t)
    src = (saw * 0.6 + pulses * 0.4) * (am ** 1.5) + white(n, r) * 0.10 * am
    form = (filt(src, sos_bp(700, 1000, 2)) * 1.0 + filt(src, sos_bp(1300, 1700, 2)) * 0.8 +
            filt(src, sos_bp(2400, 3000, 2)) * 0.35 + filt(src, sos_lp(500, 1)) * 0.5)
    env = np.minimum(1, t / 0.05) * np.minimum(1, (dur - t) / 0.18) * (0.75 + 0.25 * np.sin(np.pi * t / dur))
    x = filt(form * env, sos_lp(5200, 2))
    return peak_norm(fade_edges(x), -9)


def drip(seed):
    r = rng(seed)
    f = r.uniform(900, 2300)
    n = int(0.35 * SR)
    t = np.arange(n) / SR
    ping = np.sin(2 * np.pi * f * t * (1 + 0.15 * np.exp(-t / 0.02))) * np.exp(-t / r.uniform(0.04, 0.09))
    plop = np.sin(2 * np.pi * r.uniform(180, 320) * t) * np.exp(-t / 0.03) * 0.5
    x = ping + plop
    x = np.concatenate([x, np.zeros(int(0.1 * SR))])
    x = reverb(x, cave_ir(1.9, seed + 7, 0.5, 3500), 0.55)
    return peak_norm(fade_edges(x, 0.001, 0.15), -8)


def crackle(seed):
    r = rng(seed)
    dur = r.uniform(0.25, 0.5)
    n = int(dur * SR)
    x = np.zeros(n)
    for i in range(int(r.integers(2, 6))):
        pos = int(r.uniform(0, dur - 0.05) * SR)
        ln = int(r.uniform(0.004, 0.03) * SR)
        burst = filt(white(ln, r), sos_bp(r.uniform(900, 2500), r.uniform(3500, 7500), 2)) * np.exp(-np.arange(ln) / SR / r.uniform(0.003, 0.012))
        x[pos:pos + ln] += burst * r.uniform(0.3, 1.0)
    return peak_norm(fade_edges(x, 0.0005, 0.03), -10)


# footsteps ------------------------------------------------------------------------------------
def thump(f, dur, decay, amp=1.0):
    n = int(dur * SR)
    t = np.arange(n) / SR
    return np.sin(2 * np.pi * f * t * (1 + 0.5 * np.exp(-t / 0.01))) * np.exp(-t / decay) * amp


def step_dirt(seed):
    r = rng(seed)
    n = int(0.3 * SR)
    x = np.zeros(n)
    th = thump(r.uniform(85, 125), 0.2, 0.035)
    x[: len(th)] += th
    body = filt(white(n, r), sos_lp(r.uniform(700, 1100))) * np.exp(-np.arange(n) / SR / 0.04) * 0.9
    x += body
    off = int(r.uniform(0.025, 0.045) * SR)
    ln = int(0.09 * SR)
    scuff = filt(white(ln, r), sos_bp(1200, 3400)) * np.exp(-np.arange(ln) / SR / 0.04) * 0.3
    x[off:off + ln] += scuff
    return peak_norm(fade_edges(x, 0.001, 0.05), -8)


def step_gravel(seed):
    r = rng(seed)
    n = int(0.32 * SR)
    x = np.zeros(n)
    th = thump(r.uniform(95, 130), 0.15, 0.03, 0.5)
    x[: len(th)] += th
    for i in range(int(r.integers(9, 16))):
        pos = int(abs(r.normal(0.03, 0.07)) * SR)
        ln = int(r.uniform(0.003, 0.012) * SR)
        if pos + ln < n:
            b = filt(white(ln, r), sos_bp(r.uniform(1400, 2600), r.uniform(4500, 8500), 2)) * np.exp(-np.arange(ln) / SR / 0.004)
            x[pos:pos + ln] += b * r.uniform(0.25, 1.0)
    return peak_norm(fade_edges(x, 0.001, 0.05), -8)


def step_rock(seed):
    r = rng(seed)
    n = int(0.34 * SR)
    x = np.zeros(n)
    th = thump(r.uniform(110, 150), 0.12, 0.022, 0.55)
    x[: len(th)] += th
    ln = int(0.012 * SR)
    click = filt(white(ln, r), sos_bp(2000, 5000)) * np.exp(-np.arange(ln) / SR / 0.003)
    x[:ln] += click * 0.9
    t = np.arange(n) / SR
    ring = np.sin(2 * np.pi * r.uniform(700, 1100) * t) * np.exp(-t / 0.04) * 0.22
    x += ring
    off = int(r.uniform(0.03, 0.05) * SR)
    ln2 = int(0.05 * SR)
    x[off:off + ln2] += filt(white(ln2, r), sos_bp(1800, 4200)) * np.exp(-np.arange(ln2) / SR / 0.02) * 0.25
    return peak_norm(fade_edges(x, 0.001, 0.06), -8)


def step_stone(seed):
    x = step_rock(seed + 100)
    x = np.concatenate([x, np.zeros(int(0.5 * SR))])
    x = reverb(x, cave_ir(1.5, seed + 9, 0.35, 4500), 0.38)
    return peak_norm(fade_edges(x, 0.001, 0.2), -8)


# ----------------------------------------------------------------------------- analysis
def band_levels(x, bands):
    S = np.abs(np.fft.rfft(x * np.hanning(len(x)))) ** 2
    f = np.fft.rfftfreq(len(x), 1 / SR)
    tot = S.sum() + 1e-12
    return {f"{lo}-{hi}": round(10 * np.log10(S[(f >= lo) & (f < hi)].sum() / tot + 1e-12), 1) for lo, hi in bands}


def analyse_bed(name, st):
    import pyloudnorm as pyln
    meter = pyln.Meter(SR)
    loud = meter.integrated_loudness(st)
    peak = 20 * np.log10(np.max(np.abs(st)) + 1e-12)
    w = int(0.05 * SR)
    mono = np.mean(st, 1)
    ww = int(0.25 * SR)
    def rms(a):
        return np.sqrt(np.mean(a ** 2)) + 1e-12
    inner = [max(rms(mono[i:i + ww]) / rms(mono[i + ww:i + 2 * ww]), rms(mono[i + ww:i + 2 * ww]) / rms(mono[i:i + ww])) for i in range(0, len(mono) - 2 * ww, ww)]
    wrap = max(rms(mono[-ww:]) / rms(mono[:ww]), rms(mono[:ww]) / rms(mono[-ww:]))
    seam = round(float(wrap / (np.median(inner) + 1e-9)), 2)  # ~1 = the wrap is as smooth as any other point
    jump = float(np.max(np.abs(st[0] - st[-1])))
    corr = float(np.corrcoef(st[:, 0], st[:, 1])[0, 1])
    dc = float(np.mean(st))
    lo = band_levels(0.5 * (st[:, 0] + st[:, 1]), [(20, 120), (120, 500), (500, 2000), (2000, 6000), (6000, 16000)])
    return dict(name=name, seconds=round(len(st) / SR, 1), lufs=round(loud, 1), peak_db=round(peak, 1), seam_vs_typical=seam,
                seam_sample_jump=round(jump, 4), stereo_corr=round(corr, 3), dc=round(dc, 5), bands_db=lo)


def write_ogg(path, data, quality=0.35):
    sf.write(path, data.astype(np.float32), SR, format="OGG", subtype="VORBIS")


def main():
    os.makedirs(OUT, exist_ok=True)
    report = {"beds": [], "oneshots": {}}
    beds = {"night": bed_night, "day": bed_day, "oasis": bed_oasis, "dusk": bed_dusk, "cave": bed_cave}
    for name, fn in beds.items():
        st = fn()
        report["beds"].append(analyse_bed(name, st))
        write_ogg(os.path.join(OUT, f"bed_{name}.ogg"), st)
        np.save(f"/tmp/bed_{name}.npy", st)
        print("bed", name, report["beds"][-1]["lufs"], "LUFS")
    groups = {
        "bird": (bird, 4, 100), "dove": (dove, 3, 200), "owl": (owl, 3, 300), "bleat": (bleat, 4, 400),
        "drip": (drip, 5, 500), "crackle": (crackle, 6, 600),
        "step_dirt": (step_dirt, 8, 700), "step_gravel": (step_gravel, 8, 800),
        "step_rock": (step_rock, 8, 900), "step_stone": (step_stone, 8, 1000),
    }
    for g, (fn, count, base) in groups.items():
        report["oneshots"][g] = []
        clicks = []
        for i in range(count):
            x = fn(base + i)
            write_ogg(os.path.join(OUT, f"{g}_{i}.ogg"), x)
            np.save(f"/tmp/os_{g}_{i}.npy", x)
            d = np.abs(np.diff(x))
            tail = float(np.max(np.abs(x[-int(0.01 * SR):])))
            head = float(np.max(np.abs(x[:int(0.001 * SR)])))
            report["oneshots"][g].append(dict(i=i, ms=int(len(x) / SR * 1000), peak_db=round(20 * np.log10(np.max(np.abs(x)) + 1e-12), 1), end_amp=round(tail, 4), start_amp=round(head, 4)))
    with open("/tmp/audio_report.json", "w") as f:
        json.dump(report, f, indent=1)
    size = sum(os.path.getsize(os.path.join(OUT, f)) for f in os.listdir(OUT))
    print("files:", len(os.listdir(OUT)), "total KB:", size // 1024)


if __name__ == "__main__":
    main()
