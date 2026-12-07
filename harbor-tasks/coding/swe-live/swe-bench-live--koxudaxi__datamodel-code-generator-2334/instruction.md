[Regression] Not `None` default values for arg_parse override settings in `pyproject.toml`
**Describe the bug**
Regression of https://github.com/koxudaxi/datamodel-code-generator/issues/1027.

Issue has been fixed at the time, but then other parameters with default values have been added.

Affected parameters:
- `--treat-dot-as-module`
- `--use-pendulum`
- `--use-exact-imports`

**To Reproduce**

Set one of these parameres in the `pyproject.toml`

Used commandline:
```
$ datamodel-codegen
```

**Expected behavior**
Parameters should not be ignored.

**Version:**
 - OS: Linux
 - Python version: 3.13
 - datamodel-code-generator version: 0.28.2

**Additional context**
Add any other context about the problem here.
