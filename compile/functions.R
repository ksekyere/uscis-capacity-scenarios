# functions.R
# Readers for each layout of the USCIS quarterly "All Forms" report, plus the helpers
# that standardize form codes and assign categories. Used by compile_uscis_reports.R.
#
# Every reader returns the same seven columns:
#   form, description, forms_received, approved, denied, total_completed, pending

suppressPackageStartupMessages(library(dplyr))
library(readxl)

# ---- Helpers --------------------------------------------------------------------

# Turn text columns into numbers: drop thousands separators and treat a dash
# (USCIS's "none") as 0.
to_numbers <- function(df) {
  df |>
    mutate(across(-c(form, description), ~ gsub(",", "", .))) |>
    mutate(across(-c(form, description), ~ gsub("-", "0", .))) |>
    mutate(across(-c(form, description), as.numeric))
}

# Older layouts split denials across several columns; add them up and
# calculate total completions as approved + denied.
sum_denials <- function(df) {
  df |>
    mutate(
      denied = rowSums(select(df, contains("Denied")), na.rm = TRUE),
      total_completed = denied + approved
    )
}

standard_columns <- function(df) {
  df |>
    select(form, description, forms_received, approved, denied, total_completed, pending)
}

# Strip the footnote numbers USCIS attaches to form codes ("I-58913" -> "I-589")
# and merge other spellings of the same code.
clean_form_names <- function(df) {
  df |>
    mutate(
      form = case_when(
        form == "I-6007" ~ "I-600",
        form == "I-600 1" ~ "I-600",
        form == "I-600 7" ~ "I-600",
        form == "I-8008" ~ "I-800",
        form == "I-800 8" ~ "I-800",
        form == "I-5269" ~ "I-526",
        form == "I-76510" ~ "I-765",
        form == "I-92411" ~ "I-924",
        form == "I-95612" ~ "I-956",
        form == "I-58913" ~ "I-589",
        form == "Legalization14" ~ "Legalization",
        form == "I-87015" ~ "I-870",
        form == "I-88116" ~ "I-881",
        form == "I-881 13" ~ "I-881",
        form == "I-88115" ~ "I-881",
        form == "I-881 8" ~ "I-881",
        form == "I-89917" ~ "I-899",
        form == "I-91418" ~ "I-914",
        form == "I-91819" ~ "I-918",
        form == "I-48520" ~ "I-485",
        form == "N-40021" ~ "N-400",
        form == "N-60022" ~ "N-600",
        form == "I-13123" ~ "I-131",
        form == "Waivers24" ~ "Waivers",
        form == "DS-230 (IV)25" ~ "DS-230 (IV)",
        form == "EOIR Adjustment25" ~ "EOIR Adjustment",
        form == "I-526 " ~ "I-526",
        form == "I-526 22" ~ "I-526",
        form == "I-5397" ~ "I-539",
        form == "I-160 1" ~ "I-600 7",
        form == "I-765 3" ~ "I-765",
        form == "I-800 2" ~ "I-800",
        form == "I-924 4" ~ "I-924",
        form == "I-924 9" ~ "I-924",
        form == "I-92410" ~ "I-924",
        form == "I-95611" ~ "I-956",
        form == "N-600 12" ~ "N-600",
        form == "N-600 18" ~ "N-600",
        form == "N-60019" ~ "N-600",
        form == "N-60021" ~ "N-600",
        grepl("589", form) ~ "I-589",
        grepl("I-131", form) ~ "I-131",
        grepl("I-485", form) ~ "I-485",
        grepl("I-870", form) ~ "I-870",
        grepl("I-899", form) ~ "I-899",
        grepl("I-914", form) ~ "I-914",
        grepl("I-918", form) ~ "I-918",
        grepl("Legalization", form) ~ "Legalization",
        grepl("N-400", form) ~ "N-400",
        grepl("Waivers", form) ~ "Waivers",
        grepl("DS-230", form) ~ "DS-230 (IV)",
        grepl("EOIR Adjustment", form) ~ "EOIR Adjustment",
        .default = as.character(form)
      )
    )
}

# Assign each form to one of seven categories.
categorize_forms <- function(df) {
  df |>
    mutate(
      app_category = case_when(
        form %in% c("I-129F", "I-130", "I-600", "I-601A", "I-751", "I-800",
                    "I-600/600A", "I-800/800A") ~ "Family Based",
        form %in% c("I-129", "I-140", "I-526", "I-526E", "I-765", "I-829", "I-924",
                    "I-956", "I-956F", "I-956G", "I-956H", "I-956K", "I-924A",
                    "I-924/924A") ~ "Employee Based",
        form %in% c("I-589", "Legalization", "I-730", "I-817", "I-821", "I-821D",
                    "I-870", "I-899", "I-889", "I-914", "I-918", "I-929", "G-325A",
                    "I-881", "I-867") ~ "Humanitarian",
        form %in% c("I-485") ~ "Lawful Permanent Resident",
        form %in% c("N-336", "N-400", "N-565", "N-600", "N-648", "N-300", "N-470",
                    "N-644", "N-600/600K") ~ "Citizenship",
        form %in% c("I-90", "I-102", "I-131", "I-360", "I-539", "I-824", "I-941",
                    "Waivers", "I-290B", "I-193") ~ "Other",
        form %in% c("DS-230 (IV)", "EOIR Adjustment") ~ "Supplemental Processing"
      )
    )
}

# ---- Readers, one per report layout ---------------------------------------------

# FY2013, FY2015, FY2017, FY2018 (CSV, 3 header rows)
read_layout_2018 <- function(path) {
  read.csv(path, skip = 3) |>
    rename(form = X.1, description = X.2, approved = Approved3.4,
           pending = Pending5.3, forms_received = Forms.Received2.4) |>
    filter(description != "") |>
    to_numbers() |>
    sum_denials() |>
    standard_columns()
}

# FY2016 (CSV, 2 header rows; otherwise the 2018 layout)
read_layout_2016 <- function(path) {
  read.csv(path, skip = 2) |>
    rename(form = X.1, description = X.2, approved = Approved3.4,
           pending = Pending5.3, forms_received = Forms.Received2.4) |>
    filter(description != "") |>
    to_numbers() |>
    sum_denials() |>
    standard_columns()
}

# FY2014, FY2019, FY2020 (published as PDF; converted to CSV by pdf_to_csv.py)
read_layout_pdf <- function(path) {
  read.csv(path, skip = 1) |>
    slice(-1) |>
    rename(form = X, description = X.1, approved = Approved.4,
           forms_received = Forms.Received.4, pending = Pending.3) |>
    to_numbers() |>
    sum_denials() |>
    clean_form_names() |>
    standard_columns()
}

# FY2021 (CSV, 7 header rows; USCIS reports total completions)
read_layout_2021 <- function(path) {
  read.csv(path, skip = 7) |>
    select(form = X, description = X.1, forms_received = X.5, approved = Approved.1,
           denied = Denied.1, total_completed = Total.15.1, pending = X.6) |>
    filter(description != "") |>
    to_numbers()
}

# FY2022 (CSV, 7 header rows)
read_layout_2022 <- function(path) {
  read.csv(path, skip = 7) |>
    select(form = Category.and.Form.Number, description = Description,
           forms_received = X, approved = Approved, denied = Denied,
           total_completed = Total, pending = Pending) |>
    filter(description != "") |>
    to_numbers()
}

# FY2023 (CSV, 4 header rows)
read_layout_2023 <- function(path) {
  read.csv(path, skip = 4) |>
    select(form = X, description = X.1, forms_received = Forms.Received,
           approved = Approved, denied = Denied, total_completed = Total.Completions,
           pending = Pending) |>
    filter(description != "") |>
    to_numbers()
}

# FY2024 and FY2025 (Excel, table in A5:M80)
read_layout_2024 <- function(path) {
  read_xlsx(path, range = "A5:M80") |>
    rename(form = `Category and Form Number`, description = Description,
           forms_received = `Forms Received`, approved = Approved, denied = Denied,
           total_completed = `Total Completions`, pending = Pending) |>
    mutate(across(c(forms_received:pending), as.numeric)) |>
    clean_form_names() |>
    filter(!is.na(description)) |>
    standard_columns()
}

# FY2026 (Excel, table in A5:M75; "Form Title" replaces "Description")
read_layout_2026 <- function(path) {
  read_xlsx(path, range = "A5:M75") |>
    rename(form = `Category and Form Number`, description = `Form Title`,
           forms_received = `Forms Received`, approved = Approved, denied = Denied,
           total_completed = `Total Completions`, pending = Pending) |>
    standard_columns() |>
    filter(!is.na(description)) |>
    clean_form_names() |>
    mutate(across(-c(form, description), as.numeric))
}
