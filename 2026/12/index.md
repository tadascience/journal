# December 2026

So far this month, Romain has worked on two parallel streams around R and C++.

In xeus-r, Romain started by keeping R on the main thread and moving xeus to a
worker thread. That laid the groundwork for the native R REPL, which merged into
`main` on December 10. Romain introduced cpp11 first as a build dependency, then
used it for safer R calls and object handling in the interpreter. The build and
validation workflow was also simplified, and Pixi became the shared environment
for development and CI.

As 0.12.0 approaches, xeus-r is moving away from IRkernel and taking ownership
of the R code it needs to run. Romain moved HTTP serving for HTML widgets into
the widget integration, and hera is becoming a thin package for extending the
kernel.

The xeus-r work on unwind protection and object lifetimes helped shape shi, a
header-only C++20 library for R interoperability. The 0.1.0 MVP came together
alongside tada.shi, the separate R package that distributes its headers. Romain
expects the split to pay off, even though it adds work to keep the repositories
in sync.

Romain’s way of working also changed. The week started with Romain manually
applying ChatGPT-generated code; on December 9, Romain began working directly
with Claude and Codex. By December 10, Romain could alternate between the two
workstreams without finding the context switching burdensome.

On December 10, Romain also started this journal. Entries for January to
November were rebuilt from public project records, and activity graphs now show
Romain’s own work by workstream. Romain decided to count only the issue closures
Romain made, so maintainers closing older issues no longer show up as Romain’s
activity.

## Activity

![Journal activity by repository in December 2026 with entries through December
10, coloured by workstream. A dot marks a day with a journal entry for the
repository. Ribbons join consecutive days, bridging weekends without
entries.](activity.png)

![Daily GitHub pull request openings and merges, issue openings and issue
closures Romain made, on items Romain authored in the repositories shown above,
counted in Paris time.](github-volume.png)

## Daily summaries

- [02](2026-12-02.md) — Opened a simpler CMake build workflow for xeus-r.
- [03](2026-12-03.md) — Split R and xeus execution threads, moved widget HTTP serving, and opened the native REPL PR.
- [04](2026-12-04.md) — Raised xeus-r dependency minimums and opened the cpp11 build integration.
- [05](2026-12-05.md) — Merged cpp11 build and runtime changes, opened the Pixi proposal, and began shi API design.
- [07](2026-12-07.md) — Moved xeus-r toward cpp11, fixed UTF-8 handling, and sketched shi's C++20 API.
- [08](2026-12-08.md) — Advanced the native R REPL, improved build tooling, and expanded shi's design.
- [09](2026-12-09.md) — Started working with Claude and Codex as the native REPL neared merge and shi's MVP opened.
- [10](2026-12-10.md) — Merged the native REPL and shi's MVP, moved xeus-r to Pixi, and started the journal.
