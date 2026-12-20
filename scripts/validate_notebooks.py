"""Check that every notebook in the repo root is valid nbformat JSON with no saved outputs."""
import glob
import sys

import nbformat

bad = 0
for path in sorted(glob.glob("*.ipynb")):
    try:
        nb = nbformat.read(path, as_version=4)
        nbformat.validate(nb)
    except Exception as e:
        bad += 1
        print(f"FAIL {path}: {e}")
        continue
    if any(cell.get("outputs") for cell in nb.cells):
        bad += 1
        print(f"FAIL {path}: has saved outputs (run nbstripout)")
        continue
    print(f"OK   {path}")
sys.exit(1 if bad else 0)
