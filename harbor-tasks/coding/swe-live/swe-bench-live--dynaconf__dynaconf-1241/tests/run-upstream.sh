#!/bin/bash
pytest -m "not integration" -v -l --tb=short --maxfail=1 -rA tests/
