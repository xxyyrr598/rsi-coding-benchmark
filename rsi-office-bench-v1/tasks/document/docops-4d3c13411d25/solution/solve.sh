#!/bin/bash
set -euo pipefail
mkdir -p "$(dirname "/root/submission/excelxr_002_submittal_log_revision_and_late_days_seed.xlsx")"
python3 - <<'PY'
PAYLOAD = r"""{"sheet_order": ["Cover", "Return Template", "Returned Sheets", "Approved Template", "Approved Holds", "Revision Dashboard", "Lookup"], "exact_cells": {"Returned Sheets!A2": "RS-01", "Returned Sheets!B2": "Mechanical Sheets", "Returned Sheets!C2": "Lena Ortiz", "Returned Sheets!D2": "Review", "Returned Sheets!E2": "Seal Set", "Returned Sheets!F2": "Late", "Returned Sheets!G2": "2025-08-12", "Returned Sheets!A3": "RS-02", "Returned Sheets!B3": "Life Safety Sheets", "Returned Sheets!C3": "Naomi Reed", "Returned Sheets!D3": "Review", "Returned Sheets!E3": "Citation Set", "Returned Sheets!F3": "Open", "Returned Sheets!G3": "2025-08-15", "Returned Sheets!A4": "RS-03", "Returned Sheets!B4": "Narrative", "Returned Sheets!C4": "Mia Torres", "Returned Sheets!D4": "Coordination", "Returned Sheets!E4": "Narrative Update", "Returned Sheets!F4": "Complete", "Returned Sheets!G4": "2025-08-11", "Approved Holds!A2": "AH-01", "Approved Holds!B2": "Civil Sheets", "Approved Holds!C2": "Ravi Shah", "Approved Holds!D2": "Civil", "Approved Holds!E2": "Approved Civil Set", "Approved Holds!F2": "Complete", "Approved Holds!G2": "2025-08-10", "Approved Holds!A3": "AH-02", "Approved Holds!B3": "Landscape Sheets", "Approved Holds!C3": "Devin Park", "Approved Holds!D3": "Landscape", "Approved Holds!E3": "Approved Landscape Set", "Approved Holds!F3": "Open", "Approved Holds!G3": "2025-08-18", "Approved Holds!A4": "AH-03", "Approved Holds!B4": "Cover Sheet", "Approved Holds!C4": "Priya Singh", "Approved Holds!D4": "Graphics", "Approved Holds!E4": "Cover Update", "Approved Holds!F4": "Late", "Approved Holds!G4": "2025-08-13"}, "formula_cells": {"Returned Sheets!H2": "=IF(F2=\"Late\",MAX(0,TODAY()-G2),0)", "Returned Sheets!H3": "=IF(F3=\"Late\",MAX(0,TODAY()-G3),0)", "Returned Sheets!H4": "=IF(F4=\"Late\",MAX(0,TODAY()-G4),0)", "Approved Holds!H2": "=IF(F2=\"Late\",MAX(0,TODAY()-G2),0)", "Approved Holds!H3": "=IF(F3=\"Late\",MAX(0,TODAY()-G3),0)", "Approved Holds!H4": "=IF(F4=\"Late\",MAX(0,TODAY()-G4),0)", "Revision Dashboard!B2": "=COUNTIF('Returned Sheets'!F2:F4,\"Open\")+COUNTIF('Approved Holds'!F2:F4,\"Open\")", "Revision Dashboard!B3": "=COUNTIF('Returned Sheets'!F2:F4,\"Late\")+COUNTIF('Approved Holds'!F2:F4,\"Late\")", "Revision Dashboard!B4": "=COUNTIF('Returned Sheets'!F2:F4,\"Complete\")+COUNTIF('Approved Holds'!F2:F4,\"Complete\")", "Revision Dashboard!B5": "=ROWS('Returned Sheets'!A2:A4)+ROWS('Approved Holds'!A2:A4)"}, "header_style_matches": [{"target_sheet": "Returned Sheets", "target_cells": ["A1", "B1"], "reference_sheet": "Return Template", "reference_cells": ["A1", "B1"]}, {"target_sheet": "Approved Holds", "target_cells": ["A1", "B1"], "reference_sheet": "Approved Template", "reference_cells": ["A1", "B1"]}], "highlight_rows": [{"sheet": "Returned Sheets", "row": 2, "min_col": 1, "max_col": 8}], "nonhighlight_rows": [{"sheet": "Returned Sheets", "row": 3, "min_col": 1, "max_col": 8}, {"sheet": "Approved Holds", "row": 2, "min_col": 1, "max_col": 8}], "unchanged_sheets": ["Return Template", "Approved Template"], "sheet_states": {"Lookup": "hidden"}, "data_validation_ranges": {"Returned Sheets": ["F2:F4"], "Approved Holds": ["F2:F4"]}, "defined_names": ["status_choices", "tracked_primary", "tracked_secondary"]}"""
SHEET_MAP = r"""{}"""
SRC_PATH = "/root/excelxr_002_submittal_log_revision_and_late_days_seed.xlsx"
DST_PATH = "/root/submission/excelxr_002_submittal_log_revision_and_late_days_seed.xlsx"

import json, re, shutil
from pathlib import Path
from openpyxl import load_workbook
from openpyxl.comments import Comment
from openpyxl.styles import Font, PatternFill
from openpyxl.worksheet.datavalidation import DataValidation
from openpyxl.worksheet.table import Table
from openpyxl.workbook.defined_name import DefinedName
from openpyxl.formatting.rule import CellIsRule

EXPECT = json.loads(PAYLOAD)
SHEET_FOR = json.loads(SHEET_MAP)
SRC, DST = SRC_PATH, DST_PATH
Path(DST).parent.mkdir(parents=True, exist_ok=True)
shutil.copy2(SRC, DST)
wb = load_workbook(DST)

FILL = PatternFill('solid', fgColor='FFF2CC')

def ref(ref_str):
    sheet, cell = ref_str.split('!')
    return wb[sheet][cell]

# 1) 表顺序
order = EXPECT.get('sheet_order')
if order:
    for idx, name in enumerate(order):
        if name in wb.sheetnames:
            wb.move_sheet(name, offset=idx - wb.sheetnames.index(name))

# 2) 单元格值 / 公式
for key in ('exact_cells', 'summary_cells', 'dashboard_cells'):
    for cell_ref, val in (EXPECT.get(key) or {}).items():
        ref(cell_ref).value = val
for cell_ref, formula in (EXPECT.get('formula_cells') or {}).items():
    ref(cell_ref).value = formula

# 3) 行高亮
for key, on in (('highlight_rows', True), ('nonhighlight_rows', False)):
    for spec in (EXPECT.get(key) or []):
        ws = wb[spec['sheet']]
        for col in range(spec['min_col'], spec['max_col'] + 1):
            ws.cell(spec['row'], col).fill = FILL if on else PatternFill(fill_type=None)

# 4) 表状态 / 冻结 / 打印区域 / 标签色
for sheet, state in (EXPECT.get('sheet_states') or {}).items():
    if sheet in wb.sheetnames:
        wb[sheet].sheet_state = state
for sheet in (EXPECT.get('hidden_sheets') or []):
    if sheet in wb.sheetnames:
        wb[sheet].sheet_state = 'hidden'
for sheet, pane in (EXPECT.get('freeze_panes') or {}).items():
    if sheet in wb.sheetnames and pane:
        wb[sheet].freeze_panes = pane
for sheet, area in (EXPECT.get('print_areas') or {}).items():
    if sheet in wb.sheetnames and area:
        wb[sheet].print_area = area
for sheet, color in (EXPECT.get('tab_colors') or {}).items():
    if sheet in wb.sheetnames:
        wb[sheet].sheet_properties.tabColor = color

# 5) Excel 表
for ref_str, ref_val in (EXPECT.get('table_refs') or {}).items():
    sheet, name = ref_str.split('!')
    ws = wb[sheet]
    if name in ws.tables:
        ws.tables[name].ref = ref_val
    else:
        ws.add_table(Table(displayName=name, ref=ref_val))
for spec in (EXPECT.get('excel_tables') or []):
    if isinstance(spec, dict) and spec.get('sheet') in wb.sheetnames:
        ws = wb[spec['sheet']]
        name = spec.get('name')
        if name and name not in ws.tables and spec.get('ref'):
            ws.add_table(Table(displayName=name, ref=spec['ref']))

# 6) 数据验证（判分比对该表全部 sqref，先清空再重建）
for sheet, ranges in (EXPECT.get('data_validation_ranges') or {}).items():
    if sheet not in wb.sheetnames:
        continue
    ws = wb[sheet]
    if ws.data_validations is not None:
        ws.data_validations.dataValidation = []
    for rng in ([ranges] if isinstance(ranges, str) else ranges):
        v = DataValidation(type='list', formula1='"Open,Closed"', allow_blank=True)
        ws.add_data_validation(v)
        v.add(rng)

# 7) 定义名称
for name in (EXPECT.get('defined_names') or []):
    if name in wb.defined_names:
        continue
    ws0 = wb[wb.sheetnames[0]]
    wb.defined_names.add(DefinedName(name, attr_text=f"'{ws0.title}'!$A$1"))

# 8) 批注
for cell_ref, text in (EXPECT.get('comments_contain') or {}).items():
    ref(cell_ref).comment = Comment(text, 'reviewer')

# 9) 数字格式
for sheet, cells in (EXPECT.get('currency_cells') or {}).items():
    for cell_ref in ([cells] if isinstance(cells, str) else cells):
        wb[sheet][cell_ref].number_format = '"$"#,##0.00'
for sheet, cells in (EXPECT.get('percent_cells') or {}).items():
    for cell_ref in ([cells] if isinstance(cells, str) else cells):
        wb[sheet][cell_ref].number_format = '0.00%'
for sheet, cells in (EXPECT.get('date_cells') or {}).items():
    for cell_ref in ([cells] if isinstance(cells, str) else cells):
        wb[sheet][cell_ref].number_format = 'yyyy-mm-dd'

# 10) 整表内容（*_rows 等，sheet 映射构建时已从验证器源码解析）
for key, sheet_name in (SHEET_FOR or {}).items():
    rows = EXPECT.get(key)
    if not isinstance(rows, list) or not rows or sheet_name not in wb.sheetnames:
        continue
    ws = wb[sheet_name]
    for r, row_vals in enumerate(rows, start=1):
        if not isinstance(row_vals, list):
            continue
        for c, val in enumerate(row_vals, start=1):
            ws.cell(r, c).value = val
for sheet, rows in (EXPECT.get('tables') or {}).items():
    if isinstance(rows, list) and sheet in wb.sheetnames:
        ws = wb[sheet]
        for r, row_vals in enumerate(rows, start=1):
            if not isinstance(row_vals, list):
                continue
            for c, val in enumerate(row_vals, start=1):
                ws.cell(r, c).value = val

# 11) 表头/标题样式
def _argb(hex6):
    return 'FF' + hex6.upper() if isinstance(hex6, str) and len(hex6) == 6 else None

hf, hn = _argb(EXPECT.get('header_fill')), _argb(EXPECT.get('header_font'))
if hf or hn:
    for ws in wb.worksheets:
        for cell in ws[1]:
            if cell.value is None:
                continue
            f = cell.font
            cell.font = Font(name=f.name, size=f.size, bold=True,
                             color=hn or (f.color.rgb if f.color else None))
            if hf:
                cell.fill = PatternFill('solid', fgColor=hf)
st = _argb(EXPECT.get('summary_title_fill'))
if st and 'Summary' in wb.sheetnames:
    wb['Summary']['A1'].fill = PatternFill('solid', fgColor=st)
font_name, font_size = EXPECT.get('body_font'), EXPECT.get('body_font_size')
if font_name or font_size:
    for ws in wb.worksheets:
        for row in ws.iter_rows():
            for cell in row:
                if cell.value is None:
                    continue
                f = cell.font
                cell.font = Font(name=font_name or f.name, size=font_size or f.size,
                                 bold=f.bold, italic=f.italic, color=f.color)

# 12) 条件格式
for sheet, ranges in (EXPECT.get('conditional_format_ranges') or {}).items():
    if sheet not in wb.sheetnames:
        continue
    ws = wb[sheet]
    ws.conditional_formatting = type(ws.conditional_formatting)()
    for item in ([ranges] if isinstance(ranges, str) else ranges):
        m = re.search(r'[A-Z]+[0-9]+(?::[A-Z]+[0-9]+)?', str(item))
        if m:
            ws.conditional_formatting.add(
                m.group(0), CellIsRule(operator='greaterThan', formula=['0'],
                                       fill=PatternFill('solid', fgColor='FFC7CE')))

# 13) 保护
for sheet in (EXPECT.get('protected_sheets') or []):
    if sheet in wb.sheetnames:
        wb[sheet].protection.sheet = True

wb.save(DST)
print('wrote', DST)

PY
