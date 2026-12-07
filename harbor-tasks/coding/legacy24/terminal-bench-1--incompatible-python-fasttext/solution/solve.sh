#!/bin/bash
set -e
# Converted from upstream ordered terminal commands; no reference content added.
# Upstream step 1
ls
# Upstream step 2
sed -i 's/np.array(probs, copy=False)/np.asarray(probs)/g' /usr/local/lib/python3.13/site-packages/fasttext/FastText.py
