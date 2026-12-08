#!/bin/bash
cat ./scripts/test.sh
poetry run pytest -n auto --cov=datamodel_code_generator --cov-report xml --cov-report term-missing -rA tests
