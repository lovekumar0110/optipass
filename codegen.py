import llvmlite.ir as ir

I32 = ir.IntType(32); I8 = ir.IntType(8)
ZERO = ir.Constant(I32, 0)
ARITH = {'+': 'add', '-': 'sub', '*': 'mul', '/': 'sdiv', '%': 'srem'}
CMP = ['<', '<=', '>', '>=', '==', '!=']

class Gen:
    def __init__(s):
        s.mod = ir.Module(name='minic')
        s.funcs = {}
        s.env = [{}]                      # naam -> (pointer, 'scalar'|'array')
        s.b = None                        # IRBuilder
        s.printf = ir.Function(s.mod, ir.FunctionType(I32, [I8.as_pointer()], var_arg=True), name='printf')
        s.fmt = ir.GlobalVariable(s.mod, ir.ArrayType(I8, 4), name='fmt')
        s.fmt.initializer = ir.Constant(ir.ArrayType(I8, 4), bytearray(b'%d\n\x00'))
        s.fmt.global_constant = True

    def find(s, n):
        for sc in reversed(s.env):
            if n in sc: return sc[n]

    def gen(s, prog):
        items = prog[1]
        for it in items:                  # pehle sab functions ka declaration
            if it[0] == 'func':
                s.funcs[it[1]] = ir.Function(s.mod, ir.FunctionType(I32, [I32] * len(it[2])), name=it[1])
        for it in items:                  # globals
            if it[0] == 'decl':
                _, n, size, init = it
                if size:
                    g = ir.GlobalVariable(s.mod, ir.ArrayType(I32, size), name=n)
                    g.initializer = ir.Constant(ir.ArrayType(I32, size), None); kind = 'array'
                else:
                    if init is not None and init[0] != 'num': raise ValueError(f"global '{n}' needs a number")
                    g = ir.GlobalVariable(s.mod, I32, name=n)
                    g.initializer = ir.Constant(I32, init[1] if init else 0); kind = 'scalar'
                s.env[0][n] = (g, kind)
        for it in items:
            if it[0] == 'func': s.func(it)
        return s.mod

    def func(s, f):
        _, n, params, body = f
        fn = s.funcs[n]
        s.b = ir.IRBuilder(fn.append_basic_block('entry'))
        s.env.append({})
        for p, a in zip(params, fn.args):
            ptr = s.b.alloca(I32, name=p)
            s.b.store(a, ptr)
            s.env[-1][p] = (ptr, 'scalar')
        s.block(body)
        if not s.b.block.is_terminated: s.b.ret(ZERO)
        s.env.pop()

    def dead(s):                          # return ke baad naya (unreachable) block
        s.b.position_at_end(s.b.function.append_basic_block('dead'))

    def block(s, b):
        s.env.append({})
        for st in b[1]: s.stmt(st)
        s.env.pop()

    def stmt(s, st):
        k = st[0]
        if k == 'block': s.block(st)
        elif k == 'decl': s.local(st)
        elif k == 'if': s.if_(st)
        elif k == 'while': s.while_(st)
        elif k == 'for': s.for_(st)
        elif k == 'ret':
            s.b.ret(s.expr(st[1])); s.dead()
        elif k == 'print':
            v = s.expr(st[1])
            p = s.b.gep(s.fmt, [ZERO, ZERO], inbounds=True)
            s.b.call(s.printf, [p, v])
        elif k == 'assign':
            v = s.expr(st[2])
            s.b.store(v, s.find(st[1][1])[0] if st[1][0] == 'var' else s.addr(st[1]))
        elif k == 'expr': s.expr(st[1])

    def local(s, d):
        _, n, size, init = d
        if size:
            ptr = s.b.alloca(ir.ArrayType(I32, size), name=n); kind = 'array'
        else:
            v = s.expr(init) if init is not None else ZERO
            ptr = s.b.alloca(I32, name=n); kind = 'scalar'
            s.b.store(v, ptr)
        s.env[-1][n] = (ptr, kind)

    def cond(s, e):
        return s.b.icmp_signed('!=', s.expr(e), ZERO)

    def if_(s, st):
        _, c, t, e = st
        f = s.b.function
        tb = f.append_basic_block('then')
        eb = f.append_basic_block('else') if e else None
        mb = f.append_basic_block('merge')
        s.b.cbranch(s.cond(c), tb, eb or mb)
        s.b.position_at_end(tb); s.stmt(t)
        if not s.b.block.is_terminated: s.b.branch(mb)
        if e:
            s.b.position_at_end(eb); s.stmt(e)
            if not s.b.block.is_terminated: s.b.branch(mb)
        s.b.position_at_end(mb)

    def while_(s, st):
        _, c, body = st
        f = s.b.function
        cb, bb, eb = f.append_basic_block('wcond'), f.append_basic_block('wbody'), f.append_basic_block('wend')
        s.b.branch(cb)
        s.b.position_at_end(cb); s.b.cbranch(s.cond(c), bb, eb)
        s.b.position_at_end(bb); s.stmt(body)
        if not s.b.block.is_terminated: s.b.branch(cb)
        s.b.position_at_end(eb)

    def for_(s, st):
        _, i, c, step, body = st
        f = s.b.function
        s.env.append({})
        s.stmt(i)
        cb, bb = f.append_basic_block('fcond'), f.append_basic_block('fbody')
        sb, eb = f.append_basic_block('fstep'), f.append_basic_block('fend')
        s.b.branch(cb)
        s.b.position_at_end(cb); s.b.cbranch(s.cond(c), bb, eb)
        s.b.position_at_end(bb); s.stmt(body)
        if not s.b.block.is_terminated: s.b.branch(sb)
        s.b.position_at_end(sb); s.stmt(step); s.b.branch(cb)
        s.b.position_at_end(eb)
        s.env.pop()

    def addr(s, e):                       # a[i] ka address
        return s.b.gep(s.find(e[1])[0], [ZERO, s.expr(e[2])], inbounds=True)

    def expr(s, e):
        k = e[0]
        if k == 'num': return ir.Constant(I32, e[1])
        if k == 'var': return s.b.load(s.find(e[1])[0], typ=I32)
        if k == 'idx': return s.b.load(s.addr(e), typ=I32)
        if k == 'call': return s.b.call(s.funcs[e[1]], [s.expr(a) for a in e[2]])
        if k == 'un':
            v = s.expr(e[2])
            if e[1] == '-': return s.b.sub(ZERO, v)
            return s.b.zext(s.b.icmp_signed('==', v, ZERO), I32)
        op, l, r = e[1], s.expr(e[2]), s.expr(e[3])
        if op in ARITH: return getattr(s.b, ARITH[op])(l, r)
        if op in CMP: return s.b.zext(s.b.icmp_signed(op, l, r), I32)
        lb = s.b.icmp_signed('!=', l, ZERO); rb = s.b.icmp_signed('!=', r, ZERO)
        res = s.b.and_(lb, rb) if op == '&&' else s.b.or_(lb, rb)
        return s.b.zext(res, I32)

if __name__ == '__main__':
    import re, sys
    from parse import Parser
    from lexer import lex
    from semantic import Checker
    tree = Parser(lex(open(sys.argv[1]).read())).program()
    Checker().check(tree)
    text = str(Gen().gen(tree))
    print(re.sub(r'(\[\d+ x i32\]|i32|i8)\*', 'ptr', text))
