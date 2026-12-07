#!/bin/bash
pytest -rA --doctest-modules --doctest-glob '*.py,*.rst' --cov=scrapy_splash README.rst scrapy_splash tests
