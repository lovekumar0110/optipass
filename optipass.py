import sys, os, subprocess
from lexer import lex
from parse import Parser
from dataset import to_ir, build

OZ = ['default<Oz>']
DUMPS = ('--dump-tokens', '--dump-ast', '--dump-ir')

def predict(ll):  # Step 2: trained model yahan plug hoga; abhi -Oz hi deta hai
    return OZ

def arg(k, d=None):
    return sys.argv[sys.argv.index(k) + 1] if k in sys.argv else d

if __name__ == '__main__':
    if len(sys.argv) < 2 or sys.argv[1].startswith('-'):
        sys.exit('usage: python3 optipass.py file.mc [--mode oz|learned] [-o out] [--dump-tokens|--dump-ast|--dump-ir]')
    src_path, mode, out = sys.argv[1], arg('--mode', 'oz'), arg('-o', 'a.out')
    src = open(src_path).read()
    if '--dump-tokens' in sys.argv:
        for t in lex(src): print(t)
    if '--dump-ast' in sys.argv:
        print(Parser(lex(src)).program())
    if '--dump-ir' in sys.argv:
        print(to_ir(src))
    if any(d in sys.argv for d in DUMPS):
        sys.exit(0)
    tmp = 'dataset/tmp'; os.makedirs(tmp, exist_ok=True)
    ll = os.path.splitext(src_path)[0] + '.ll'
    open(ll, 'w').write(to_ir(src))
    ref = build(ll, [], tmp)                      # -O0 ka output (reference)
    seq = predict(ll) if mode == 'learned' else OZ
    res = build(ll, seq, tmp)
    if res is None or res[1] != ref[1]:          # guard: opt fail ya output mismatch
        print('guard: fail, -Oz fallback'); seq = OZ
    subprocess.run(['opt', '-passes=' + ','.join(seq), ll, '-S', '-o', 'opt.ll'], check=True)
    subprocess.run(['clang', 'opt.ll', '-o', out], check=True)
    print(f'mode={mode} seq={seq} size(-O0)={ref[0]} -> {out}')
