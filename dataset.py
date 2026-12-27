import csv, os, random, re, subprocess, sys

PASSES = ['sroa', 'mem2reg', 'instcombine', 'simplifycfg', 'gvn', 'sccp', 'dce', 'adce', 'dse',
          'loop-mssa(licm)', 'loop-rotate', 'loop-deletion', 'reassociate', 'early-cse', 'jump-threading', 'tailcallelim']
KEYS = ['alloca', 'load', 'store', 'add', 'sub', 'mul', 'icmp', 'br', 'call', 'ret', 'getelementptr', 'zext']
OUT = 'dataset'

# ---------- 1. random Mini-C programs ----------
def rnd_expr(r, vs, d=0):
    if d > 2 or r.random() < 0.4:
        return r.choice(vs) if vs and r.random() < 0.6 else str(r.randint(0, 20))
    return f"({rnd_expr(r, vs, d+1)} {r.choice(['+', '-', '*'])} {rnd_expr(r, vs, d+1)})"

def rnd_func(r, name, earlier):
    ps = [f"p{i}" for i in range(r.randint(0, 2))]
    vs, lines = ps[:], []
    for i in range(r.randint(1, 3)):
        lines.append(f"  int v{i} = {rnd_expr(r, vs)};"); vs.append(f"v{i}")
    t = vs[-1]
    if r.random() < 0.6:
        lines.append("  int k = 0;")
        lines.append(f"  for (k = 0; k < {r.randint(2, 8)}; k = k + 1) {{ {t} = {t} + k; }}")
    if r.random() < 0.5:
        lines.append(f"  if ({rnd_expr(r, vs)} > {r.randint(0, 10)}) {{ {t} = {t} - 1; }} else {{ {t} = {t} + 2; }}")
    if earlier and r.random() < 0.5:
        g, n = r.choice(earlier)
        args = ', '.join(rnd_expr(r, vs) for _ in range(n))
        lines.append(f"  int c = {g}({args});"); vs.append('c')
    lines.append(f"  return {rnd_expr(r, vs)};")
    return f"int {name}({', '.join('int ' + p for p in ps)}) {{\n" + '\n'.join(lines) + "\n}\n", (name, len(ps))

def rnd_prog(seed):
    r = random.Random(seed)
    funcs, sigs = [], []
    for i in range(r.randint(1, 3)):
        src, sig = rnd_func(r, f"f{i}", sigs)
        funcs.append(src); sigs.append(sig)
    body = ["  int acc = 0;"]
    for g, n in sigs:
        args = ', '.join(str(r.randint(0, 9)) for _ in range(n))
        body.append(f"  acc = acc + {g}({args});")
    body.append("  print(acc);\n  return 0;")
    return ''.join(funcs) + "int main() {\n" + '\n'.join(body) + "\n}\n"

# ---------- 2. Mini-C -> IR ----------
def to_ir(src):
    from lexer import lex
    from parse import Parser
    from semantic import Checker
    from codegen import Gen
    tree = Parser(lex(src)).program()
    Checker().check(tree)
    return re.sub(r'(\[\d+ x i32\]|i32|i8)\*', 'ptr', str(Gen().gen(tree)))

def features(ll):
    cnt = {k: 0 for k in KEYS}; funcs = blocks = 0
    for line in ll.splitlines():
        s = line.strip()
        if s.startswith('define'): funcs += 1
        if s.endswith(':') and not s.startswith(';'): blocks += 1
        for k in KEYS: cnt[k] += len(re.findall(r'\b%s\b' % k, s))
    return [funcs, blocks] + [cnt[k] for k in KEYS]

# ---------- 3. build + search ----------
def build(ll, seq, tmp):
    cur = ll
    if seq:
        cur = os.path.join(tmp, 'o.ll')
        if subprocess.run(['opt', '-passes=' + ','.join(seq), ll, '-S', '-o', cur], capture_output=True).returncode:
            return None
    obj, exe = os.path.join(tmp, 'o.o'), os.path.join(tmp, 'a.out')
    subprocess.run(['clang', '-O0', '-c', cur, '-o', obj], check=True, capture_output=True)
    subprocess.run(['clang', '-w', cur, '-o', exe], check=True, capture_output=True)
    out = subprocess.run([exe], capture_output=True, text=True).stdout
    return os.path.getsize(obj), out          # (object size, program ka output)

def oz_size(ll, tmp):
    obj = os.path.join(tmp, 'oz.o')
    subprocess.run(['clang', '-Oz', '-c', ll, '-o', obj], check=True, capture_output=True)
    return os.path.getsize(obj)

def search(ll, tmp, r, trials):
    o0, ref = build(ll, [], tmp)
    best_seq, best = [], o0
    for _ in range(trials):
        seq = r.sample(PASSES, r.randint(1, 8))
        res = build(ll, seq, tmp)
        if res and res[1] == ref and res[0] < best:   # sirf sahi output wale hi
            best, best_seq = res[0], seq
    return best_seq, o0, best

# ---------- 4. main ----------
if __name__ == '__main__':
    n = int(sys.argv[1]) if len(sys.argv) > 1 else 50
    trials = int(sys.argv[2]) if len(sys.argv) > 2 else 40
    os.makedirs(OUT + '/tmp', exist_ok=True)
    tmp = OUT + '/tmp'
    head = ['prog', 'funcs', 'blocks'] + KEYS + ['o0_size', 'oz_size', 'best_size', 'gain_vs_oz_pct', 'best_seq']
    rows = []
    for seed in range(n):
        src = rnd_prog(seed)
        base = f'{OUT}/p{seed}'
        open(base + '.mc', 'w').write(src)
        ll = base + '.ll'
        open(ll, 'w').write(to_ir(src))
        f = features(open(ll).read())
        seq, o0, best = search(ll, tmp, random.Random(seed), trials)
        oz = oz_size(ll, tmp)
        gain = (oz - best) / oz * 100
        rows.append([seed] + f + [o0, oz, best, round(gain, 2), ' '.join(seq)])
        print(f'p{seed}: O0={o0} Oz={oz} best={best} gain={gain:.1f}%')
    with open(OUT + '/dataset.csv', 'w', newline='') as fh:
        w = csv.writer(fh); w.writerow(head); w.writerows(rows)
    wins = sum(1 for r_ in rows if r_[-2] > 0)
    print(f'\nDone: {n} programs, best beats -Oz in {wins}, saved {OUT}/dataset.csv')
