# Contributing to ML Notebooks

Thanks for contributing! This guide covers setup, running the notebooks, and the
quality checks CI enforces on every pull request.

## 1. Setup

```bash
git clone https://github.com/mmohamedkhaled/ml-fundamentals-notebooks.git
cd ml-fundamentals-notebooks

python3.12 -m venv .venv                   # or simply: make install
source .venv/bin/activate          # Windows: .venv\Scripts\activate

pip install -r requirements.txt -c constraints.txt       # notebook runtime deps (exact versions)
pip install -r requirements-dev.txt -c constraints.txt   # lint / CI tooling (ruff, nbconvert, ...)
pre-commit install                         # optional: run checks on every commit
```

## 2. Running the notebooks

Each notebook is self-contained. Most fetch their own data on first run:

| Notebook | Dataset | Needs |
|----------|---------|-------|
| 01 | — (generated data) | nothing |
| 02 | California housing (scikit-learn) | internet (auto-download, no account) |
| 03 | Census-Income (KDD) | internet (auto-download from UCI) |
| 04 | scikit-learn `digits` | nothing |
| 05–07 | Keras `mnist` | internet (auto-download) |

```bash
jupyter notebook
```

## 3. Quality checks (what CI runs)

Run these locally before pushing. They mirror `.github/workflows/ci.yml`:

```bash
make check   # ruff + validate every notebook (well formed, no saved outputs)
make smoke   # execute notebooks 01 and 04 (no downloads needed)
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
- **Never commit** datasets (`census-income.*`) or trained
  model artifacts (`*.keras`, `*.h5`). They are gitignored — see `.gitignore`.
- **Never commit** credentials or any other secrets.

## 5. Pull request checklist

See [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md). In
short: notebooks run top-to-bottom, outputs are stripped, no large/secret files,
and CI is green.
