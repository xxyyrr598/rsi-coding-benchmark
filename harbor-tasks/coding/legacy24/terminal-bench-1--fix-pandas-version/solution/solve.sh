#!/bin/bash
set -e
# Converted from upstream ordered terminal commands; no reference content added.
# Upstream step 1
python -c "import pandas as pd; print(f'Current pandas version: {pd.__version__}')"
# Upstream step 2
pip install pandas==2.0.0 pyarrow==14.0.0
# Upstream step 3
python -c "import pandas as pd; print(f'Updated pandas version: {pd.__version__}')"
