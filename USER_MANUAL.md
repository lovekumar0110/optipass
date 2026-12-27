# OptiPass User Manual

## 1. Requirements
- Ubuntu 22.04+ ya WSL 2 par Ubuntu
- Python 3.11 ya naya (ye project 3.14 par test hua hai)
- LLVM/clang 17+ (ye project LLVM 21 par test hua hai)

## 2. Installation
1. Virtual environment banayein:
   ```
   python3 -m venv ~/optipass-env
   source ~/optipass-env/bin/activate
   ```
2. Dependencies install karein:
   ```
   pip install -r requirements.txt
   ```
3. Check karein ke `opt` aur `clang` available hain:
   ```
   opt --version
   clang --version
   ```

## 3. Mini-C program likhna
```c
int fact(int n) {
  if (n <= 1) { return 1; }
  return n * fact(n - 1);
}
int main() {
  print(fact(5));
  return 0;
}
```
Support: `int` variables aur arrays, functions aur recursion, `if/else`, `while`, `for`, `return`, `print()`, arithmetic aur relational operators.

## 4. Compile karna
```
python3 optipass.py fact.mc --mode oz -o fact
./fact
```
Output: `120`

| Option | Matlab |
|---|---|
| `--mode oz` | `-Oz` pipeline use karta hai (default) |
| `--mode learned` | `predict()` ki sequence use karta hai (abhi -Oz) |
| `-o NAME` | executable ka naam |

## 5. Debug flags
| Flag | Output |
|---|---|
| `--dump-tokens` | lexer ke tokens |
| `--dump-ast` | parser ka AST |
| `--dump-ir` | LLVM IR (optimize hone se pehle) |

Ye flags use karne par executable nahi banti.

## 6. Guard
Compiler -O0 build ka output reference maanta hai. Selected pass sequence ka output match na kare, ya `opt` fail ho, to `guard: fail, -Oz fallback` likh kar `-Oz` use hota hai.

## 7. Common errors
| Error | Wajah | Hal |
|---|---|---|
| `ParseError` | syntax galat hai | `;`, `{ }`, `( )` check karein |
| `SemError: 'x' is not declared` | variable declare nahi hua | `int x;` pehle likhein |
| `No module named 'llvmlite'` | venv active nahi | `source ~/optipass-env/bin/activate` |
| `Command 'clang' ... returned non-zero` | `.ll` file galat ya missing | `--dump-ir` se IR check karein |

## 8. Experiments
```
python3 ga.py 30 10 12
python3 eval.py
```
Results `dataset/` folder mein CSV ke taur par save hote hain.
