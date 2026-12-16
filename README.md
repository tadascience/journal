# Journal

Daily entries and monthly overviews of public-facing work across
tadascience projects and the projects we contribute to.

## Layout

- Daily entries live at `YYYY/MM/YYYY-MM-DD.md`.
- Each daily entry groups work by repository, then by theme, and ends with
  what is still open.
- Monthly overviews live at `YYYY/MM/index.md` and cover the main
  workstreams and outcomes. Each daily entry has a linked summary of
  at most 100 characters.
- Yearly overviews live at `YYYY/index.md` and tell the year's story
  across its months, with one linked summary of at most 100 characters
  per monthly overview.

## Conventions

- Link every issue and pull request in full, as
  `[owner/repo#123](https://github.com/owner/repo/issues/123)`: GitHub
  does not link `owner/repo#123` in Markdown files.
- Record what happened (merged, opened, closed, decided), not the
  details that the linked pages already hold.
- Say who decided, when it was a decision.
- Entries are written from the repositories' activity on GitHub. Agents
  draft entries and overviews;
  [Romain](https://github.com/romainfrancois) edits them. Records say who
  did what, by name; Romain's reflections are in the first person.
- Each page ends with its status: "Draft by …" until Romain edits it,
  then "Edited by Romain", with "since revised by …" if an agent has
  changed it since. Monthly overviews mark edited days with `✎`, and
  days revised since with `✎*`.

## Regenerating the activity graph

From the repository root, run `Rscript tools/plot-rhythm.R YYYY-MM`,
with [rhythm](https://tada.science/rhythm/), `gh` and `yaml`
installed. It draws public GitHub activity: pull requests opened
and merged, issues opened, and commits, up to the last day of
`github-events.csv`. It writes `activity.png` in the month directory, and
`YYYY-MM-DD.png` beside each daily entry. The website shows the graph of
a day after its summary. Workstreams and their colours are in
`colette.yml`.

[Colette](https://github.com/tadascience/colette) draws the same graphs
when the journal is published from the application: the month from the
CSV files, and the days that are published. The script is for drawing
earlier ones again.

For a year, run `Rscript tools/plot-rhythm.R YYYY`. It writes
`activity.png` in the year directory, with a dot per Monday-start week,
from `github-events-by-repo.csv`. The first and last weeks can be partial.
That file has `day`, `repo` (as `owner/name`), `events`, and `commits`
columns. Include a row for each repository and day with events or public
non-merge commits by the journal's author. Use the commit author date
in Paris time. Issue and pull request events must add up to the daily
totals of the yearly `github-events.csv`, which numbers its days from
January 1 through the coverage date. Each event and each commit counts
for one.

`github-events.csv`, in the month directory, says up to which day
the activity was checked, with columns `day`, `pr_opened`, `pr_merged`, `issue_opened`, and
`issue_closed`. Enter one row per calendar day from
the first of the month through the last day checked, including zero-count
days. Use Paris dates and count events on issues and pull requests
authored by the journal's author in the repositories shown in the
graph. Count an issue closure only when the author closed it,
directly or through their own commit or pull request (see `AGENTS.md`).

## Advertising

The website shows one ad on each page of the journal, as an experiment. The entries hold
none: `_website/ads.lua` adds it when the website is made, from the list in
`_website/ads.yml`. Colette chooses the ad of a page when drafting it, and the choice is kept
under `pages` in that file when the page is saved (`ads.file` in `colette.yml`). A page
Colette did not choose for shows the ad whose repositories the page links to most, and
`_website/ads-feed.lua` keeps it out of the feed.
[advertising.md](advertising.md) tells readers what it does and does not do.

- To stop showing ads, set `mode: none` in `_website/ads.yml`.
- To remove them, delete `_website/ads.lua`, `_website/ads-feed.lua`, `_website/ads.yml` and `advertising.md`,
  their lines in `_quarto.yml`, and the `.journal-ad` rules in `_website/style.css`.
