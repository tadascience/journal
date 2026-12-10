# November 2026

November’s public work focused on making R HTML widgets more capable in
JupyterLab. The R interface gained a shorter `send()` method, class
documentation and support for multiple callbacks on the same event. Paired
changes in xeus-r and xeus-r-htmlwidget added HTTP dependency loading so widget
assets could resolve relative URLs.

Shiny input binding support and the earthquake example exercised interactions
between a Leaflet map and a DT table. The month ended with the iframe rendering
proposal still open. The proposal gave each widget output its own document while
keeping inputs and custom messages on the existing kernel comm.

A September contribution to r-shinylive also reached a conclusion in November
when the README correction closed without merging.

## Activity

![Journal activity by repository in November 2026, coloured by workstream. A dot
marks a day with a journal entry for the repository. Ribbons join consecutive
days, bridging weekends without entries.](activity.png)

![Daily GitHub pull request openings and merges, issue openings and issue
closures Romain made, on items Romain authored in the repositories shown above,
counted in Paris time.](github-volume.png)

## Daily summaries

- [03](2026-11-03.md) — Simplified widget messaging, documented the R classes, and added multiple callbacks.
- [04](2026-11-04.md) — Opened paired changes to serve widget dependencies over HTTP.
- [05](2026-11-05.md) — Merged HTTP dependency loading and fixed widget view cleanup by comm ID.
- [17](2026-11-17.md) — Merged Shiny input binding support for Jupyter HTML widgets.
- [19](2026-11-19.md) — Merged the earthquake example and proposed iframe rendering for HTML widgets.
- [25](2026-11-25.md) — The r-shinylive README correction closed without a merge.

*Drafted by Codex from public project records.*
