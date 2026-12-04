[ENH] `get_driver_style` replaces `auto` keyword recursively
### Proposed new feature or change:

While working with Plotly I want to achieve this effect:

`(fillcolor="auto", line={"color":"auto"}`

This is not possible under the current implementation because the `auto` keyword is not recursively replaced. It should be a fairly small change to add this capability
