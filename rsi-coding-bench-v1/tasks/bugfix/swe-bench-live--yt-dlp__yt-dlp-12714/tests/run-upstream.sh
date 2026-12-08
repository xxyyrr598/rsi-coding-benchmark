#!/bin/bash
python3 devscripts/run_tests.py --pytest-args '-rA'
python3 devscripts/run_tests.py --pytest-args -rA
python3 devscripts/run_tests.py --pytest-args="-rA"
