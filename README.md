# ML Fundamentals Notebooks

Seven small Jupyter notebooks that walk through core machine learning ideas, from NumPy basics to neural networks.

## The problem

Machine learning tutorials often jump straight to large frameworks. These notebooks build up step by step:
plain Python and NumPy first, then a hand written linear regression, then classic scikit-learn models,
then simple neural networks in Keras. Each notebook stands on its own and fetches its own data.

## How it works

| # | Notebook | What it does | Data |
|---|----------|--------------|------|
| 01 | `01_python_numpy_matplotlib.ipynb` | Lists, dictionaries, strings, NumPy arrays, linear algebra, Matplotlib plots | Random numbers |
| 02 | `02_linear_regression.ipynb` | Predicts house value from median income: grid search and random search written by hand, compared with scikit-learn `LinearRegression` (RMSE) | California housing (scikit-learn) |
| 03 | `03_decision_tree.ipynb` | Decision tree (depth 3) that predicts whether income is above $50K | Census Income (KDD), UCI |
| 04 | `04_knn_digits.ipynb` | k nearest neighbours with k = 1, 3, 5, 7, 9, compared by weighted F1 | scikit-learn digits (8x8 images) |
| 05 | `05_neural_network_simple.ipynb` | Dense network, one hidden layer of 8 units | MNIST |
| 06 | `06_neural_network_128.ipynb` | Dense network, one hidden layer of 128 units | MNIST |
| 07 | `07_neural_network_deep.ipynb` | Dense network, four hidden layers (512, 256, 128, 64) with batch normalization and dropout | MNIST |

Details that apply to all notebooks:

* Random seeds are fixed to 42, so results repeat from run to run.
* Data is split once with `random_state=42`. Notebooks 05 to 07 keep 10% of the MNIST training set
  for validation, save the best model by validation accuracy, and only then score the untouched test set.
* No data files are stored in the repository. Notebooks download data on the first run and cache it locally.

## Install and run

You need Python 3.12 or newer, `make`, and an internet connection for the first run.

```bash
git clone https://github.com/mmohamedkhaled/ml-fundamentals-notebooks.git
cd ml-fundamentals-notebooks
make all
```

`make all` creates a virtual environment in `.venv`, installs the pinned versions from `requirements.txt`
and `requirements-dev.txt` (with every indirect dependency fixed by `constraints.txt`), runs the lint and
notebook checks, and then runs all seven notebooks. No account, key or password is needed.
The executed copies, with all outputs and plots, are written to [`results/`](results/).

Other commands:

| Command | What it does |
|---------|--------------|
| `make install` | Only create `.venv` and install dependencies |
| `make check` | Lint with ruff and validate every notebook |
| `make smoke` | Quick run of notebooks 01 and 04 (no downloads), output in `build/smoke/` |
| `make run` | Run all notebooks and save them with outputs in `results/` |
| `make clean` | Delete `build/` (does not touch `results/`) |

To work in Jupyter instead:

```bash
make install
.venv/bin/jupyter notebook
```

## Results

These numbers come from running `make all` with the exact package versions in `constraints.txt`
(Python 3.12, CPU only, seed 42). The executed notebooks, with every printed number and plot
(training curves, confusion matrices, sample predictions, the decision tree), are in [`results/`](results/)
and can be read directly on GitHub.

**02: Linear regression, California housing (4,128 test rows)** ([full output](results/02_linear_regression.ipynb))

House values are in units of $100,000, so an RMSE of 0.84 is about $84,000.

| Method | θ0 (intercept) | θ1 (slope) | Test RMSE |
|--------|----------------|------------|-----------|
| Baseline: always predict the training mean | | | 1.14 |
| Grid search, 50 x 50 values | 0.45 | 0.43 | 0.84 |
| Grid search, 100 x 100 values | 0.42 | 0.42 | 0.84 |
| Random search, 1,000 trials | 0.57 | 0.40 | 0.84 |
| scikit-learn `LinearRegression` | 0.44 | 0.42 | 0.84 |

All three ways of fitting the line reach the same test RMSE (0.84, as the notebook rounds it to two decimals). The finer grid gets slightly closer to the
scikit-learn solution in training RMSE (0.8362 against 0.8373 for the coarse grid).

**03: Decision tree, Census Income (KDD)** ([full output](results/03_decision_tree.ipynb))

| Evaluation set | Accuracy | Recall for `>50K` | Recall for `≤50K` |
|----------------|----------|-------------------|-------------------|
| 30% split of the training file (59,857 rows) | 0.9450 | 0.17 | 1.00 |
| Official test file (99,762 rows) | 0.9446 | 0.16 | 1.00 |

The most important features are `capital_gains` (0.4874), `occupation_code` (0.2344) and
`weeks_worked_in_year` (0.2331). About 93.8% of rows in the split are `≤50K`, so a model that always predicts
`≤50K` already gets about 0.938 accuracy.

**04: k nearest neighbours, digits (500 test images)** ([full output](results/04_knn_digits.ipynb))

| k | 1 | 3 | 5 | 7 | 9 |
|---|---|---|---|---|---|
| Weighted F1 | 0.9840 | 0.9899 | **0.9940** | 0.9920 | 0.9819 |

**05 to 07: Neural networks, MNIST (10,000 test images)**

| Notebook | Hidden layers | Parameters | Epochs | Test accuracy |
|----------|---------------|------------|--------|---------------|
| [05](results/05_neural_network_simple.ipynb) | 8 | 6,370 | 10 | 0.9270 |
| [06](results/06_neural_network_128.ipynb) | 128 | 101,770 | 10 | 0.9771 |
| [07](results/07_neural_network_deep.ipynb) | 512, 256, 128, 64 with batch norm and dropout | 578,890 | 30 | 0.9827 |

## Limitations

* The decision tree in 03 is only depth 3. It barely beats always predicting `≤50K` and finds only about
  16% to 17% of people earning more than $50K.
* Notebooks 05 to 07 use dense layers on flattened pixels. They ignore the 2D image structure.
* Results come from one seed on one machine. Other hardware or library versions may give slightly different numbers.
* Notebook 02 uses a single feature. In the source data the house values are capped at about 5.0
  ($500,000), which a straight line cannot follow.
* `make` is not available on Windows by default. Use WSL, or follow the manual steps in
  [`CONTRIBUTING.md`](CONTRIBUTING.md).
* The notebooks are teaching material, not a library. There are no unit tests, only lint checks and full runs.

## Next steps

* 03: try a deeper tree or class weights to find more of the `>50K` group.
* 05 to 07: compare with a small convolutional network.
* Report results over several seeds instead of one.
* 02: use all eight features (multiple linear regression) and compare with the single feature model.

## Datasets and license

The code is under the [MIT License](LICENSE). The datasets have their own licenses:
[Census Income (KDD)](https://archive.ics.uci.edu/dataset/117/census+income+kdd) from UCI,
[California housing](https://scikit-learn.org/stable/modules/generated/sklearn.datasets.fetch_california_housing.html) (originally from StatLib) through scikit-learn,
MNIST through Keras, and the digits dataset that ships with scikit-learn.
Check each license before you share the data.

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for how to contribute.
