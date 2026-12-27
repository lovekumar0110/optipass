from lexer import lex

BIN = [['||'], ['&&'], ['==', '!=', '<', '<=', '>', '>='], ['+', '-'], ['*', '/', '%']]

class ParseError(Exception): pass

class Parser:
    def __init__(s, toks): s.t, s.i = toks, 0
    def peek(s): return s.t[s.i]
    def at(s, v): return s.peek()[1] == v
    def adv(s): s.i += 1; return s.t[s.i - 1]
    def eat(s, v):
        if not s.at(v): raise ParseError(f'line {s.peek()[2]}: expected {v!r}, got {s.peek()[1]!r}')
        return s.adv()
    def ident(s):
        if s.peek()[0] != 'ID': raise ParseError(f'line {s.peek()[2]}: expected name')
        return s.adv()[1]

    def program(s):
        items = []
        while s.peek()[0] != 'EOF':
            s.eat('int'); n = s.ident()
            items.append(s.func(n) if s.at('(') else s.decl_rest(n))
        return ('prog', items)

    def func(s, n):
        s.eat('('); ps = []
        while not s.at(')'):
            s.eat('int'); ps.append(s.ident())
            if s.at(','): s.adv()
        s.eat(')')
        return ('func', n, ps, s.block())

    def block(s):
        s.eat('{'); ss = []
        while not s.at('}'): ss.append(s.stmt())
        s.eat('}')
        return ('block', ss)

    def decl_rest(s, n):
        size = init = None
        if s.at('['):
            s.adv(); size = int(s.adv()[1]); s.eat(']')
        if s.at('='):
            s.adv(); init = s.expr()
        s.eat(';')
        return ('decl', n, size, init)

    def stmt(s):
        v = s.peek()[1]
        if v == 'int':
            s.adv(); return s.decl_rest(s.ident())
        if v == '{': return s.block()
        if v == 'if':
            s.adv(); s.eat('('); c = s.expr(); s.eat(')'); t = s.stmt(); e = None
            if s.at('else'): s.adv(); e = s.stmt()
            return ('if', c, t, e)
        if v == 'while':
            s.adv(); s.eat('('); c = s.expr(); s.eat(')')
            return ('while', c, s.stmt())
        if v == 'for':
            s.adv(); s.eat('('); i = s.simple(); s.eat(';'); c = s.expr(); s.eat(';')
            st = s.simple(); s.eat(')')
            return ('for', i, c, st, s.stmt())
        if v == 'return':
            s.adv(); e = s.expr(); s.eat(';'); return ('ret', e)
        if v == 'print':
            s.adv(); s.eat('('); e = s.expr(); s.eat(')'); s.eat(';')
            return ('print', e)
        e = s.simple(); s.eat(';')
        return e

    def simple(s):
        e = s.expr()
        if s.at('='):
            if e[0] not in ('var', 'idx'): raise ParseError('bad assignment target')
            s.adv(); return ('assign', e, s.expr())
        return ('expr', e)

    def expr(s, lv=0):
        if lv == len(BIN): return s.unary()
        l = s.expr(lv + 1)
        while s.peek()[1] in BIN[lv]:
            op = s.adv()[1]
            l = ('bin', op, l, s.expr(lv + 1))
        return l

    def unary(s):
        if s.at('-') or s.at('!'):
            op = s.adv()[1]
            return ('un', op, s.unary())
        return s.primary()

    def primary(s):
        k, v, ln = s.peek()
        if k == 'NUM': s.adv(); return ('num', int(v))
        if k == 'ID':
            s.adv()
            if s.at('('):
                s.adv(); args = []
                while not s.at(')'):
                    args.append(s.expr())
                    if s.at(','): s.adv()
                s.eat(')')
                return ('call', v, args)
            if s.at('['):
                s.adv(); i = s.expr(); s.eat(']')
                return ('idx', v, i)
            return ('var', v)
        if v == '(':
            s.adv(); e = s.expr(); s.eat(')')
            return e
        raise ParseError(f'line {ln}: unexpected {v!r}')

if __name__ == '__main__':
    import sys
    from pprint import pprint
    pprint(Parser(lex(open(sys.argv[1]).read())).program())
