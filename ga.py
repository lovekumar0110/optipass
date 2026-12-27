import csv, os, random, sys
from dataset import PASSES, KEYS, OUT, rnd_prog, to_ir, features, build, oz_size

OZ = ['sroa', 'mem2reg', 'instcombine', 'simplifycfg', 'gvn', 'sccp', 'dce', 'adce', 'dse',
      'loop-mssa(licm)', 'loop-rotate', 'loop-deletion', 'reassociate', 'early-cse', 'jump-threading', 'tailcallelim']

OZ = ['default<Oz>']
def mutate(r, s):
    s = list(s); op = r.random()
    if op < 0.33 and len(s) < 20: s.insert(r.randint(0, len(s)), r.choice(PASSES))
    elif op < 0.66 and len(s) > 2: del s[r.randrange(len(s))]
    else: s[r.randrange(len(s))] = r.choice(PASSES)
    return s

def crossover(r, a, b):
    i, j = r.randint(0, len(a)), r.randint(0, len(b))
    return (a[:i] + b[j:])[:20] or ['mem2reg']

def ga(ll, tmp, r, pop_size, gens):
    o0, ref = build(ll, [], tmp)
    cache = {}
    def fit(s):
        k = tuple(s)
        if k not in cache:
            res = build(ll, s, tmp)
            cache[k] = res[0] if res and res[1] == ref else float('inf')
        return cache[k]
    pop = [OZ] + [['mem2reg'] + r.sample(PASSES, r.randint(2, 8)) for _ in range(pop_size - 1)]
    best, best_seq = o0, []
    for _ in range(gens):
        scored = sorted(((fit(s), s) for s in pop), key=lambda x: x[0])
        if scored[0][0] < best: best, best_seq = scored[0]
        nxt = [s for _, s in scored[:2]]          # sabse achhe 2 agli generation mein jate hain
        pick = lambda: min(r.sample(scored, 2), key=lambda x: x[0])[1]
        while len(nxt) < pop_size:
            child = crossover(r, pick(), pick()) if r.random() < 0.7 else pick()
            nxt.append(mutate(r, child))
        pop = nxt
    return best_seq, o0, best

if __name__ == '__main__':
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 30
    pop_size = int(sys.argv[2]) if len(sys.argv) > 2 else 10
    gens = int(sys.argv[3]) if len(sys.argv) > 3 else 12
    tmp = OUT + '/tmp'; os.makedirs(tmp, exist_ok=True)
    head = ['prog', 'funcs', 'blocks'] + KEYS + ['o0_size', 'oz_size', 'best_size', 'gain_vs_oz_pct', 'best_seq']
    rows = []
    for seed in range(n):
        src = rnd_prog(seed)
        base = f'{OUT}/g{seed}'
        open(base + '.mc', 'w').write(src)
        ll = base + '.ll'
        open(ll, 'w').write(to_ir(src))
        f = features(open(ll).read())
        seq, o0, best = ga(ll, tmp, random.Random(seed), pop_size, gens)
        oz = build(ll, OZ, tmp)[0]
        gain = (oz - best) / oz * 100
        rows.append([seed] + f + [o0, oz, best, round(gain, 2), ' '.join(seq)])
        print(f'g{seed}: O0={o0} Oz={oz} best={best} gain={gain:.1f}%', flush=True)
    with open(OUT + '/ga_dataset.csv', 'w', newline='') as fh:
        w = csv.writer(fh); w.writerow(head); w.writerows(rows)
    wins = sum(1 for r_ in rows if r_[-2] > 0)
    print(f'\nDone: {n} programs, GA beats -Oz in {wins}, saved {OUT}/ga_dataset.csv')
