# ML Notebooks

A collection of hands-on Jupyter notebooks covering the core machine-learning
workflow — from NumPy/Matplotlib fundamentals through linear regression, decision
trees, KNN, and feed-forward neural networks.

## Notebooks

| # | Notebook | Topic |
|---|----------|-------|
| 01 | `01_python_numpy_matplotlib.ipynb` | Python, NumPy & Matplotlib fundamentals |
| 02 | `02_linear_regression.ipynb` | Linear regression (from scratch + scikit-learn) |
| 03 | `03_decision_tree.ipynb` | Decision trees (Madrid housing dataset) |
| 04 | `04_knn_digits.ipynb` | K-Nearest Neighbors on the digits dataset |
| 05 | `05_neural_network_simple.ipynb` | Simple feed-forward neural network |
| 06 | `06_neural_network_128.ipynb` | Neural network with a 128-unit hidden layer |
| 07 | `07_neural_network_deep.ipynb` | Deeper multi-layer neural network |

## Requirements

- Python 3.8+
- See [`requirements.txt`](requirements.txt) for the full dependency list.

## Installation

```bash
# 1. Clone the repository
git clone https://github.com/mmohamedkhaled/ml-fundamentals-notebooks.git
cd ml-fundamentals-notebooks

# 2. (Recommended) create and activate a virtual environment
python -m venv .venv
source .venv/bin/activate   # Windows: .venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt
```

## Usage

Launch Jupyter and open any notebook:

```bash
jupyter notebook
```

Each notebook is self-contained. Data sources by notebook:

| Notebook | Dataset |
|----------|---------|
| 02 | Madrid real-estate (`houses_Madrid.csv`) — auto-downloaded via `kagglehub`, see [Datasets](#datasets) |
| 03 | Census-Income (KDD) dataset — auto-downloaded from UCI, see [Datasets](#datasets) |
| 04 | scikit-learn `digits` (built-in) |
| 05–07 | Keras `mnist` (auto-downloaded on first run) |

## Datasets

To keep the repository lightweight and license-safe, **no data files are shipped**.
Datasets are fetched automatically on first run (an internet connection is required
once); they are cached locally thereafter.

- **Madrid real-estate** (`houses_Madrid.csv`) — used by notebook 02. Downloaded via
  [`kagglehub`](https://github.com/Kaggle/kagglehub) (the official Kaggle client) from the
  [`mirbcb/real-state-madrid`](https://www.kaggle.com/datasets/mirbcb/real-state-madrid)
  dataset. This requires Kaggle credentials to be configured once (see the
  [Kaggle API docs](https://github.com/Kaggle/kaggle-api#api-credentials)). If you prefer,
  download `houses_Madrid.csv` manually and place it next to the notebook — the loader
  will use the local copy automatically.
- **Census-Income (KDD)** — used by notebook 03. Downloaded automatically from the
  [UCI repository](https://archive.ics.uci.edu/dataset/117/census+income+kdd) using only
  the standard library. No credentials or manual download are needed.

> **License note:** these datasets are governed by their own respective licenses, which
> are separate from this project's MIT license. Please review each source's terms before
> redistributing.

## Contributing

Contributions are welcome! See [`CONTRIBUTING.md`](CONTRIBUTING.md) for setup,
the lint/validation checks CI runs (`ruff`, `nbformat`, smoke-runs), and the
pull-request checklist. In short: notebooks must run top-to-bottom, their
outputs must be stripped, and no datasets/secrets should be committed.

## License

This project is licensed under the [MIT License](LICENSE).
