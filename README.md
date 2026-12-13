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
- Quarterly overviews live at `YYYY/Qn/index.md` (`Q1` to `Q4`) and
  tell the quarter's story across its months, with one linked summary
  of at most 100 characters per monthly overview.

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

## Regenerating the activity graphs

From the repository root, run `Rscript tools/plot-activity.R YYYY-MM`
with `ggplot2` and `ggtext` installed. The script writes `activity.png`
and `github-volume.png` in the month directory.

For a year, run `Rscript tools/plot-activity.R YYYY`. The script reads
daily entries from the month directories and writes both graphs in the
year directory, grouped into Monday-start weeks. Keep the yearly
`github-events.csv` there and number its days from January 1 through the
coverage date. The first and last weeks can be partial.
The year directory also holds `github-events-by-repo.csv` with
`day`, `repo` (as `owner/name`), `events`, and `commits` columns.
Include a row for each repository and day with events or public
non-merge commits by the journal's author. Use the commit author date
in Paris time. Issue and pull request events must add up to the daily
totals. Weekly dot size uses the event count plus one point if the
repository had any qualifying commits that week.

For a quarter, run `Rscript tools/plot-activity.R YYYY-Qn`. The script
reads the yearly CSV files and the quarter's daily entries, and writes
both graphs in `YYYY/Qn/` with the same weekly view as the year. The
first week starts on the quarter's first day.

The streak graph colours repositories by workstream, as set in
`tools/plot-activity.R`; other repositories are grey. Ribbons join
consecutive weeks, or consecutive days in a monthly graph, where a
repository has an entry. A monthly ribbon bridges a weekend without an
entry.

The streak graph uses repository headings and GitHub links in the daily
entries. The volume graph uses `github-events.csv` in the month directory,
with columns `day`, `pr_opened`, `pr_merged`, `issue_opened`, and
`issue_closed`. Enter one row per calendar day from
the first of the month through the last day checked, including zero-count
days. Use Paris dates and count events on issues and pull requests
authored by the journal's author in the repositories shown in the
streak graph. Count an issue closure only when the author closed it,
directly or through their own commit or pull request (see `AGENTS.md`).
