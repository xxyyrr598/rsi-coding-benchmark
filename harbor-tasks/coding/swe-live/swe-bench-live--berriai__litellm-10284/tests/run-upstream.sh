#!/bin/bash
poetry run pytest tests/litellm -x -vv -n 4 -rA
