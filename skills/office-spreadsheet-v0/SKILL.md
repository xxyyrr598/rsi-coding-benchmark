---
name: office-spreadsheet-v0
description: Produce or repair an Excel workbook while keeping formulas, formats and unrelated cells intact.
---

# Spreadsheet editing

1. Load the workbook and map its sheets: headers, data ranges, formulas, number formats, merged cells, defined names, conditional formatting. Identify which ranges the request targets.
2. Prefer formulas over hard-coded values when the task asks for a computed or "dynamic" result, and keep them recalculable in a real spreadsheet engine.
3. When inserting or removing rows/columns or sheets, verify that references, formats and formulas elsewhere still point at the right cells.
4. Save to the requested path, then reload and check: written cells correct, untouched cells and styles unchanged, sheet order as required. State the formula text and the computed expectation explicitly.
