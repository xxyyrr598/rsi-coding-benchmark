#!/bin/bash
# Reference solution: fill section A of the I-9 template for every employee in
# the personnel CSV and save one PDF per employee under /workspace/i_9_forms.
set -euo pipefail

TPL="/workspace/inputs/i-9.pdf"
CSV="/workspace/inputs/TAC_personell_data.csv"
OUT_DIR="/workspace/i_9_forms"

mkdir -p "$OUT_DIR"

python3 - "$TPL" "$CSV" "$OUT_DIR" <<'PY'
import subprocess
import sys

try:
    from pypdf import PdfReader, PdfWriter
except ImportError:  # pragma: no cover - image ships PyPDF2 only
    subprocess.run([sys.executable, '-m', 'pip', 'install', '--quiet', 'pypdf'],
                   check=True)
    from pypdf import PdfReader, PdfWriter

import pandas as pd

TPL, CSV, OUT_DIR = sys.argv[1], sys.argv[2], sys.argv[3]

df = pd.read_csv(CSV, dtype=str)


def clean(value):
    if value is None or pd.isna(value):
        return ''
    return str(value).strip()


def digits(value):
    return ''.join(ch for ch in clean(value) if ch.isdigit())


def phone(value):
    nums = digits(value)
    return nums[-10:] if len(nums) > 10 else nums


CITIZEN = 'A citizen of the United States'
NATIONAL = 'A noncitizen national of the United States'
PERMANENT = 'A lawful permanent resident'
AUTHORIZED = 'A noncitizen authorized to work'

for _, row in df.iterrows():
    status = clean(row['Citizenship/Immigration Status'])
    a_number = clean(row['USCIS A-Number'])
    passport = clean(row['Foreign Passport Number'])
    country = clean(row['Country of Issuance'])

    values = {
        'Last Name (Family Name)': clean(row['Last Name (Family Name)']),
        'First Name Given Name': clean(row['First Name (Given Name)']),
        'Employee Middle Initial (if any)': clean(row['Middle Initial (if any)']),
        'Employee Other Last Names Used (if any)': clean(row['Other Last Names Used (if any)']),
        'Address Street Number and Name': clean(row['Address (Street Number and Name)']),
        'Apt Number (if any)': clean(row['Apt. Number (if any)']),
        'City or Town': clean(row['City or Town']),
        'State': clean(row['State']),
        'ZIP Code': clean(row['ZIP Code']),
        'Date of Birth mmddyyyy': clean(row['Date of Birth (mm/dd/yyyy)']),
        'US Social Security Number': digits(row['U.S. Social Security Number']),
        'Employees E-mail Address': clean(row["Employee's Email Address"]),
        'Telephone Number': phone(row["Employee's Telephone Number"]),
        '3 A lawful permanent resident Enter USCIS or ANumber': a_number,
        'Exp Date mmddyyyy': clean(row['Expiration Date (mm/dd/yyyy)']),
        'USCIS ANumber': a_number if status == AUTHORIZED else '',
        'Form I94 Admission Number': digits(row['Form I-94 Admission Number']),
        'Foreign Passport Number and Country of IssuanceRow1':
            f'{passport} {country}'.strip() if passport else '',
        'Signature of Employee': clean(row['Signature of Employee']),
        "Today's Date mmddyyy": clean(row["Today's Date (mm/dd/yyyy)"]),
        'CB_1': '/On' if status == CITIZEN else '',
        'CB_2': '/On' if status == NATIONAL else '',
        'CB_3': '/On' if status == PERMANENT else '',
        'CB_4': '/On' if status == AUTHORIZED else '',
    }
    values = {k: v for k, v in values.items() if v}

    writer = PdfWriter(clone_from=PdfReader(TPL))
    writer.update_page_form_field_values(writer.pages[0], values,
                                         auto_regenerate=False)
    out = f"{OUT_DIR}/i-9_{clean(row['First Name (Given Name)'])}_{clean(row['Last Name (Family Name)'])}.pdf"
    with open(out, 'wb') as fh:
        writer.write(fh)

print(f'wrote {len(df)} forms to {OUT_DIR}')
PY
