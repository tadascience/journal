# 2026 Q4

The fourth quarter follows one line of work that keeps going deeper: from R
HTML widgets in JupyterLab, into the xeus-r kernel, into shi, a reusable C++
library for R interoperability. The journal covers the quarter through December
10.

## October and November: R HTML widgets

Widget support started in mid-October as a MIME and comm integration in xeus-r
and moved within a week to a dedicated jupyter.htmlwidgets package and
JupyterLab renderer. Static rendering and dependency discovery came first, then
Shiny-compatible inputs, R callbacks and an example notebook. Paired changes in
xeus-r fixed comm registration and closure, and the widget side gained active
view tracking and broadcast messages.

November was quieter and consolidated the work: a shorter `send()` method,
documented R classes, multiple callbacks per event, and HTTP loading of widget
dependencies so assets could resolve relative URLs. Shiny input bindings merged,
and an earthquake notebook linked a Leaflet map with a DT table. The proposal to
render each widget in its own iframe was still open at the end of the month.

## December: the kernel and shi

The widget work led into the kernel itself. R moved to the main thread and
xeus to a worker thread, and the native R REPL merged on December 10. cpp11
replaced manual handling of R objects, Pixi became the only development and CI
environment, and xeus-r began removing its IRkernel dependencies ahead of
0.12.0. HTTP serving for widgets moved into the widget integration. Decision
(Romain): the kernel's R code moves into xeus-r, and hera, created on December
10, becomes a separate package for extending the kernel.

The kernel work on unwind protection and object lifetimes shaped shi, a
header-only C++20 library, with tada.shi as the R package that ships its
headers. The shi 0.1.0 MVP merged on December 10, with the release itself still
to come.

## A change in pace

The quarter counted 374 events on Romain's issues and pull requests: 40 in
October, 17 in November and 317 in the first ten days of December. Most of
December's came in the week of December 7. Romain began working directly with
Claude and Codex on December 9. In Romain's words on December 10: "Context
switching between the two workstreams was not an issue today."

The journal itself started on December 10, with entries for earlier months
rebuilt from public project records.

## Open at December 10

- xeus-r: the kernel's own R code and a kernel that works without hera, then
  the 0.12.0 release.
- hera: the first extension API pull requests, to merge in order.
- shi and tada.shi: the last 0.1.0 fixes, release notes and version bumps.
- R HTML widgets: the iframe rendering proposal.

## Activity

The quarterly graphs group activity into Monday-start weeks. The first week
starts on Thursday, October 1, and the last shown is the week of December 7,
through December 12.

![Journal activity by repository in the fourth quarter of 2026 through December
12. Dots mark weeks with at least one dated entry with activity counted by the
graph. Dot size counts activity on Romain’s issues and pull requests (openings,
merges and Romain’s own issue closures), plus one point for any public
non-merge commits by Romain in that repository that week. Colours mark
workstreams, with one-off repositories in grey. Shaded ribbons join consecutive
active weeks for the same repository.](activity.png)

![Weekly GitHub activity on Romain’s issues and pull requests: openings, merges
and issue closures Romain made, in the repositories shown above. Weeks start on
Monday in Paris time.](github-volume.png)

## Monthly summaries

- [October](../10/index.md) — R HTML widgets moved from a xeus-r integration to their own package and renderer.
- [November](../11/index.md) — Widgets gained HTTP dependency loading, Shiny inputs and an example notebook.
- [December](../12/index.md) — Native R REPL and shi 0.1.0 MVP merged; Claude and Codex joined the work.

*Draft by Claude from the monthly overviews and daily entries.*
