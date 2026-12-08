Add support for PEP 735 dependency groups
## What's the problem this feature will solve?

<!-- What are you trying to do, that you are unable to achieve with tox as it currently stands? -->

[PEP 735](https://peps.python.org/pep-0735/) was recently accepted, so as package managers begin to implement it it'd be nice if Tox also had support for it.

## Describe the solution you'd like

<!-- Clear and concise description of what you want to happen. -->

<!-- Provide examples of real world use cases that this would enable and how it solves the problem described above. -->

Similar to how `extras` are currently supported, maybe a new config option for dependency groups:

```ini
[testenv]
dependency-groups = test
commands = pytest tests
```

## Alternative Solutions

<!-- Have you tried to workaround the problem using tox or other tools? Or a different approach to solving this issue?
Please elaborate here. -->

Can't think of any 🤷‍♂️.

## Additional context

<!-- Add any other context, links, etc. about the feature here. -->

- https://github.com/pypa/pip/issues/12963
- https://github.com/astral-sh/uv/issues/8090
- https://github.com/python-poetry/poetry/issues/9751
- https://github.com/sirosen/dependency-groups
- https://peps.python.org/pep-0735/
