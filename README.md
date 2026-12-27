# OptiPass: Mini-C compiler with learning-guided LLVM pass ordering

OptiPass compiles a small C subset (Mini-C) to a native executable. It chooses the LLVM optimization pass sequence and checks the output against the unoptimized (-O0) program. If the check fails, it falls back to `-Oz`.

Course: Compiler Construction (Lab), Iqra University, BS-CS.

## Pipeline
source (.mc) -> lexer.py -> parse.py (AST) -> semantic.py -> codegen.py (LLVM IR via llvmlite) -> pass selection (optipass.py) -> guard -> opt -> clang -> executable

## Setup (Ubuntu / WSL 2)
```
python3 -m venv ~/optipass-env
source ~/optipass-env/bin/activate
sudo apt install -y llvm-21 clang-21    # ya llvm/clang jo available ho
pip install -r requirements.txt
```

## Usage
```
python3 optipass.py prog.mc --mode oz -o prog        # -Oz pipeline
python3 optipass.py prog.mc --mode learned -o prog   # learned mode (abhi -Oz)
./prog
```
Debug flags: `--dump-tokens`, `--dump-ast`, `--dump-ir`.

## Tests
```
pytest tests/ -v
```

## Experiments
```
python3 ga.py 30 10 12      # GA training dataset -> dataset/ga_dataset.csv
python3 eval.py             # held-out evaluation -> dataset/eval.csv
```

## Results (summary)
- 10 held-out Mini-C programs: 10/10 outputs correct.
- Average reduction vs -O0: -O2 39.2%, -Oz 39.2%, learned 39.2%.
- GA on 30 training programs found no sequence better than -Oz.
- The proposal's 3-8% gain over -Oz was not reached. See the report for details.

## Repository layout
| File | Purpose |
|---|---|
| lexer.py, parse.py, semantic.py, codegen.py | front end and IR generation |
| dataset.py | random Mini-C generator, features, build and measurement |
| baseline.py | -O0, -O2, -Oz comparison |
| ga.py | genetic-algorithm pass search |
| optipass.py | CLI, pass selection, correctness guard |
| eval.py | held-out evaluation |
| tests/test_pipeline.py | pytest tests |
| dataset/ | CSV results |

## Limitations
- 14 static features (proposal planned 56).
- No trained model yet; `predict()` returns -Oz.
- Semantic errors have no line numbers.
- `&&` and `||` are not short-circuit.

## Team
- Love Kumar (Leader, roll 72294)
- Member 2: [name, roll]
- Member 3: [name, roll]
- Member 4: [name, roll]
- Member 5: [name, roll]

## Report and presentation
- Final report: OptiPass_Final_Report.docx
- Pitch deck: OptiPass_Pitch.pptx

## License
MIT. LLVM (Apache 2.0 with LLVM exception), CompilerGym (MIT) and scikit-learn (BSD) are used under their licences.
