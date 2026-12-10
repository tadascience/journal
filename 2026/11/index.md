# November 2026

November’s public work focused on making R HTML widgets more capable in
JupyterLab. The R interface gained a shorter `send()` method, class
documentation and support for multiple callbacks on the same event.
Paired changes in xeus-r and xeus-r-htmlwidget added HTTP dependency
loading so widget assets could resolve relative URLs. [romainfrancois/xeus-r-htmlwidget#14](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/14), [romainfrancois/xeus-r-htmlwidget#15](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/15),
[romainfrancois/xeus-r-htmlwidget#16](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/16), [jupyter-xeus/xeus-r#194](https://github.com/jupyter-xeus/xeus-r/pull/194), [romainfrancois/xeus-r-htmlwidget#17](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/17)

Shiny input binding support and the earthquake example exercised
interactions between a Leaflet map and a DT table. The month ended
with the iframe rendering proposal still open. The proposal gave each widget
output its own document while keeping inputs and custom messages on
the existing kernel comm. [romainfrancois/xeus-r-htmlwidget#19](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/19), [romainfrancois/xeus-r-htmlwidget#20](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/20), [romainfrancois/xeus-r-htmlwidget#21](https://github.com/romainfrancois/xeus-r-htmlwidget/pull/21)

A September contribution to r-shinylive also reached a conclusion in
November when the README correction closed without merging. [posit-dev/r-shinylive#202](https://github.com/posit-dev/r-shinylive/pull/202)

## Activity

![Journal activity by repository for November 1–30. Connected dots show consecutive days with entries for the same repository.](activity.png)

![Daily pull request openings and merges and issue openings and closures across the same three repositories, in Paris time. The line peaks at 18 events on November 20.](github-volume.png)

## Daily summaries

- [03](2026-11-03.md) — Simplified widget messaging, documented the R classes, and added multiple callbacks.
- [04](2026-11-04.md) — Opened paired changes to serve widget dependencies over HTTP.
- [05](2026-11-05.md) — Merged HTTP dependency loading and fixed widget view cleanup by comm ID.
- [17](2026-11-17.md) — Merged Shiny input binding support for Jupyter HTML widgets.
- [19](2026-11-19.md) — Merged the earthquake example and proposed iframe rendering for HTML widgets.
- [25](2026-11-25.md) — The r-shinylive README correction closed without a merge.

*Drafted by Codex from public project records.*
