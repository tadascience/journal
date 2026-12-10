# 2026

Romain’s public year has two halves. Until September, the journal records
scattered contributions, mostly to other people’s projects. From October, it
follows one line of work that keeps going deeper: from HTML widgets, into the R
kernel, into a reusable C++ library.

## January to September

Public activity was light and spread out. In January, three gt changes fixed
summary row expansion and how PowerPoint tables merge cells for notes, groups
and spanners. In May, Romain prepared operators for CRAN with roxygen2
documentation and a NEWS file, and version 0.2.0 was released. In September, a
small Shiny template used Lucent to package an app for WebAssembly and GitHub
Pages, then shrank to a reticulate example with a Python availability check.
Romain also proposed a README correction for r-shinylive, which closed without
merging in November.

The rest was older work coming to an end. Dplyr compatibility patches for salem
and Momocs and two DuckDB R proposals for a typed logical null closed without
merging. Maintainers closed two issues Romain had opened in 2023, about console
paging in xeus-r and the error type in ark. February, March, June and July have
no public record in the journal.

## October and November: R HTML widgets in JupyterLab

R HTML widget support started as a small xeus-r integration and grew into a
dedicated R package and JupyterLab renderer. Over two months it gained
dependency discovery, Shiny-compatible inputs, R callbacks, cleaner comm
handling, view tracking and broadcast messages, and HTTP loading so widget
assets could resolve relative URLs. An earthquake notebook linked a Leaflet map
with a DT table. The proposal to render each widget in its own iframe was still
open at the end of November.

## December: the kernel, then the library

The widget work led into xeus-r itself. R moved to the main thread and xeus to a
worker thread, and the native R REPL merged on December 10. cpp11 replaced
error-prone manual handling of R objects, Pixi became the shared environment for
development and CI, and the kernel began moving away from IRkernel. HTTP serving
for widgets moved into the widget integration, and hera, created on December 10,
is becoming a thin package for extending the kernel.

What the kernel work taught about unwind protection and object lifetimes shaped
shi, a header-only C++20 library for R interoperability, with tada.shi as its R
package. The shi 0.1.0 MVP merged on December 10. Romain expects keeping the
library and the R package in separate repositories to pay off, despite the work
of keeping them in sync.

## A change in how Romain works

December also marks a change in method. Romain started the week of December 7
manually applying ChatGPT-generated code, then began working directly with
Claude and Codex on December 9. Activity rose sharply: that week, xeus-r alone
counted nearly 200 events, against single digits for most earlier weeks. By
December 10, Romain could alternate between the kernel and shi without finding
the context switching burdensome.

On the same day, Romain started this journal. Entries for January to November
were rebuilt from public project records, and the graphs below were refined to
show Romain’s own work: issue closures count only when Romain made them, and
repositories are grouped by workstream.

## Activity

The annual graphs group activity into Monday-start weeks. The first and last
weeks show only the days within the January 1 to December 10 coverage period.

![Journal activity by repository in 2026 through December 10. Dots mark weeks
with at least one dated entry with activity counted by the graph. Dot size
counts openings and merges of Romain’s pull requests, openings of Romain’s
issues and closures Romain made, plus one point if Romain authored any public
non-merge commits in that repository that week. Colours mark workstreams, with
one-off repositories in grey. Shaded ribbons join consecutive active weeks for
the same repository.](activity.png)

![Weekly GitHub pull request openings and merges and issue openings and closures
Romain made on items Romain authored in the repositories shown above. Weeks
start on Monday in Paris time.](github-volume.png)

*Drafted by Codex and Claude from the monthly journal entries.*
