# One command from a fresh clone:  make all
# Creates .venv, installs pinned dependencies, runs the checks, then runs every
# notebook. Executed copies (with outputs and plots)
# go to results/, which is committed; the notebooks in the root stay output free.

PYTHON ?= python3
VENV   := .venv
BIN    := $(VENV)/bin
OUT    := results
SMOKE_OUT := build/smoke
# Generous timeout/retries: the tensorflow wheel is large (~570 MB).
PIP_FLAGS := --timeout 120 --retries 10

# 01 and 04 need no downloads; the others download public data once (no account needed).
SMOKE_NOTEBOOKS := 01_python_numpy_matplotlib.ipynb 04_knn_digits.ipynb
RUN_NOTEBOOKS   := $(sort $(wildcard 0*.ipynb))

export TF_CPP_MIN_LOG_LEVEL := 3

# record_timing=False keeps run timestamps out of the committed results.
# capture_fd_output=False sends TensorFlow's C++ startup logs to the terminal
# instead of saving them in the notebooks (no flag silences them in TF 2.21).
EXECUTE = $(BIN)/jupyter nbconvert --to notebook --execute \
          --ExecutePreprocessor.timeout=1800 --ExecutePreprocessor.record_timing=False \
          '--ExecutePreprocessor.extra_arguments=["--IPKernelApp.capture_fd_output=False"]'

.PHONY: all install check smoke run clean

all: check run

install: $(VENV)/.installed

$(VENV)/.installed: requirements.txt requirements-dev.txt constraints.txt
	$(PYTHON) -m venv $(VENV)
	$(BIN)/pip install $(PIP_FLAGS) --upgrade pip
	$(BIN)/pip install $(PIP_FLAGS) -r requirements.txt -r requirements-dev.txt -c constraints.txt
	touch $@

check: install
	$(BIN)/ruff check .
	$(BIN)/python scripts/validate_notebooks.py

smoke: install
	$(EXECUTE) --output-dir $(SMOKE_OUT) $(SMOKE_NOTEBOOKS)

run: install
	$(EXECUTE) --output-dir $(OUT) $(RUN_NOTEBOOKS)

clean:
	rm -rf build
