# October 2026

October moved R HTML widgets from an initial xeus-r MIME and comm integration to
a dedicated jupyter.htmlwidgets package and JupyterLab renderer. The work
progressed from static rendering and dependency discovery to Shiny-compatible
inputs, R callbacks and an example notebook.

Follow-up changes fixed comm registration and closure, tracked active views and
added broadcast messaging. The Binder example for Leaflet remained open at
month-end.

## Activity

![Journal activity by repository in October 2026, coloured by workstream. A dot
marks a day with a journal entry for the repository. Ribbons join consecutive
days, bridging weekends without entries.](activity.png)

![Daily GitHub pull request openings and merges, issue openings and issue
closures Romain made, on items Romain authored in the repositories shown above,
counted in Paris time.](github-volume.png)

## Daily summaries

- [12](2026-10-12.md) — Started the Jupyter HTML widget renderer and opened the kernel integration.
- [13](2026-10-13.md) — Merged the widget MIME integration and opened frontend dependency discovery.
- [16](2026-10-16.md) — Merged static HTML widget rendering and dependency loading.
- [17](2026-10-17.md) — Built out the Shiny compatibility shim and widget input handling.
- [19](2026-10-19.md) — Moved widget support to jupyter.htmlwidgets and added inputs and an example notebook.
- [20](2026-10-20.md) — Fixed comm registration and closure in xeus-r and adapted the widget frontend.
- [21](2026-10-21.md) — Added active widget views and cleaned up the xeus-r comm documentation.
- [22](2026-10-22.md) — Added widget broadcasts and renamed the input callback method to on().

*Drafted by Codex from public project records.*
