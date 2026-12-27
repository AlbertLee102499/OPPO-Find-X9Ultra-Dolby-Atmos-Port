"""横屏环绕（串扰消除）的滤波器：生成 patch/xtc_taps.h。用法：python3 xtc_design.py（需要 numpy）

横拿手机时两个喇叭离得近，左喇叭的声音右耳也听得到，所以显得窄。这里只处理左右声道的差（侧边）：给它加一条 64 点的 FIR，
让漏到对侧耳朵的声音最小；中间声道（人声）只延时 16 个采样，不改音色。
模型：喇叭相距 15 厘米，头是半径 7.5 厘米的球（Brown & Duda 1998 的公式）。在正中、左右偏 2 厘米、歪头 5 度、离 28～50 厘米这几个位置上一起求最小二乘，
所以手稍微晃动不会失效。低于 250 Hz、高于 10 kHz 逐渐退回不处理，侧边最多加 7 dB。只用几何模型，没有用任何人头测量数据。
"""
import os
import numpy as np
FS, TAPS, DELAY, GAIN = 48000, 64, 16, 7
W = np.fft.rfftfreq(2048, 1 / FS); R, C = .075, 343

def head(deg):
    s = 2j * np.pi * W; w0 = C / R
    def ear(inc):
        al = 1.05 + .95 * np.cos(np.radians(inc / 150 * 180)); r = np.radians(inc)
        return (1 + al * s / (2 * w0)) / (1 + s / (2 * w0)) * np.exp(-s * R / C * (-np.cos(r) if inc < 90 else r - np.pi / 2))
    return np.stack([ear(abs(90 - deg)), ear(abs(90 + deg))])      # 左为正；[左耳, 右耳]

def plant(x=0., dist=.35, yaw=0., half=.075):
    out = []
    for sx in (-half, half):
        r = np.hypot(sx - x, dist); out.append(head(np.degrees(np.arctan2(-(sx - x), dist)) - yaw) * np.exp(-2j * np.pi * W * (r - dist) / C) * dist / r)
    return np.stack(out, -1).transpose(1, 0, 2)                    # [频率, 耳朵, 喇叭]

def design():
    places = [{}, dict(x=.02), dict(x=-.02), dict(yaw=5.), dict(yaw=-5.), dict(dist=.28), dict(dist=.45), dict(dist=.4), dict(dist=.5)]
    Z = np.exp(-2j * np.pi * np.outer(W, np.arange(TAPS)) / FS); M = np.exp(-2j * np.pi * W * DELAY / FS)
    T = [plant(**p) for p in places]; use = (W >= 150) & (W < 9000); wt = np.sqrt(use / np.maximum(W, 100)); wt /= np.sqrt((wt ** 2).sum()); extra = np.zeros(len(W))
    for _ in range(12):
        A, b = [], []
        for c in T:
            for i, j in ((0, 1), (1, 0)):                          # 喇叭 i 漏到耳朵 j
                k = wt / np.sqrt(2 * len(T)) / np.sqrt(abs(c[:, i, i]) ** 2 + 1e-9)
                A.append((k * (c[:, j, i] - c[:, j, j]) / 2)[:, None] * Z); b.append(-k * (c[:, j, i] + c[:, j, j]) / 2 * M)
        e = np.sqrt(1 / np.maximum(W, 100)); e = e / np.sqrt((e ** 2).sum()) * np.sqrt(.02 + extra); A.append(e[:, None] * Z); b.append(e * M)
        e = np.where(W < 250, 3., np.where(W > 10000, 1., 0)) * np.sqrt(1 / np.maximum(W, 60)) / np.sqrt((1 / np.maximum(W, 60)).sum()); A.append(e[:, None] * Z); b.append(e * M)
        A, b = np.concatenate(A), np.concatenate(b); h = np.linalg.lstsq(np.concatenate([A.real, A.imag]), np.concatenate([b.real, b.imag]), rcond=None)[0]
        over = 20 * np.log10(abs(Z @ h) + 1e-9) - GAIN
        if over.max() < .3: break
        extra += np.where(over > 0, .03 * over + .02, 0)
    return np.round(h * 8192).astype(int)

if __name__ == '__main__':
    h = design(); assert abs(h).max() < 32768
    rows = [', '.join('%d' % v for v in h[i:i + 16]) for i in range(0, TAPS, 16)]
    open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'xtc_taps.h'), 'w', encoding='utf-8').write(
        '/* 由 xtc_design.py 生成，不要手改。侧边的 FIR，单位 1/8192，48 kHz */\n#define XTC_TAPS  %d\n#define XTC_DELAY %d\n__attribute__((section(".rodata.taps"))) static const short xtc_taps[XTC_TAPS] = {\n    %s\n};\n' % (TAPS, DELAY, ',\n    '.join(rows)))
    print(h)
