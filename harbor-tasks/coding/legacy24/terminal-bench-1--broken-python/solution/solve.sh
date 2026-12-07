#!/bin/bash
set -e
# Converted from upstream ordered terminal commands; no reference content added.
# Upstream step 1
python -c "import urllib.request; urllib.request.urlretrieve('https://bootstrap.pypa.io/get-pip.py', 'get-pip.py')"
# Upstream step 2
python get-pip.py
