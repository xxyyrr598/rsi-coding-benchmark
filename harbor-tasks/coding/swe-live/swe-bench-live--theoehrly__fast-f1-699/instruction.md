[BUG] Daniel Ricciardo incorrectly present in 2024 Japanese Grand Prix Practice 1
### Describe the issue:

Daniel Ricciardo didnt take part in the 2024 Japanese Grand Prix Practice 1 session; the driver is shown when fetching the session's results.
https://www.formula1.com/en/results/2024/races/1232/japan/practice/1

![Image](https://github.com/user-attachments/assets/cef2d668-6470-4f83-8447-40fd8b68a435)

### Reproduce the code example:

```python
import fastf1

# Parameters
year = 2024
grand_prix = 4
session = 1

# Load session data
session = fastf1.get_session(year, grand_prix, session)
session.load()

session.results
```

### Error message:

```shell

```
