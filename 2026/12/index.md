# December 2026

December began with a kernel and ended with an ecosystem. At the start of the month, Romain was rebuilding the inside of xeus-r, the kernel that runs R in Jupyter. By the end, xeus-r and its companion package hera had reached 1.0.0, and a family of R packages, many paired with a JupyterLab extension, was growing around them under a new name, paon.science. Romain's own account of the first part of the month, written when xeus-r was still heading for a version 0.12.0, shows where it started:

So far this month, I’ve worked on two parallel streams around R and C++.

In xeus-r, I started by keeping R on the main thread and moving xeus to a worker
thread. That laid the groundwork for the native R REPL, which merged into `main`
on December 10. I introduced cpp11 first as a build dependency, then used it for
safer R calls and object handling in the interpreter. I also simplified the
build and validation workflow, and Pixi became the shared environment for
development and CI.

As 0.12.0 approaches, xeus-r is moving away from IRkernel and taking ownership
of the R code it needs to run. I moved HTTP serving for HTML widgets into the
widget integration, and hera is becoming a thin package for extending the
kernel.

The xeus-r work on unwind protection and object lifetimes helped shape shi, a
header-only C++20 library for R interoperability. The 0.1.0 MVP came together
alongside tada.shi, the separate R package that distributes its headers. I
expect the split to pay off, even though it adds work to keep the repositories
in sync.

I also changed how I work. I started the week manually applying
ChatGPT-generated code, then began working directly with Claude and Codex on
December 9. By December 10, I could alternate between the two workstreams
without finding the context switching burdensome.

The decision that shaped the rest of the month was where to draw the line around the kernel. Romain took hera out of the xeus-r repository and put the rule this way: "hera must serve the purpose of extending, what stays in the kernel is bare bones". Romain then applied it again and again: the display of rich values, error panels, notifications, the status bar, progress and code completion each got a package of their own. For this to work, Romain had JupyterLab announce to R what it can show, so that a package can tell when nobody would see its output. Asked why he went further than a better kernel, Romain answered that "the way jupyter is invites modularity, each of these packages serve a purpose and can live at its own rhythm, eventually each with a different group of maintainers". Those maintainers are a hope for now, not an arrangement.

Small packages also made it easier to publish in steps. After xeus-r and hera, Romain announced version 0.1.0 of the packages for display, notifications, the status bar, errors and progress, each with an article and a notebook to run. Releasing taught something too: Romain described two late changes to the kernel's error data as "discovery after releasing". Other ideas were tried and set aside. Romain closed his explorations of a closer integration with Shiny without merging them, because they "went beyond what we want for now".

The other lasting change is in how the work gets done. Romain set up a team of AI agents with distinct roles, among them René for reviews and Colette, who drafts this journal, and turned Colette from a Python command line tool into an R package with a Shiny application, to stay close to a technology he knows. In the middle of the month he said: "agents make me more productive and ambitious, but I don't want to lose control". At the end of it, he said that "things have shifted a bit, I am much more interested in the vision than the details of the coding". To decide that a package is ready to release, and one day to hand over, he relies on "testing and community outreach". The same way of working produced several tools beside Jupyter, such as rhythm, which draws this journal's graphs, and gagnant, a new design of his R package for Mistral AI.

The ambition had a cost in focus: shi, one of the two main streams in early December, hardly appears after the middle of the month. Romain sees this as a pause: "tada/shi will come back later, when xeus-r starts using it". In Jupyter, the newest work points towards debugging. A panel now shows the variables of a session and where R stopped, but showing the variables of each frame after an error is still only an idea on the roadmap. At the end of the month, version 1.1.0 of xeus-r and hera was prepared but not yet released, and gagnant's first CRAN release was still open. The larger question for next year is whether others will come to use, and then maintain, what was built so quickly this month.

## Activity

![Public GitHub activity by repository in December 2026, coloured by workstream. A
dot marks a day with commits, issues or pull requests, and a darker ribbon means
more of them. Ribbons join consecutive days, bridging
weekends.](activity.png)

## Daily summaries

✎ edited by Romain; ✎* edited, then revised by an agent.

- [02](2026-12-02.md) — Opened a simpler CMake build workflow for xeus-r.
- [03](2026-12-03.md) — Split R and xeus execution threads, moved widget HTTP serving, and opened the native REPL PR.
- [04](2026-12-04.md) — Raised xeus-r dependency minimums and opened the cpp11 build integration.
- [05](2026-12-05.md) — Merged cpp11 build and runtime changes, opened the Pixi proposal, and began shi API design.
- [07](2026-12-07.md) ✎ — Moved xeus-r toward cpp11, fixed UTF-8 handling, and sketched shi's C++20 API.
- [08](2026-12-08.md) ✎ — Advanced the native R REPL, improved build tooling, and expanded shi's design.
- [09](2026-12-09.md) ✎ — Started working with Claude and Codex as the native REPL neared merge and shi's MVP opened.
- [10](2026-12-10.md) ✎* — Merged the native REPL and shi's MVP, moved xeus-r to Pixi, and started the journal.
- [11](2026-12-11.md) ✎* — Set up René and Colette as team members and merged Letterboxd import in lumiere.
- [12](2026-12-12.md) — Tidied xeus-r's Pixi workflow, proposed Marcel, and began setting minimum R versions.
- [13](2026-12-13.md) ✎ — Turned Colette into an R package with a Shiny application, and presented the team publicly.
- [14](2026-12-14.md) ✎ — Took rhythm out of Colette as its own R package, with a website and a blog post.
- [15](2026-12-15.md) ✎ — Moved the R runtime into xeus-r, made hera a separate package, and reworked error display.
- [16](2026-12-16.md) ✎ — Started the r-jupyter roadmap, notifications and status bar, and merged the 1.0.0 version PRs.
- [17](2026-12-17.md) ✎ — Started iconographe, filmed demos with shinywood, and brought conflicts into a JupyterLab sidebar.
- [18](2026-12-18.md) ✎ — Moved rich display from hera to jupyter.display, merged the widget protocol, and started trailer.
- [21](2026-12-21.md) ✎ — Started the r-jupyter website and jupyter.widgets, and opened work on progress and a kernel log.
- [22](2026-12-22.md) ✎ — Extended progress in JupyterLab, prepared hera 1.0.0, and made R 4.6 the minimum version.
- [23](2026-12-23.md) ✎ — Redesigned the Mistral AI package as gagnant 0.1.0, and prepared slap 2026.12.0.
- [24](2026-12-24.md) ✎ — Named the r-jupyter website paon.science and merged the xeus-r and hera 1.0.0 articles.
- [25](2026-12-25.md) ✎ — Pointed links to paon.science, let packages share a class in display, and prepared xeus-r 1.0.1.
- [28](2026-12-28.md) ✎ — Announced display, notifications, statusbar and errors 0.1.0, each with an article and notebook.
- [29](2026-12-29.md) ✎ — Started the variables panel, connected it to browser(), and prepared jupyter.progress 0.1.0.
- [30](2026-12-30.md) ✎ — Started jupyter.completion, redesigned the error backtrace, and prepared xeus-r and hera 1.1.0.
- [31](2026-12-31.md) ✎ — Announced jupyter.progress 0.1.0 and reported aborted cells that stay busy to xeus.

*Drafted by Colette (AI), Codex and Claude; edited by [Romain](https://github.com/romainfrancois).*
