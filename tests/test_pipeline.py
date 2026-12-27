import os, sys, subprocess
import pytest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)
from lexer import lex
from parse import Parser
from semantic import Checker, SemError
from dataset import to_ir

def test_lexer_skips_comments():
    toks = lex('int x; // ye comment hai\n')
    assert all('//' not in str(t) for t in toks)

def test_parser_builds_prog():
    tree = Parser(lex('int main() { return 0; }')).program()
    assert tree[0] == 'prog'

def test_semantic_undeclared_variable():
    tree = Parser(lex('int main() { return y; }')).program()
    with pytest.raises(SemError):
        Checker().check(tree)

def test_codegen_has_main():
    ir = to_ir('int main() { print(42); return 0; }')
    assert 'define' in ir and 'main' in ir

def test_dump_ir_flag(tmp_path):
    p = tmp_path / 'a.mc'; p.write_text('int main() { return 0; }')
    r = subprocess.run([sys.executable, 'optipass.py', str(p), '--dump-ir'], cwd=ROOT, capture_output=True, text=True)
    assert r.returncode == 0 and 'define' in r.stdout

def test_end_to_end_output(tmp_path):
    p = tmp_path / 'p.mc'; p.write_text('int main() {\n  print(42);\n  return 0;\n}\n')
    out = tmp_path / 'prog'
    r = subprocess.run([sys.executable, 'optipass.py', str(p), '--mode', 'learned', '-o', str(out)],
                       cwd=ROOT, capture_output=True, text=True)
    assert r.returncode == 0, r.stderr
    run = subprocess.run([str(out)], capture_output=True, text=True)
    assert run.stdout.strip() == '42'
