"""Convert the three USCIS reports published only as PDF to CSV.

FY2014, FY2019 and FY2020 "All Forms" reports were published as PDF. This script shows
how the first drafts of their tables were extracted. tabula merges some cells (form codes
in one column run together, for example), so the drafts were corrected by hand; the
corrected tables are in compile/pdf_tables/ and are what compile_uscis_reports.R reads.
You do not need to run this to rebuild the data. It writes drafts, not the corrected files.

Requires Java and tabula-py:  python3 -m pip install tabula-py pandas

Run from the repository folder:
    python3 compile/pdf_to_csv.py
"""
from pathlib import Path

import tabula

REPORTS_DIR = Path("data/raw/uscis_reports")

# PDF file name -> (which table in the PDF holds the data, CSV to write)
PDFS = {
    "all_forms_performancedata_fy2014_qtr4.pdf": (1, "fy2014_draft.csv"),
    "Quarterly_All_Forms_FY2019Q4.pdf": (0, "fy2019_draft.csv"),
    "Quarterly_All_Forms_FY2020Q4.pdf": (0, "fy2020_draft.csv"),
}

for pdf_name, (table_index, csv_name) in PDFS.items():
    pdf_path = REPORTS_DIR / pdf_name
    if not pdf_path.exists():
        raise SystemExit(f"Missing {pdf_path}. Download it from USCIS first (see the README).")
    tables = tabula.read_pdf(str(pdf_path), pages="all")
    tables[table_index].to_csv(REPORTS_DIR / csv_name)
    print(f"Wrote {REPORTS_DIR / csv_name}")
