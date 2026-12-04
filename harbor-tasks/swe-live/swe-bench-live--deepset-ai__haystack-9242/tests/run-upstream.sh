#!/bin/bash
pytest --cov-report xml:coverage.xml --cov="haystack" -m "not integration" -rA
