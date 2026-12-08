#!/bin/bash
pytest pvlib --cov=./ --cov-report=xml --ignore=pvlib/tests/iotools -rA
