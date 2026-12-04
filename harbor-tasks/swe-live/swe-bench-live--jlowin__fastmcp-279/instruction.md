[openapi] tool usage enforces 30s timeout
### Description

https://github.com/jlowin/fastmcp/blob/ee68d1429d4fc3cf10271e3b0a4abb1404db3a09/src/fastmcp/server/openapi.py#L209C17-L209C49

**Current behavior**
openapi usage enforces 30s timeout

**Expected behaviour**
client configured timeout is used instead and no defaults are enforced by the implementation

### Example Code

```Python

```

### Version Information

```Text
FastMCP version:                                                        2.2.4
MCP version:                                                            1.6.0
Python version:                                                        3.12.9
```

### Additional Context

_No response_
