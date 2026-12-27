from parse import Parser
from lexer import lex

class SemError(Exception): pass

class Checker:
    def __init__(s):
        s.funcs = {}     # naam -> parameters ki tadad
        s.scopes = []    # scopes ka stack: naam -> 'scalar' ya 'array'

    def err(s, m): raise SemError(m)

    def declare(s, n, kind):
        if n in s.scopes[-1]: s.err(f"'{n}' is already declared in this scope")
        s.scopes[-1][n] = kind

    def lookup(s, n):
        for sc in reversed(s.scopes):
            if n in sc: return sc[n]
        s.err(f"'{n}' is not declared")

    def check(s, prog):
        items = prog[1]
        for it in items:                      # pehle sab functions ke signatures
            if it[0] == 'func':
                if it[1] in s.funcs: s.err(f"function '{it[1]}' is defined twice")
                s.funcs[it[1]] = len(it[2])
        if 'main' not in s.funcs: s.err("no 'main' function found")
        s.scopes = [{}]
        for it in items:
            if it[0] == 'decl': s.decl(it)
            else: s.func(it)

    def decl(s, d):
        _, n, size, init = d
        if size and init is not None: s.err(f"array '{n}' cannot have a single initializer")
        if init is not None: s.expr(init)
        s.declare(n, 'array' if size else 'scalar')

    def func(s, f):
        _, n, params, body = f
        s.scopes.append({})
        for p in params: s.declare(p, 'scalar')
        s.block(body)
        s.scopes.pop()

    def block(s, b):
        s.scopes.append({})
        for st in b[1]: s.stmt(st)
        s.scopes.pop()

    def stmt(s, st):
        k = st[0]
        if k == 'block': s.block(st)
        elif k == 'decl': s.decl(st)
        elif k == 'if':
            s.expr(st[1]); s.stmt(st[2])
            if st[3] is not None: s.stmt(st[3])
        elif k == 'while':
            s.expr(st[1]); s.stmt(st[2])
        elif k == 'for':
            s.scopes.append({})
            s.stmt(st[1]); s.expr(st[2]); s.stmt(st[3]); s.stmt(st[4])
            s.scopes.pop()
        elif k in ('ret', 'print'):
            s.expr(st[1])
        elif k == 'assign':
            s.target(st[1]); s.expr(st[2])
        elif k == 'expr':
            s.expr(st[1])

    def target(s, t):
        if t[0] == 'var':
            if s.lookup(t[1]) != 'scalar': s.err(f"cannot assign to array '{t[1]}' without index")
        elif t[0] == 'idx':
            s.idx(t)
        else: s.err('invalid assignment target')

    def idx(s, e):
        if s.lookup(e[1]) != 'array': s.err(f"'{e[1]}' is not an array")
        s.expr(e[2])

    def expr(s, e):
        k = e[0]
        if k == 'num': return
        if k == 'var':
            if s.lookup(e[1]) != 'scalar': s.err(f"array '{e[1]}' used without index")
        elif k == 'idx': s.idx(e)
        elif k == 'call':
            n, args = e[1], e[2]
            if n not in s.funcs: s.err(f"function '{n}' is not defined")
            if len(args) != s.funcs[n]:
                s.err(f"'{n}' expects {s.funcs[n]} argument(s), got {len(args)}")
            for a in args: s.expr(a)
        elif k == 'bin': s.expr(e[2]); s.expr(e[3])
        elif k == 'un': s.expr(e[2])
        else: s.err(f'unknown expression {k}')

if __name__ == '__main__':
    import sys
    tree = Parser(lex(open(sys.argv[1]).read())).program()
    try:
        Checker().check(tree)
        print('OK: no semantic errors')
    except SemError as e:
        print('Semantic error:', e)
