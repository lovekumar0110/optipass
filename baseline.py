import os, re, subprocess, sys

LEVELS = ['-O0', '-O2', '-Oz']

def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode: raise SystemExit(f"error: {' '.join(cmd)}\n{r.stderr}")
    return r

def ir_count(ll):                        # sirf instructions ginta hai
    n = 0
    for line in open(ll):
        s = line.strip()
        if not s or s[0] in ';!@' or s.startswith(('define', 'declare', '}', 'target', 'source', 'attributes')) or s.endswith(':'):
            continue
        n += 1
    return n

def measure(ll, base):
    rows = []
    for lv in LEVELS:
        tag = base + lv.replace('-', '')
        run(['clang', lv, '-c', ll, '-o', tag + '.o'])
        run(['clang', lv, '-S', '-emit-llvm', ll, '-o', tag + '.ll'])
        run(['clang', lv, ll, '-o', tag])
        out = subprocess.run([os.path.abspath(tag)], capture_output=True, text=True).stdout.strip()
        rows.append((lv, ir_count(tag + '.ll'), os.path.getsize(tag + '.o'), out))
    return rows

def report(rows):
    base_size = rows[-1][2]               # -Oz ko baseline maanein
    print(f"{'Level':<6}{'IR instr':>10}{'obj bytes':>11}{'vs -Oz':>9}  output")
    for lv, ic, sz, out in rows:
        print(f"{lv:<6}{ic:>10}{sz:>11}{(sz - base_size) / base_size * 100:>8.1f}%  {out}")
    outs = {r[3] for r in rows}
    print('OK: outputs match' if len(outs) == 1 else 'WARNING: outputs differ!')

if __name__ == '__main__':
    from parse import Parser
    from lexer import lex
    from semantic import Checker
    from codegen import Gen
    src = sys.argv[1]
    tree = Parser(lex(open(src).read())).program()
    Checker().check(tree)
    base = os.path.splitext(src)[0]
    ll = base + '.ll'
    open(ll, 'w').write(re.sub(r'(\[\d+ x i32\]|i32|i8)\*', 'ptr', str(Gen().gen(tree))))
    report(measure(ll, base))
