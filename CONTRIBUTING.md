# Contributing to ML Notebooks

Thanks for contributing! This guide covers setup, running the notebooks, and the
quality checks CI enforces on every pull request.

## 1. Setup

```bash
git clone https://github.com/mmohamedkhaled/ml-fundamentals-notebooks.git
cd ml-fundamentals-notebooks

python -m venv .venv
source .venv/bin/activate          # Windows: .venv\Scripts\activate

pip install -r requirements.txt            # notebook runtime deps
pip install -r requirements-dev.txt        # lint / CI tooling (ruff, nbconvert, ...)
pre-commit install                         # optional: run checks on every commit
```

## 2. Running the notebooks

Each notebook is self-contained. Most fetch their own data on first run:

| Notebook | Dataset | Needs |
|----------|---------|-------|
| 01 | — (generated data) | nothing |
| 02 | Madrid real-estate | Kaggle credentials (see [README → Datasets](README.md#datasets)) |
| 03 | Census-Income (KDD) | internet (auto-download from UCI) |
| 04 | scikit-learn `digits` | nothing |
| 05–07 | Keras `mnist` | internet (auto-download) |

```bash
jupyter notebook
```

## 3. Quality checks (what CI runs)

Run these locally before pushing — they mirror `.github/workflows/ci.yml`:

```bash
# Lint notebooks + repo (bug-focused: pyflakes, bugbear, pyupgrade).
ruff check .

# Validate every notebook is well-formed nbformat JSON.
python - <<'PY'
import glob, nbformat, sys
bad = 0
for p in sorted(glob.glob("*.ipynb")):
    try:
        nbformat.validate(nbformat.read(p, as_version=4))
    except Exception as e:
        bad += 1; print("FAIL", p, e)
sys.exit(bad)
PY

# Smoke-run the credential-free notebooks top-to-bottom.
jupyter nbconvert --to notebook --execute --inplace \
  --ExecutePreprocessor.timeout=300 01_python_numpy_matplotlib.ipynb 04_knn_digits.ipynb
```

Notes on the lint policy (see [`pyproject.toml`](pyproject.toml)):

- It targets **bugs**, not style: pyflakes (`F`), bugbear (`B`), pyupgrade (`UP`),
  and a subset of pycodestyle (`E`).
- `E501` (line length) and `E402` (imports not at top) are ignored, since they
  conflict with notebook authoring.
- `F811` (re-import across cells) is ignored for `*.ipynb` — re-importing is
  idiomatic in notebooks.

## 4. Committing

- **Notebook outputs must be stripped.** `nbstripout` (via pre-commit) handles
  this automatically; manually you can run `nbstripout <notebook>.ipynb`.
- **Never commit** datasets (`houses_Madrid.csv`, `census-income.*`) or trained
  model artifacts (`*.keras`, `*.h5`). They are gitignored — see `.gitignore`.
- **Never commit** Kaggle credentials (`kaggle.json`) or any secrets.

## 5. Pull request checklist

See [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md). In
short: notebooks run top-to-bottom, outputs are stripped, no large/secret files,
and CI is green.
