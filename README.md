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

## Conventions

- Link every issue and pull request in full, as
  `[owner/repo#123](https://github.com/owner/repo/issues/123)`: GitHub
  does not link `owner/repo#123` in Markdown files.
- Record what happened (merged, opened, closed, decided), not the
  details that the linked pages already hold.
- Say who decided, when it was a decision.
- Entries are written from the repositories' activity on GitHub; agents
  may draft them, and say so.

## Regenerating the activity graphs

From the repository root, run `Rscript tools/plot-activity.R YYYY-MM`
with `ggplot2` and `ggtext` installed. The script writes `activity.png`
and `github-volume.png` in the month directory.

The streak graph uses repository headings and GitHub links in the daily
entries. The volume graph uses `github-events.csv` in the month directory,
with columns `day`, `pr_opened`, `pr_merged`, `issue_opened`, and
`issue_closed`. Enter one row per calendar day from the first of the
month through the last day checked, including zero-count days. Use Paris
dates and count events across the repositories shown in the streak graph.
