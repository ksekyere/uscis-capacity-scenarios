# Hand-entered sources

Small tables entered by hand from published sources and read by `pipeline/build_global.py`.

## census_net_international_migration.csv

US net international migration (immigrants minus emigrants, including people born in the United States who move abroad or return), by Census Bureau estimate year (July 1 to June 30), from the **Vintage 2025** national population estimates released January 27, 2026.

- 2021 to 2025: the `INTERNATIONALMIG` columns of the Vintage 2025 national and state file (NST-EST2025-ALLDATA), [State Population Totals and Components of Change: 2020-2025](https://www.census.gov/data/datasets/time-series/demo/popest/2020s-state-total.html). The April to June 2020 stub period is left out.
- 2026: the Census Bureau's own short-term projection, "approximately 321,000 by July 2026" ([press release CB26-20](https://www.census.gov/newsroom/press-releases/2026/population-growth-slows.html)). It is a projection, not an estimate, and is drawn lighter on the page.

Each vintage revises earlier years, so replace the whole table when the next vintage is released (usually in December or January).
