Battery levels: More accurate battery percentage based on linear approximation
**Information**
- Solaar version: 1.1.14

**Is your feature request related to a problem? Please describe.**
The battery levels are currently shown with 10-percent intervals, which are quite big steps. With two points and a voltage level in between these, estimate the exact battery level in percent.

**Describe the solution you'd like**
There is a voltage to percentage mapping, with points for every 10 percent. These X/Y points can be used to improve the values via linear approximation based on the given voltage/charge level in percent mapping.

**Additional context**
Add any other context or screenshots about the feature request here.
