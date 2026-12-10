# December 2026

So far this month, I’ve worked on two parallel streams around R and C++.

In xeus-r, I moved more of the interpreter to cpp11 and helped bring the
native R REPL into `main`. As 0.12.0 approaches, the kernel is moving away
from IRkernel and taking ownership of its R runtime code. That gives hera
a clearer role as a thin extension package. Pixi now provides the
development and CI environment.

The xeus-r work also helped shape shi, a header-only C++20 library for R
interoperability. The 0.1.0 MVP came together alongside tada.shi, the
separate R package that distributes its headers. I expect the split to
pay off, even though it adds work to keep the repositories in sync.

I also changed how I work. I started the week manually applying
ChatGPT-generated code, then began working directly with Claude and
Codex on December 9. By December 10, I could alternate between the two
workstreams without finding the context switching burdensome.

[7 December](2026-12-07.md) · [8 December](2026-12-08.md) · [9 December](2026-12-09.md) · [10 December](2026-12-10.md)
