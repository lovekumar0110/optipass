import csv, os
from dataset import rnd_prog, to_ir, build
from optipass import predict

OUT = 'dataset'; tmp = OUT + '/tmp'; os.makedirs(tmp, exist_ok=True)
sz = lambda r: r[0] if r else None
rows = []
for seed in range(1000, 1010):
    src = rnd_prog(seed)
    base = f'{OUT}/e{seed}'
    open(base + '.mc', 'w').write(src)
    ll = base + '.ll'
    open(ll, 'w').write(to_ir(src))
    ref = build(ll, [], tmp)
    o2 = build(ll, ['default<O2>'], tmp)
    oz = build(ll, ['default<Oz>'], tmp)
    lr = build(ll, predict(ll), tmp)
    ok = all(r is not None and r[1] == ref[1] for r in (o2, oz, lr))
    rows.append([seed, sz(ref), sz(o2), sz(oz), sz(lr), ok])
    print(f'e{seed}: O0={sz(ref)} O2={sz(o2)} Oz={sz(oz)} learned={sz(lr)} correct={ok}', flush=True)

with open(OUT + '/eval.csv', 'w', newline='') as fh:
    w = csv.writer(fh); w.writerow(['prog', 'O0', 'O2', 'Oz', 'learned', 'correct']); w.writerows(rows)

def red(c):  # O0 ke mukable mein average kami (%)
    v = [(r[1] - r[c]) / r[1] * 100 for r in rows if r[c] is not None]
    return sum(v) / len(v)
print(f'\nAverage reduction vs O0: O2={red(2):.1f}%  Oz={red(3):.1f}%  learned={red(4):.1f}%')
print(f'Correct: {sum(r[5] for r in rows)}/{len(rows)}  saved {OUT}/eval.csv')
