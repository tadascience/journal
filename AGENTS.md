# Journal

The journal covers public-facing project work. The [README](README.md)
defines the entry layout, linking conventions and attribution. Use an
existing entry as the model for headings and level of detail.

## Reconstructing a day

- Use the user's local calendar date (Europe/Paris unless specified
  otherwise). Convert GitHub timestamps to that timezone before
  counting events or assigning them to a date.
- Use adjacent entries and public project links to identify repositories
  to check, including upstream repositories. Query GitHub
  for openings, merges and closures. Check the target branch when the
  distinction matters, such as a merge into an integration branch
  ahead of a merge into `main`.
- Cross-check decisions, local validation and CI results against public project records
  and linked discussions. Use event timestamps to
  reconstruct the end-of-day state, including work that was still open
  then and was resolved later.

## Drafting and checking an entry

- Summarise the day's workstreams, then group outcomes by repository and
  theme. Keep personal reflections grounded in what the author shared.
- Agents draft; Romain edits. Never write as I.
- Colette writes each day's `## summary`, from the evidence and from the
  interview passages Romain cleared. She may revise an existing entry.
  Romain's own reflections stay in his words: a paragraph he wrote in the
  first person is kept verbatim, where it is (in the summary section,
  after Colette's summary), with no heading of its own, and is not
  reworded. Colette asks him at the end of the day's interview whether he
  wants to add something; it goes in only if he cleared it.
- End each page with its status line:
  - `*Draft by <agents> from <sources>.*` until Romain edits it.
  - `*Drafted by <agents>; edited by [Romain](https://github.com/romainfrancois).*`
    once Romain says it is edited. Leave out "Drafted by" when the
    drafter is unknown.
  - Add `; since revised by <agent>` when an agent changes an edited
    page. Only Romain removes it, after reviewing the change.
  - Mark a page edited only when Romain says so, and never remove
    "edited by Romain".
  - Link "Romain" to the GitHub profile in status lines only, as above.
- Write records without a subject ("Opened…", "Merged…"), and overviews
  without one where possible. Name Romain only where a sentence needs
  someone, as in "Decision (Romain): …" or the graph descriptions.
- Romain's own reflections stay in the first person and in Romain's
  words: do not reword them. Keep "we" when it means the team.
- Check that counts match the activity for the date and that each issue
  or pull request link points to the right repository and item. Check
  that the final open-work section reflects the same date.

## Writing a monthly overview

- Keep the monthly overview in `YYYY/MM/index.md`, alongside its daily
  entries.
- Read the author's daily summaries for the month and use the detailed
  entries to verify milestones and current status. Preserve the author's
  reflections and priorities.
- Describe the month's main workstreams, outcomes and changes in how
  the author worked. Keep links out of the monthly overview prose.
- Include one line per daily entry, in date order,
  with a linked two-digit day label (`01`, `02`, and so on) and a summary
  of at most 100 characters. Count the summary text separately from
  the day label.
- Put `✎` after the day label of an entry edited by Romain, and `✎*`
  when it was since revised by an agent. When a month uses markers,
  explain them in one line under "Daily summaries".
- Agents may revise the overview and daily summaries in the index
  throughout the month. The author reviews and edits the index at
  month-end.

## Writing a quarterly overview

- Keep the quarterly overview in `YYYY/Qn/index.md`, and regenerate its
  graphs with `Rscript tools/plot-activity.R YYYY-Qn` after the yearly
  CSV files are updated.
- Build it from the monthly overviews, checking milestones and the
  open work at the coverage date against the daily entries. Follow the
  monthly overview rules for prose, links and the author's reflections.
- End with "Monthly summaries": one line per month, linked by month
  name, with a summary of at most 100 characters.

## Counting GitHub activity

- Count pull request openings and merges and issue openings and
  closures on items authored by the journal's author. Use the
  author's local calendar date.
- Count an issue closure only when the author closed it, directly or
  through their own commit or pull request. Check the `closed` event's
  actor and, for a commit, its author. A maintainer closing one of the
  author's issues, or someone else's fix closing it, is recorded in the
  entry but not counted. Merges of the author's pull requests count,
  whoever merges them.
- For an entry that only records pull requests closing without merge,
  or issues closed by someone else, add
  `<!-- Omit from activity graphs -->` on its own line.
