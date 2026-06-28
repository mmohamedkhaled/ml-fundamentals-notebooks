# AGENTS.md

Operating notes for AI agents (and humans) working in this repository.

## Project shape
A collection of standalone, educational Jupyter notebooks (`0*.ipynb`) covering
ML fundamentals. No package, no `src/` — each notebook is self-contained and
shares state only within itself.

## Commands to run before declaring work done

```bash
# 1. Lint (bug-focused; configured in pyproject.toml; lints *.ipynb too).
ruff check .

# 2. Validate notebook JSON.
python3 - <<'PY'
import glob, nbformat, sys
bad = 0
for p in sorted(glob.glob("*.ipynb")):
    try: nbformat.validate(nbformat.read(p, as_version=4))
    except Exception as e: bad += 1; print("FAIL", p, e)
sys.exit(bad)
PY

# 3. Smoke-run the offline notebooks (no creds/network needed).
TF_CPP_MIN_LOG_LEVEL=3 jupyter nbconvert --to notebook --execute --inplace \
  --ExecutePreprocessor.timeout=300 01_python_numpy_matplotlib.ipynb 04_knn_digits.ipynb
```

## Running individual notebooks
- 01, 04 — run with the deps in `requirements.txt` (numpy/scipy/matplotlib/sklearn).
- 03 — auto-downloads Census-Income from UCI on first run (public, no creds).
- 02 — needs `houses_Madrid.csv` via Kaggle creds (cannot run in CI/sandbox without them).
- 05–07 — need `tensorflow`; auto-download MNIST on first run.

## Conventions
- Edit notebook JSON carefully: match exact whitespace (notebooks use mixed
  indentation in `source` arrays). When unsure, print `repr()` of the target
  line before editing.
- Keep notebook `outputs` empty (CI/pre-commit strips them via `nbstripout`).
- Never commit data files or model artifacts (`*.keras`, `*.h5`,
  `houses_Madrid.csv`, `census-income.*`) — all gitignored.
- Lint policy is intentionally lenient on style (E501/E402 off, F811 off for
  notebooks) and strict on bugs (F/B/UP). Don't loosen it without reason.

## Known environment notes
- On PEP-668 (externally-managed) systems use `pip install --break-system-packages`
  or a venv. `tensorflow`'s wheel is large (~570 MB) and can fail on flaky links
  — download it with `wget -c` (resume) and `pip install <wheel>` if `pip` times out.
