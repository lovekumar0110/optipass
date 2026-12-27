import re
KW = {'int', 'if', 'else', 'while', 'for', 'return', 'print'}
SPEC = [('CMT', r'//[^\n]*|/\*.*?\*/'), ('WS', r'\s+'), ('NUM', r'\d+'),
        ('ID', r'[A-Za-z_]\w*'),
        ('OP', r'==|!=|<=|>=|&&|\|\||[-+*/%<>=!;,(){}\[\]]'), ('BAD', r'.')]
RX = re.compile('|'.join(f'(?P<{n}>{p})' for n, p in SPEC), re.S)

def lex(src):
    out, line = [], 1
    for m in RX.finditer(src):
        k, v = m.lastgroup, m.group()
        if k in ('WS', 'CMT'):
            line += v.count('\n'); continue
        if k == 'BAD':
            raise SyntaxError(f'line {line}: bad char {v!r}')
        if k == 'ID' and v in KW:
            k = v.upper()
        out.append((k, v, line))
    out.append(('EOF', '', line))
    return out

if __name__ == '__main__':
    import sys
    for t in lex(open(sys.argv[1]).read()): print(t)
