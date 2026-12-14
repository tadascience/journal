#!/usr/bin/env Rscript

# Draws the graph of a month and of its days, or of a year, with rhythm:
#
#   Rscript tools/plot-rhythm.R 2026-12
#   Rscript tools/plot-rhythm.R 2026
#
# For a month, it writes YYYY/MM/activity.png, and YYYY/MM/YYYY-MM-DD.png for
# each day that has an entry. Only public activity is read, on GitHub.
#
# For a year, it writes YYYY/activity.png, from YYYY/github-events-by-repo.csv.

library(rhythm)

# The names of days and months do not depend on the computer.
invisible(Sys.setlocale("LC_TIME", "C"))

period <- commandArgs(trailingOnly = TRUE)
if (
  length(period) != 1L || !grepl("^[0-9]{4}(-(0[1-9]|1[0-2]))?$", period)
) {
  stop("Usage: Rscript tools/plot-rhythm.R YYYY or YYYY-MM", call. = FALSE)
}
annual <- nchar(period) == 4L
folder <- if (annual) {
  period
} else {
  file.path(substr(period, 1, 4), substr(period, 6, 7))
}
config <- yaml::read_yaml("colette.yml")
tz <- config$timezone
first <- as.Date(paste0(period, if (annual) "-01-01" else "-01"))

# The day until which the activity was checked.
checked <- read.csv(file.path(folder, "github-events.csv"))$day
known_until <- first + max(checked) - 1

# The name that a repository has now.
moved <- unlist(config$sources$renamed)
current_name <- function(repo) {
  ifelse(repo %in% names(moved), moved[repo], repo)
}

if (annual) {
  counts <- read.csv(file.path(folder, "github-events-by-repo.csv"))
  activity <- data.frame(
    time = first + counts$day - 1,
    activity = current_name(counts$repo),
    count = counts$events + counts$commits
  )
} else {
  activity <- github_activity(config$author$github, period, tz = tz)
  activity$activity <- current_name(activity$repo)
  # The repositories of the journal. The CSV of a year has other ones too.
  covered <- Reduce(
    `|`,
    lapply(glob2rx(config$sources$repos), grepl, activity$repo)
  )
  activity <- activity[covered, ]
}
day <- if (annual) activity$time else as.Date(activity$time, tz = tz)
# Writing the journal is not an activity of the journal.
activity <- activity[
  activity$activity != "tadascience/journal" & day <= known_until,
]
if (!nrow(activity)) {
  stop("No activity in ", period, ".", call. = FALSE)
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

draw(period, "activity.png")
entries <- if (!annual) {
  list.files(folder, "^[0-9]{4}-[0-9]{2}-[0-9]{2}[.]md$")
}
for (day in sub("[.]md$", "", entries)) {
  if (as.Date(day) <= known_until) {
    draw(day, paste0(day, ".png"))
  }
}
