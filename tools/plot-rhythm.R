#!/usr/bin/env Rscript

# Draws the graph of a month and of its days, with rhythm:
#
#   Rscript tools/plot-rhythm.R 2026-12
#
# It writes YYYY/MM/activity.png, and YYYY/MM/YYYY-MM-DD.png for each day that
# has an entry. Only public activity is read.

library(rhythm)

# The names of days and months do not depend on the computer.
invisible(Sys.setlocale("LC_TIME", "C"))

month <- commandArgs(trailingOnly = TRUE)
if (length(month) != 1L || !grepl("^[0-9]{4}-(0[1-9]|1[0-2])$", month)) {
  stop("Usage: Rscript tools/plot-rhythm.R YYYY-MM", call. = FALSE)
}
folder <- file.path(substr(month, 1, 4), substr(month, 6, 7))
config <- yaml::read_yaml("colette.yml")
tz <- config$timezone

# The day until which the activity was checked.
first <- as.Date(paste0(month, "-01"))
checked <- read.csv(file.path(folder, "github-events.csv"))$day
known_until <- first + max(checked) - 1

activity <- github_activity(config$author$github, month, tz = tz)
moved <- unlist(config$sources$renamed)
activity$activity <- ifelse(
  activity$repo %in% names(moved),
  moved[activity$repo],
  activity$repo
)
# The repositories of the journal, without the journal itself.
covered <- Reduce(
  `|`,
  lapply(glob2rx(config$sources$repos), grepl, activity$repo)
)
activity <- activity[
  covered &
    activity$repo != "tadascience/journal" &
    as.Date(activity$time, tz = tz) <= known_until,
]
if (!nrow(activity)) {
  stop("No activity in ", month, ".", call. = FALSE)
}

streams <- config$graphs$workstreams
groups <- lapply(streams, function(stream) unlist(stream$repos))
names(groups) <- vapply(streams, function(stream) stream$name, "")
colours <- vapply(streams, function(stream) stream$colour, "")
names(colours) <- names(groups)

draw <- function(view, file) {
  r <- rhythm(
    activity,
    view,
    groups = groups,
    known_until = known_until,
    tz = tz
  )
  if (nrow(r$rows)) {
    save_rhythm(plot(r, colours = colours), file.path(folder, file))
    cat(file.path(folder, file), "\n")
  }
}

draw(month, "activity.png")
entries <- list.files(folder, "^[0-9]{4}-[0-9]{2}-[0-9]{2}[.]md$")
for (day in sub("[.]md$", "", entries)) {
  if (as.Date(day) <= known_until) {
    draw(day, paste0(day, ".png"))
  }
}
