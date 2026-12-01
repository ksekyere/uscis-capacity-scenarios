# compile_uscis_reports.R
# Combines USCIS's quarterly "All Forms" reports, FY2013 to FY2026, into
#   data/raw/as_of_june_2026_pending_uscis_applications.csv
# which pipeline/build_data.py then prepares for the dashboard.
#
# Before running:
#   1. Download each report listed in REPORTS below from USCIS Immigration and
#      Citizenship Data: https://www.uscis.gov/tools/reports-and-studies/immigration-and-citizenship-data
#      The report is "Number of Service-wide Forms by Fiscal Year To-Date, Quarter, and
#      Form Status" (the quarterly "All Forms" report). Use the fourth-quarter report for
#      each fiscal year, and the latest quarter for the current year.
#   2. Save them in data/raw/uscis_reports/ with the file names below (rename if needed).
#   FY2014, FY2019 and FY2020 were published only as PDF. Their tables, converted to CSV and
#   corrected by hand, are included in compile/pdf_tables/, so those three reports do not
#   need downloading. compile/pdf_to_csv.py shows how the first drafts were extracted.
#
# Run from the repository folder:
#   Rscript compile/compile_uscis_reports.R

source("compile/functions.R")

REPORTS_DIR <- "data/raw/uscis_reports"   # reports you download (ignored by git)
PDF_DIR     <- "compile/pdf_tables"       # FY2014, FY2019, FY2020, included in the repo
OUT_CSV     <- "data/raw/as_of_june_2026_pending_uscis_applications.csv"

# One row per fiscal year: the report file and the reader for its layout.
# FY2026 covers October 2025 to June 30, 2026 (third quarter).
REPORTS <- tribble(
  ~fiscal_year, ~file,                                         ~reader,
  2013,         "AllForm-2013Q4.csv",                          read_layout_2018,
  2014,         "fy2014_cleaned.csv",                          read_layout_pdf,
  2015,         "all_forms_performancedata_fy2015_qtr4.csv",   read_layout_2018,
  2016,         "all_forms_performancedata_fy2016_qtr4.csv",   read_layout_2016,
  2017,         "Quarterly_All_Forms_FY17Q4.csv",              read_layout_2018,
  2018,         "Quarterly_All_Forms_FY18Q4.csv",              read_layout_2018,
  2019,         "fy2019_cleaned.csv",                          read_layout_pdf,
  2020,         "fy2020_cleaned.csv",                          read_layout_pdf,
  2021,         "Quarterly_All_Forms_FY2021Q4.csv",            read_layout_2021,
  2022,         "Quarterly_All_Forms_FY2022_Q4.csv",           read_layout_2022,
  2023,         "quarterly_all_forms_fy2023_q4.csv",           read_layout_2023,
  2024,         "quarterly_all_forms_fy2024_q4.xlsx",          read_layout_2024,
  2025,         "quarterly_all_forms_fy2025_q4_v1.xlsx",       read_layout_2024,
  2026,         "quarterly_all_forms_fy2026_q3_v1.xlsx",       read_layout_2026
)

# Stop early, listing every missing file, rather than failing partway through
from_pdf <- REPORTS$fiscal_year %in% c(2014, 2019, 2020)
paths    <- file.path(ifelse(from_pdf, PDF_DIR, REPORTS_DIR), REPORTS$file)
missing  <- paths[!file.exists(paths)]
if (length(missing) > 0) {
  stop("These files are missing:\n  ",
       paste(missing, collapse = "\n  "),
       "\nSee the instructions at the top of this script.", call. = FALSE)
}

# Read each report with its layout's reader and tag it with its fiscal year
by_year <- lapply(seq_len(nrow(REPORTS)), function(i) {
  REPORTS$reader[[i]](paths[i]) |>
    mutate(fiscal_year = as.integer(REPORTS$fiscal_year[i]))
})

pending_applications <- bind_rows(rev(by_year)) |>
  clean_form_names() |>
  categorize_forms() |>
  select(form, description, forms_received, approved, denied, total_completed,
         pending, fiscal_year, app_category) |>
  arrange(app_category, desc(fiscal_year), form)

# If a compiled file already exists, report whether the new one matches it
if (file.exists(OUT_CSV)) {
  previous <- read.csv(OUT_CSV)
  check <- all.equal(previous, as.data.frame(pending_applications), check.attributes = FALSE)
  if (isTRUE(check)) {
    message("Matches the existing compiled file.")
  } else {
    message("Differs from the existing compiled file:\n  ", paste(check, collapse = "\n  "))
  }
}

write.csv(pending_applications, OUT_CSV, row.names = FALSE)
message("Wrote ", nrow(pending_applications), " rows to ", OUT_CSV)
