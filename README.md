# USCIS Capacity Scenarios

An interactive dashboard of U.S. Citizenship and Immigration Services (USCIS) caseloads, fiscal years 2013 to 2026, with scenarios for the pending caseload through FY2030.

**Live dashboard:** https://ksekyere.github.io/uscis-capacity-scenarios/

It is built first for migrants and immigrants who apply to USCIS, and for the researchers, advocates and policymakers who work on the system: to see, quickly and transparently, whether USCIS processing keeps pace with the applications it receives, and how the backlog could change under different assumptions about demand and processing capacity. The project began as a way to understand the stresses on the US immigration system and how many applicants may be in limbo: for many, a USCIS decision is also the gate to public support, since most federal benefits for noncitizens depend on holding a green card or another eligible status, a group the 2025 reconciliation law narrowed further. It shows the caseload for everyone who applies, not how long any one application will take; the page links to USCIS's own processing times, fee calculator, naturalization eligibility tool and case status tool for that.

## What the dashboard shows

The page has two views, each with its own link so it can be shared directly:

- **USCIS caseload** (`#findings`). One selector chooses the scope: all forms, a USCIS category (citizenship, permanent residence, family-based, employment-based, humanitarian, other, supplemental processing) or a single form. Every section in this view follows it.
- **Asylum & global context** (`#context`). Asylum demand, countries of origin, displacement and population data from the UN, World Bank and UCDP. It does not change with the selector, and links back to the asylum and humanitarian forms in the caseload view.

| Section | Question it answers |
|---|---|
| Findings | How large is the pending caseload, how long would it take to clear, and how has the processing pace changed? |
| Caseload | How many applications were received, completed and left pending each year? |
| Capacity | Is processing keeping up (completed per 100 received), and how many months of work are in the backlog? Which years show changes in pending that receipts and completions don't explain? |
| Scenarios | Where could the pending caseload be by FY2030 under different growth rates for receipts and completions? |
| Asylum demand | What would affirmative asylum filings (I-589) be if they followed global asylum claims, and what would that mean for the asylum backlog? |
| Citizenship | How are naturalization (N-400) and the forms that lead to it (I-130, I-485, I-751) moving? N-400 filings are the closest measure of how many people seek citizenship, but they also depend on eligibility, fees and processing. |
| Global context | How many people are forcibly displaced, which countries host them, how much of that falls on high-income countries, and how are ageing, fertility and migration changing in high-income countries and the US? |
| Data notes | What the data can and can't show, cleaning steps, sources |

## Definitions

- **Received:** applications and petitions filed during the fiscal year.
- **Completed:** applications decided or otherwise closed during the year. For most forms this equals approved plus denied. For some humanitarian forms (affirmative asylum, credible fear and reasonable fear screenings) it also includes other outcomes, such as referrals to immigration court and administrative closures, so it can be larger than approved plus denied.
- **Pending:** applications awaiting a decision at the end of the period (September 30, or June 30 for FY2026).
- **Completed per 100 received:** completed ÷ received × 100. Below 100 means the backlog grew that year.
- **Months of work:** pending ÷ (annual completions ÷ 12). How long it would take to finish everything pending at that year's completion pace if nothing new arrived. It holds the pace of decisions fixed, so it does not anticipate changes in staffing, technology or policy; it measures the backlog against current output, not how long an applicant waits. USCIS publishes measured processing times separately (a planned addition).
- **Fiscal year:** October 1 to September 30. FY2026 covers October 2025 to June 2026 (9 months). Where a full-year rate is needed, FY2026 received and completed counts are annualized (× 12/9). Pending is never annualized.

## Scenario method

Each scenario starts from the pending count on June 30, 2026 and steps forward one fiscal year at a time:

```
pending (end of FY2026) = pending (June 2026) + (receipts − completions) × 3/12
pending (FY t)          = pending (FY t−1) + receipts (t) − completions (t)
receipts (t)            = starting receipts × (1 + receipt growth)^(t − 2026)
completions (t)         = starting completions × (1 + completion growth)^(t − 2026)
```

Pending is not allowed to fall below zero. Starting rates can be the FY2026 pace (annualized), FY2025, or the FY2023–FY2025 average.

Presets, all starting from the FY2026 pace and changing at a steady rate each year to reach the named level by FY2030. For all forms, FY2024 had the most completions (13.1 million) and FY2025 the most receipts (13.5 million) of any year since FY2013, so the presets ask what happens if capacity or demand returns to its recent high. Earlier years such as FY2021 (9.1 million received, 7.2 million completed) are close to the FY2026 pace (9.0 million and 7.0 million a year), so a preset based on them would nearly match "Current pace continues". The years are fixed for every selection, so for a single form they mark that form's FY2024 and FY2025 levels, which may not be its highest.

| Preset | Receipts | Completions |
|---|---|---|
| Current pace continues | flat | flat |
| Capacity returns to FY2024 level | flat | grow at the steady rate that reaches FY2024 completions by FY2030 |
| Demand returns to FY2025 level | grow at the steady rate that reaches FY2025 receipts by FY2030 | flat |
| Demand returns to FY2025 and capacity to FY2024 levels | as above | as above |
| Capacity falls 10% a year | flat | −10% a year |

These are arithmetic projections of stated assumptions, not forecasts. They ignore cases closed without a decision (see below), changes in the mix of forms, and policy changes.

## Asylum demand method

Receipts measure what people were able to file, not how many people seek protection. For affirmative asylum (form I-589) the dashboard also estimates demand from UNHCR's count of new asylum claims worldwide.

For each projected year *t* (FY2027 to FY2030):

```
projected US claims (t) = W × s × [ (1 − m) × (1 + g_world)^(t − T)  +  m × (1 + g_origin)^(t − T) ]
modeled I-589s (t)      = projected US claims (t) × r ÷ 100
```

| Symbol | Meaning | Default |
|---|---|---|
| *t* | The year being projected | FY2027 to FY2030 |
| *T* | The latest full calendar year of UNHCR data, the starting point | 2025 |
| *t − T* | Years from the starting point to the projected year | 2 for FY2027, 5 for FY2030 |
| *W* | New asylum claims worldwide in year *T* (or the average of the last three years) | 2.74 million |
| *s* | US share of world claims, a fixed percentage taken from past years (slider) | 30% (2022–2025 average) |
| *m* | Share of US claims from the ten main origin countries | about 73% |
| *g_world* | Yearly change in world claims (slider) | 0% |
| *g_origin* | Yearly change in people displaced from the main origin countries (slider) | 0% |
| *r* | I-589 forms filed per 100 US claims (slider) | 42 |

The left side is the result; it does not appear on the right. Past US claims enter only through the share *s*, which is set once from history and then held fixed (or changed with its slider). Claims from the main origin countries grow with *g_origin*; claims from everywhere else grow with *g_world*. With both growth rates equal, the formula reduces to W × s × (1 + g)^(t − T).

Example with the defaults, for FY2030: 2.74 million × 30% = 822,000 projected US claims (no growth, so the bracket equals 1), × 42 ÷ 100 = about 345,000 I-589 forms a year.

Example with growth, for FY2030 (*t − T* = 5), with world claims flat (*g_world* = 0%) and displacement from the main origin countries continuing to grow about 11% a year (*g_origin* = 11%), as in the preset that continues the 2019–2025 trend:

- Bracket: (1 − 0.73) × 1.00⁵ + 0.73 × 1.11⁵ = 0.27 × 1.00 + 0.73 × 1.685 = 0.27 + 1.230 = 1.500
- Projected US claims: 822,000 × 1.500 = about 1,233,000
- Modeled I-589s: 1,233,000 × 42 ÷ 100 = about 518,000 a year

If world claims instead grow 5% a year everywhere (*g_world* = *g_origin* = 5%), the bracket is 1.05⁵ = 1.276, giving about 1,049,000 US claims and 441,000 I-589s in FY2030.

- **World new claims:** first-time asylum applications in every country, calendar years, from UNHCR (`app_type = "N"`, so appeals and repeat claims are excluded). UNHCR counts most countries' claims as people. US claims filed with USCIS are reported as cases (one application can cover a family) in 2013–2020 and 2025, and as people in 2021–2024; immigration court claims are counted as people.
- **US share of world claims:** averaged 10% in 2013–2019 and 30% in 2022–2025.
- **I-589 forms per 100 US claims:** USCIS fiscal-year I-589 receipts ÷ UNHCR's calendar-year US claims × 100. It combines the share of US claims filed with USCIS rather than in immigration court, whether UNHCR's USCIS figures were cases or people that year (people in 2021–2024, which lowers the ratio), and the three-month offset between fiscal and calendar years. It averaged 55 in FY2013–FY2019 and 42 in FY2022–FY2025; FY2026 filings so far are about 15 per 100 2025 claims.
- **Main-origin displacement:** people displaced abroad (refugees, asylum seekers and others in need of international protection) from the ten countries with the most new US claims since 2022. It grew about 11% a year from 2019 to 2025, mostly from Venezuela; one preset continues that trend.
- **Pending paths:** both start from June 30, 2026 and finish FY2026 at the current pace. From FY2027, one path adds modeled demand and the other holds filings at the FY2026 pace; both subtract the same completions (FY2026 pace, changed by the completions slider).

Presets use the 2022–2025 or 2013–2019 averages, with world claims flat, +5% or −5% a year, or with main-origin displacement continuing its 2019–2025 trend.

### Countries of origin and their conditions

The section also shows where US claims come from (any of 2019, 2023, the latest full year and UNHCR's mid-year figures) and a table of conditions in the ten main origin countries: US claims and the US share of each country's claims worldwide, people displaced abroad and the change since 2019, deaths in organized violence (UCDP), homicides per 100,000, change in GDP per person in two periods (2013–2019 and 2019 to the latest year) and political stability (World Bank). These describe conditions people leave; they do not show why people choose the United States, and they are not used to fit a statistical model, since about a dozen years of data for ten countries, with large policy changes in between, is too little for that.

GDP per person is split into two periods because a single window hides different histories: Venezuela's fell about 62% from 2013 to 2019 and 14% after, while Haiti's and Cuba's were flat or rising before 2019 and fell after. The two changes compound rather than add: India's +38% and +30% make about +80% over the whole period (1.38 × 1.30 ≈ 1.80). World Bank figures for Venezuela and Cuba rely heavily on estimates because official statistics are limited or no longer published.

Two data gaps: in 2025, 31% of US claims (mostly those filed with USCIS) have no recorded origin, so per-country figures for that year are too low; and UCDP counts deaths in organized violence (state-based conflict, non-state conflict including cartel fighting, and one-sided violence), not ordinary crime, which the homicide rate covers. The gap between modeled demand and current filings could reflect people who are turned away or deterred, claims made in immigration court instead, or an estimate that is too high; the data can't tell these apart. Only asylum is modeled this way: family and employment filings are limited by visa caps and eligibility rules, and naturalization depends on the number of permanent residents eligible to apply.

## Data

### USCIS

**Source:** U.S. Citizenship and Immigration Services, *Number of Service-wide Forms by Fiscal Year To-Date, Quarter, and Form Status* (quarterly "All Forms" reports), [USCIS Immigration and Citizenship Data](https://www.uscis.gov/tools/reports-and-studies/immigration-and-citizenship-data). USCIS data is a work of the U.S. federal government and generally in the public domain in the United States.

| File | Contents |
|---|---|
| `data/raw/as_of_june_2026_pending_uscis_applications.csv` | The compiled source file (see below), unchanged by the dashboard pipeline |
| `data/uscis_forms_clean.csv` | Cleaned rows: one per form (or form subtype) per fiscal year |
| `data/uscis_dashboard.json` | The series the dashboard reads |

### Compiling the source file (R)

`data/raw/as_of_june_2026_pending_uscis_applications.csv` is compiled from USCIS's quarterly reports by the scripts in `compile/`. The reports themselves are not stored in this repository; download them from [USCIS Immigration and Citizenship Data](https://www.uscis.gov/tools/reports-and-studies/immigration-and-citizenship-data).

**To rebuild it:**

1. Download the fourth-quarter "All Forms" report for each fiscal year from FY2013 to FY2025, and the latest quarter for FY2026, into `data/raw/uscis_reports/` (ignored by git). `compile/compile_uscis_reports.R` lists the file name it expects for each year at the top; rename downloads to match, or change the list.
2. Skip FY2014, FY2019 and FY2020. USCIS published those only as PDF; their tables were extracted with `compile/pdf_to_csv.py`, corrected by hand where the extraction merged cells, and are included in `compile/pdf_tables/`.
3. Compile, from the repository folder (needs the R packages `dplyr` and `readxl`):
   ```bash
   Rscript compile/compile_uscis_reports.R
   ```
   If a compiled file already exists, the script reports whether the new one matches it before overwriting it.

**What the scripts do:**

1. **One reader per report layout.** USCIS changed the layout of its reports over time. Excel reports from FY2024 on are read from a fixed cell range, and the older CSV layouts are read after skipping their header rows. Each reader is in `compile/functions.R`.
2. **Common column names:** form, description, forms_received, approved, denied, total_completed, pending.
3. **Numbers:** thousands separators removed; dashes (USCIS's "none") set to 0.
4. **Completions in older layouts:** denials, spread across several columns, are summed, and `total_completed` is calculated as approved + denied. In the compiled file every row through FY2019 has completed = approved + denied; from FY2020 most forms carry USCIS's reported total completions, which also include other closures (see Limitations).
5. **Form codes:** footnote numbers attached to codes are stripped ("I-58913" → I-589, "N-40021" → N-400), and remaining variants are matched by pattern.
6. **Categories:** each form is assigned to one of seven categories (Citizenship, Lawful Permanent Resident, Family Based, Employee Based, Humanitarian, Other, Supplemental Processing).
7. **Rows without a description** (headings, totals and notes) are dropped.
8. **Order:** rows are sorted by category, then fiscal year (newest first), then form.

### Preparing the data for the dashboard (Python)

1. Read the raw file as Latin-1 (it mixes encodings) and repaired garbled characters, for example "FiancÃ©e" → "Fiancée".
2. Trimmed stray spaces (FY2021–FY2022 descriptions end in a space).
3. Merged codes that record the same workload:
   - N-600/600K → N-600, I-600/600A → I-600, I-800/800A → I-800
   - I-924/924A and I-924A → I-924 (legacy regional center program)
   - I-889 → I-899 (reasonable fear; I-889 appears to be a typo, and the two never appear in the same year)
   - I-867 → I-870 (credible fear: the referral form was replaced by the worksheet in FY2020)
4. Marked FY2026 as a partial year.

Forms that never reached 1,000 receipts or pending cases are included in all totals but not listed individually in the selector. The original form code is kept in the `form_original` column of the clean file.

### Global context (UN and World Bank)

Built by `pipeline/build_global.py`, which writes `data/global_context.json` (what the dashboard reads) and `data/global_context_long.csv` (every value in long format).

| Data | Source | Years |
|---|---|---|
| Refugees, asylum seekers, others in need of international protection, by host country | UNHCR Refugee Data Finder, via UNHCR's [`refugees` R package](https://github.com/PopulationStatistics/refugees) (version recorded in the JSON) | 2000–latest |
| Palestine refugees under UNRWA's mandate | UNRWA, via the same package | 2000–latest |
| New asylum claims, by country where filed; US split between USCIS (affirmative) and immigration court (defensive) | UNHCR, via the same package | 2006–latest |
| Internally displaced people (conflict) | Internal Displacement Monitoring Centre (IDMC), via the same package | 2000–latest |
| Deaths in organized violence by country (state-based, non-state, one-sided; best estimates) | Uppsala Conflict Data Program, [Country-Year Dataset on Organized Violence within Country Borders](https://ucdp.uu.se/downloads/) | 1989–latest |
| Homicides per 100,000, GDP per person, inflation (origin countries) | World Bank World Development Indicators | 2013–latest |
| Political stability and absence of violence (origin countries) | World Bank Worldwide Governance Indicators, 2025 revision (code `GOV_WGI_PV_EST`; the script falls back to the older `PV.EST`) | 2013–latest |
| Country income groups (high income, low and middle income) | World Bank country classification | current |
| Old-age dependency ratio, fertility rate, working-age share, with projections to 2050 | World Bank *Population estimates and projections* (based on UN *World Population Prospects*), falling back to World Development Indicators | 2000–2050 |
| Net migration, international migrant stock (% of population), population | World Bank World Development Indicators (based on UN DESA and UN WPP estimates) | 2000–latest |
| US net international migration, by estimate year (July to June) | US Census Bureau, Vintage 2025 population estimates, entered by hand in `data/sources/census_net_international_migration.csv` (see `data/sources/README.md`) | 2021–2025, with the Bureau's 2026 projection |

The section is meant to show the data as it falls, including where it complicates the USCIS picture. Things to know when reading it:

- **Totals are a sum of components.** The dashboard adds refugees, UNRWA refugees, others in need of international protection, asylum seekers and IDMC's conflict IDPs. This differs slightly from UNHCR's published headline (for example 117.8 million in *Global Trends 2025*), which uses UNHCR's own IDP figures and some other adjustments.
- **The US refugee and asylum series break before 2013.** UNHCR's US estimates change method around then, so the US chart starts in 2013. UNHCR's US asylum-seeker count is a broader measure than USCIS's pending I-589 caseload (it also covers cases in immigration court).
- **Hosting is measured where people are, not where they are resettled.** Refugees per 1,000 residents is shown only for countries with at least 1 million residents.
- **Mid-year releases.** UNHCR's June releases add figures for the first half of the current year. The script detects them from the package version (for example 2026.6.1): stocks are labeled "mid-2026", and January–June flows such as asylum claims are left out of the charts and the model, which use the latest full year. IDMC publishes once a year, so the mid-year internally displaced figure repeats the end-of-year count.
- **Net migration for recent years is a UN projection.** The World Bank's net migration series comes from the UN *World Population Prospects*, whose figures for the latest years were projected before those years happened. The page notes that the US Census Bureau estimated net international migration fell from about 2.7 million in 2024 to 1.3 million in the year to July 1, 2025, and that Brookings estimates it was negative in calendar 2025. A separate chart shows the Census Bureau's own estimates by year, entered from its Vintage 2025 release; replace that table when the next vintage comes out.
- **Projections are UN scenarios.** Values after the latest observed year are UN *World Population Prospects* medium-variant projections and are drawn dashed.
- **UCDP and World Bank columns need internet access.** UCDP data is downloaded from ucdp.uu.se as a zip file; if it can't be reached, the conflict column shows "–" and a "not loaded" note.
- **World Bank panels need the World Bank API.** If it can't be reached when the script runs, the JSON records `meta.world_bank.included = false` and the dashboard shows a "not loaded" note in place of those charts instead of guessing. Rerun the script to fill them in.

## Limitations

- **Every application counts the same.** A green card renewal (I-90) and an asylum case (I-589) each count as one.
- **Applications, not people.** One person may file several forms (for example I-485, I-765 and I-131 together).
- **No causes.** The data shows that receipts and completions changed, not why (policy, staffing, fees, litigation or demand).
- **Unexplained changes in pending.** In some years pending changes by more than receipts minus completions implies, for example, Temporary Protected Status (I-821) in FY2026, when pending fell by about 580,000 more than completions explain. These usually reflect cases closed without a decision, reclassification or reporting corrections. USCIS has not said why TPS pending fell; the timing matches the end of Venezuela's two TPS designations, which ended in October and November 2025, after which pending applications under them could no longer be granted. Haiti's designation ended on July 27, 2026, after this data's June 30 cutoff, so it does not explain the FY2026 drop, though it may affect the next quarters. The dashboard lists them for any selection.
- **Completions changed definition in FY2020.** Through FY2019, completed is approved plus denied. From FY2020, USCIS's reported total completions also include referrals to immigration court and administrative closures for some forms (affirmative asylum, credible and reasonable fear screenings, TPS). Completions per 100 received and months of work for those forms are not fully comparable across FY2020.
- **USCIS only (for the caseload sections).** The USCIS data does not cover immigration courts (EOIR), visas issued abroad by the State Department, refugee admissions or border encounters. The Global context section adds displacement, demographic and migration data, but it describes conditions, not how many migrants any country needs or can absorb.

## Updating

When USCIS publishes a new quarter:

1. Download the new report into `data/raw/uscis_reports/`, update its row in `REPORTS` at the top of `compile/compile_uscis_reports.R` (and `OUT_CSV` if the date in the name changes), and rerun the compile step above. A new layout may need a new reader in `compile/functions.R`.
2. In `pipeline/build_data.py`, update `RAW` if the file name changed, and `LATEST_FY`, `LATEST_FY_MONTHS` and `AS_OF`.
3. Rebuild the data:

```bash
python3 -m pip install -r pipeline/requirements.txt
python3 pipeline/build_data.py
python3 pipeline/build_global.py   # UN and World Bank context; needs internet access
```

UNHCR and the World Bank update once or twice a year, so `build_global.py` only needs rerunning when they publish. Downloaded UNHCR files are cached in `data/raw/unhcr/` (ignored by git).

The dashboard reads the new JSON automatically. To view it locally, run `python3 -m http.server` in the repository folder and open http://localhost:8000; opening `index.html` directly from disk won't load the data.

## Repository structure

```
uscis-capacity-scenarios/
├── index.html                 # the dashboard (no build step)
├── compile/                   # builds data/raw/ from the USCIS reports
│   ├── compile_uscis_reports.R
│   ├── functions.R
│   ├── pdf_to_csv.py          # how the PDF tables were first extracted
│   └── pdf_tables/            # FY2014, FY2019, FY2020 tables, corrected by hand
├── data/
│   ├── raw/                   # compiled source file; uscis_reports/ is not stored
│   ├── uscis_forms_clean.csv
│   ├── uscis_dashboard.json
│   ├── global_context.json      # UN and World Bank series
│   ├── sources/                 # hand-entered tables (Census net international migration)
│   └── global_context_long.csv
└── pipeline/
    ├── build_data.py            # USCIS
    ├── build_global.py          # UNHCR, UNRWA, IDMC, World Bank
    └── requirements.txt
```

## About

Maintained by Kofi Forkuo-Sekyere. The analysis, interpretations and any errors are the author's own.

## Citation

Forkuo-Sekyere, K. (2026). *USCIS Capacity Scenarios* [Dashboard and data]. https://github.com/ksekyere/uscis-capacity-scenarios. Data: U.S. Citizenship and Immigration Services; UNHCR; World Bank; United Nations.

Developed with the assistance of Claude, an AI model made by Anthropic.
