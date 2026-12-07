# USCIS Capacity Scenarios: working rules

Read this before working in the repository. It records the project's purpose and the rules that have built up over its life, so anyone joining, people or Claude sessions, works from the same ground.

## Intention

The dashboard shows whether US Citizenship and Immigration Services (USCIS) keeps pace with the applications it receives, and how the backlog could change. Its readers are migrants and immigrants deciding when and how to apply, and the researchers, advocates and policymakers who work on the system. Migrants come first: a finding should say what it means for a person waiting on an application, not only for the agency. The project is not concerned with earning income; its aim is to provide value to those readers.

Before adding a measure, chart, page or feature, check it against these questions:

1. **Does it help?** It should help someone understand what the caseload means for an application, or help someone who works on the system. Interesting but unusable is not enough.
2. **Is it accurate?** Every figure comes from a named, public source, checked against that source. A reader who catches one wrong fact stops trusting the rest, so verify before building, not after.
3. **Is it honest about what it shows?** State the limits next to the finding: what the data counts, what it leaves out, and that a change in the numbers does not show its cause.
4. **Could it cause harm?** Immigration is a high-stakes and political subject. Do not give legal advice, do not suggest whether a person should or should not apply, and point to official sources (USCIS processing times, case status, fee and eligibility pages) and to accredited legal help for decisions about a case.
5. **Can they read it?** Plain language, short sentences, no jargon without an explanation. Many readers are not native English speakers.

If a change fails one of these, raise it before building rather than working around it.

## Data and how to describe it

- Every number published cites its source, with the fiscal year and form. USCIS quarterly "All Forms" reports are the source for the caseload; UNHCR, UNRWA, IDMC, UCDP and the World Bank for the global context.
- Receipts are applications filed, not demand. Filings depend on eligibility, fees, capacity and policy as well as on how many people want to apply. Do not describe receipts as a direct measure of demand; where a section estimates demand (affirmative asylum), say how and with what assumptions.
- Months of work measures the backlog against current output, not how long an applicant waits. USCIS publishes measured processing times separately.
- Applications, not people: one person may file several forms, and every application counts the same.
- No causes: the data shows that receipts, completions and pending changed, not why.
- Completions changed definition in FY2020 for some forms (asylum, credible and reasonable fear, TPS). Say so wherever those forms are compared across that year.
- FY2026 is a partial year (October 2025 to June 2026). Received and completed counts are annualized (× 12/9) only where a full-year rate is needed; pending is never annualized.
- Scenarios are arithmetic projections of stated assumptions, not forecasts. Say so in bold wherever scenarios appear.
- Use neutral, accurate terms (migrant, immigrant, applicant, asylum seeker). Present the data as it falls, including where it complicates a story.

## Code and repository

- `index.html` is the whole dashboard, with no build step. It reads `data/uscis_dashboard.json` and `data/global_context.json`.
- `compile/` (R) builds `data/raw/` from the USCIS reports; `pipeline/build_data.py` and `pipeline/build_global.py` (Python) build the JSON the page reads. The steps are in the README.
- The USCIS reports themselves (`data/raw/uscis_reports/`) and UNHCR downloads (`data/raw/unhcr/`) are not committed. The compiled source file, the clean CSV and the JSON are.
- No keys, tokens or credentials in the repository, in any file or commit.
- The pipelines download data from USCIS, UNHCR, UCDP and the World Bank, which a cloud session may not reach. Test changes on the committed data, view the page with `python3 -m http.server`, and say what was and was not tested.
- Update `README.md` with every change in method: what changed, how it is calculated, its sources and its limits.
- The page footer reads "Maintained by Kofi Forkuo-Sekyere · Made with Claude".

## Workflow

- Changes go through a branch and a pull request. Group related changes into one pull request per piece of work; small fixes can ride along.
- The maintainer reviews and merges. Do not merge, force-push or rewrite history without being asked.
- Commit messages and pull request descriptions say what changed and why, in plain language.

## Style

- Plain language, as for a general reader. Define a term the first time it appears.
- Lead with the finding, then the caveat that changes how it reads.
- Charts: one message per chart, titled with that message; label values directly; keep a consistent color for the same thing across charts.
