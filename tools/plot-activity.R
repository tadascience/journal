#!/usr/bin/env Rscript

library(ggplot2)
author <- "Romain"
invisible(Sys.setlocale("LC_TIME", "C"))

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L || !grepl("^[0-9]{4}(-(0[1-9]|1[0-2]|Q[1-4]))?$", args)) {
  stop("Usage: Rscript tools/plot-activity.R YYYY[-MM|-Qn]", call. = FALSE)
}

period <- args[[1]]
year <- substr(period, 1, 4)
quarterly <- grepl("Q", period, fixed = TRUE)
annual <- nchar(period) == 4L
# Years and quarters are drawn in Monday-start weeks, from the yearly data.
weekly <- annual || quarterly
suffix <- substr(period, 6, 7)
folder <- if (annual) year else file.path(year, suffix)
data_folder <- if (weekly) year else folder
first_month <- if (annual) 1L else if (quarterly) {
  3L * as.integer(substr(suffix, 2, 2)) - 2L
} else as.integer(suffix)
first_day <- as.Date(sprintf("%s-%02d-01", year, first_month))
next_period <- seq(first_day, by = if (annual) "year" else if (quarterly) "3 months" else "month",
                   length.out = 2L)[2]
dates <- seq(first_day, next_period - 1, by = "day")
calendar <- data.frame(day = seq_along(dates), weekday = as.POSIXlt(dates)$wday)
last_edge <- nrow(calendar) + 0.5
# Day numbers in a quarter count from its first day; the yearly data count from January 1.
day_offset <- if (quarterly) as.integer(first_day - as.Date(paste0(year, "-01-01"))) else 0L
data_days <- if (weekly) {
  as.integer(as.Date(paste0(year, "-12-31")) - as.Date(paste0(year, "-01-01"))) + 1L
} else nrow(calendar)

counts <- read.csv(file.path(data_folder, "github-events.csv"))
event_columns <- c("pr_opened", "pr_merged", "issue_opened", "issue_closed")
required <- c("day", event_columns)
if (!all(required %in% names(counts)) || !nrow(counts)) {
  stop("github-events.csv must contain day and all four event columns.", call. = FALSE)
}
values <- as.matrix(counts[required])
if (!is.numeric(values) || any(!is.finite(values)) ||
    any(values < 0 | values != floor(values)) ||
    !identical(sort(as.integer(counts$day)), seq_len(nrow(counts))) ||
    nrow(counts) > data_days) {
  stop("Use non-negative integer counts and one row per day from 1 through the coverage date.",
       call. = FALSE)
}
counts <- counts[order(counts$day), ]
counts$day <- counts$day - day_offset
counts <- counts[counts$day >= 1 & counts$day <= nrow(calendar), ]
if (!nrow(counts)) {
  stop("github-events.csv does not reach ", first_day, ".", call. = FALSE)
}
counts$events <- rowSums(counts[event_columns])
cutoff <- max(counts$day) + 0.5

files <- list.files(year, pattern = paste0("^", year, "-[0-9]{2}-[0-9]{2}[.]md$"),
                    full.names = TRUE, recursive = TRUE)
file_dates <- as.Date(substr(basename(files), 1, 10))
files <- files[file_dates >= first_day & file_dates < next_period]
entries <- lapply(files, readLines, warn = FALSE)
include <- !vapply(entries, function(lines) {
  "<!-- Omit from activity graphs -->" %in% lines
}, logical(1))
files <- files[include]
entries <- entries[include]
links <- unlist(lapply(entries, function(lines) {
  regmatches(lines, gregexpr("https://github[.]com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+/", lines))
}), use.names = FALSE)
# Repositories that moved: older links and CSV rows use the former name.
renamed <- c("romainfrancois/xeus-r-htmlwidget" = "tadascience/xeus-r-htmlwidget")
canonical <- function(repo) {
  ifelse(repo %in% names(renamed), unname(renamed[repo]), repo)
}
repos <- unique(canonical(sub("^https://github[.]com/(.*)/$", "\\1", links)))
repo_names <- basename(repos)
activity <- do.call(rbind, Map(function(path, lines) {
  headings <- sub("^## ", "", grep("^## ", lines, value = TRUE))
  short_names <- intersect(headings, repo_names)
  if (any(vapply(short_names, function(name) sum(repo_names == name) > 1, logical(1)))) {
    stop("Use owner/repo headings for ambiguous repository names in ", path, call. = FALSE)
  }
  matches <- repos[repo_names %in% headings | repos %in% headings]
  entry_date <- as.Date(substr(basename(path), 1, 10))
  data.frame(day = rep(as.integer(entry_date - first_day) + 1L, length(matches)),
             repo = matches)
}, files, entries))
if (is.null(activity) || !nrow(activity)) {
  stop("No repository headings matched GitHub links in the daily entries.", call. = FALSE)
}
projects <- unique(activity$repo)
if (any(activity$day < 1 | activity$day > max(counts$day))) {
  stop("Extend github-events.csv through the latest daily entry.", call. = FALSE)
}
# Rows are grouped by workstream, then ordered by first activity.
# Repositories without a workstream are one-offs, shown in grey at the bottom.
workstreams <- c(
  "jupyter-xeus/xeus-r" = "R kernel", "tadascience/hera" = "R kernel",
  "tadascience/shi" = "shi", "tadascience/tada.shi" = "shi",
  "jupyter-xeus/xeus" = "xeus and widgets",
  "tadascience/xeus-r-htmlwidget" = "xeus and widgets"
)
workstream_colors <- c("R kernel" = "#036853", "shi" = "#315CB2",
                       "xeus and widgets" = "#8A4A22", "Other" = "#98A2AD")
workstream_of <- function(repo) {
  ws <- unname(workstreams[repo])
  factor(ifelse(is.na(ws), "Other", ws), levels = names(workstream_colors))
}
first_active <- tapply(activity$day, activity$repo, min)[projects]
projects <- projects[order(workstream_of(projects), first_active, tolower(projects))]
if (weekly) {
  repo_events <- read.csv(file.path(data_folder, "github-events-by-repo.csv"))
  repo_events$repo <- canonical(repo_events$repo)
  repo_events$day <- repo_events$day - day_offset
  repo_events <- repo_events[repo_events$day >= 1 & repo_events$day <= nrow(calendar), ]
  if (!all(c("day", "repo", "events", "commits") %in% names(repo_events)) ||
      anyNA(repo_events) || any(!repo_events$repo %in% projects) ||
      any(!repo_events$day %in% counts$day) || any(repo_events$events < 0) ||
      any(repo_events$events != floor(repo_events$events)) ||
      any(repo_events$commits < 0 | repo_events$commits != floor(repo_events$commits)) ||
      anyDuplicated(repo_events[c("day", "repo")])) {
    stop("Use one row per repository and day with non-negative integer event and commit counts.",
         call. = FALSE)
  }
  repo_totals <- tabulate(rep(repo_events$day, repo_events$events), nbins = nrow(counts))
  if (any(repo_totals != counts$events)) {
    stop("Repository event counts must add up to the daily event totals.", call. = FALSE)
  }
  week_offset <- (calendar$weekday[1] + 6L) %% 7L
  week <- (calendar$day + week_offset - 1L) %/% 7L + 1L
  counts <- aggregate(events ~ day, data = transform(counts, day = week[day]), sum)
  activity <- unique(transform(activity, day = week[day]))
  if (nrow(repo_events)) {
    repo_weeks <- aggregate(cbind(events, commits) ~ day + repo,
                            transform(repo_events, day = week[day]), sum)
    repo_weeks$volume <- repo_weeks$events + as.integer(repo_weeks$commits > 0)
    activity <- merge(activity, repo_weeks[c("day", "repo", "volume")],
                      by = c("day", "repo"), all.x = TRUE)
  } else {
    activity$volume <- 0L
  }
  activity$volume[is.na(activity$volume)] <- 0L
  calendar <- data.frame(day = seq_len(max(week)))
  last_edge <- nrow(calendar) + 0.5
  cutoff <- max(counts$day) + 0.5
}
activity$row <- length(projects) + 1 - match(activity$repo, projects)
activity$workstream <- workstream_of(activity$repo)
# Runs of consecutive active periods, drawn as ribbons in the yearly view.
activity <- activity[order(activity$repo, activity$day), ]
# In monthly graphs, a weekend without an entry does not end a streak.
joined <- function(a, b) {
  b - a == 1 || (!weekly && b - a > 1 &&
                   all(as.POSIXlt(dates[seq(a + 1, b - 1)])$wday %in% c(0, 6)))
}
n_act <- nrow(activity)
run_id <- cumsum(c(TRUE, !mapply(joined, activity$day[-n_act], activity$day[-1]) |
                     activity$repo[-1] != activity$repo[-n_act]))
runs <- do.call(rbind, lapply(split(activity, run_id), function(r) {
  data.frame(row = r$row[1], workstream = r$workstream[1],
             start = min(r$day), end = max(r$day))
}))
runs <- runs[runs$end > runs$start, ]


future <- calendar$day > cutoff
day_boundaries <- if (weekly) numeric() else calendar$day[-1] - 0.5
# Tints of the tada.science pink accent (#E99AB9).
pink_bands <- function(alternate, future) {
  ifelse(future, ifelse(alternate, "#FEFCFD", "#FDF8FA"),
         ifelse(alternate, "#FDF6F9", "#FAE7EE"))
}
if (weekly) {
  month_start <- which(format(dates, "%d") == "01")
  axis_days <- (month_start + week_offset - 1L) / 7 + 0.5
  axis_labels <- format(dates[month_start], "%b")
  major_boundaries <- numeric()
  month_edges <- c(0.5, axis_days[-1], last_edge)
  band_edges <- sort(unique(c(month_edges, cutoff)))
  bands <- data.frame(left = head(band_edges, -1), right = tail(band_edges, -1))
  bands$fill <- pink_bands(TRUE, bands$left >= cutoff)
} else {
  weekend <- calendar$weekday %in% c(0, 6)
  calendar$fill <- pink_bands(weekend, future)
  major_boundaries <- calendar$day[calendar$weekday == 1] - 0.5
  axis_days <- calendar$day
  axis_labels <- format(dates, "%d")
  bands <- transform(calendar, left = day - 0.5, right = day + 0.5)
}

activity_panel <- function(bottom, top, guides, axis_position) {
  month_guides <- if (weekly && axis_position == "top") axis_days else numeric()
  ggplot() +
    annotate("rect", xmin = bands$left, xmax = bands$right,
             ymin = bottom, ymax = top, fill = bands$fill) +
    annotate("segment", x = 0.5, xend = cutoff, y = guides, yend = guides,
             colour = "#A5BACB", linewidth = 0.23) +
    annotate("segment", x = cutoff, xend = last_edge, y = guides, yend = guides,
             colour = "#DDE5ED", linewidth = 0.23) +
    geom_vline(xintercept = day_boundaries, colour = "white", linewidth = 0.28) +
    geom_vline(xintercept = major_boundaries[major_boundaries < cutoff],
               colour = "#8298AD", linewidth = 0.45) +
    geom_vline(xintercept = major_boundaries[major_boundaries >= cutoff],
               colour = "#C4D1DD", linewidth = 0.35) +
    geom_vline(xintercept = if (any(future)) cutoff else numeric(),
               colour = "#65788B", linetype = "dashed", linewidth = 0.35) +
    geom_vline(xintercept = month_guides, colour = "#8298AD", linewidth = 0.3) +
    scale_x_continuous(breaks = axis_days, labels = axis_labels,
                       limits = c(0.5, last_edge), expand = expansion(0), position = axis_position) +
    theme_minimal(base_size = 12) +
    theme(panel.grid = element_blank(), axis.title = element_blank(),
          axis.text = element_text(colour = "#172A3C"),
          axis.text.x = element_text(face = "bold", size = 9, hjust = if (weekly) 0 else 0.5),
          plot.margin = margin(6, 8, 6, 8),
          plot.title = element_text(face = "bold", colour = "#172A3C", size = 12))
}

labels <- sprintf('<span style="color: #727A84;">%s/</span>**%s**',
                  dirname(rev(projects)), basename(rev(projects)))
rows <- seq_along(projects)
streak_limits <- c(0.55, length(projects) + 0.45)
streak_plot <- activity_panel(streak_limits[1], streak_limits[2], rows, "top") +
  scale_y_continuous(breaks = rows, labels = labels, limits = streak_limits, expand = expansion(0)) +
  scale_colour_manual(values = workstream_colors, guide = "none") +
  scale_fill_manual(name = NULL, values = workstream_colors) +
  guides(fill = guide_legend(override.aes = list(size = 3.2), order = 1)) +
  theme(axis.text.y.left = ggtext::element_markdown(hjust = 0, margin = margin(r = 8)),
        legend.position = "bottom", legend.box = "vertical", legend.spacing.y = unit(2, "pt"),
        legend.title = ggtext::element_markdown())
# Ribbons behind the dots join consecutive active days or weeks.
period_word <- if (weekly) "week" else "day"
streak_plot <- streak_plot +
  labs(caption = sprintf(paste("A dot marks a %s with a journal entry for the repository.",
                               if (weekly) "Ribbons join consecutive weeks."
                               else "Ribbons join consecutive days, bridging weekends without entries."),
                         period_word)) +
  theme(plot.caption = element_text(hjust = 0.5, colour = "#727A84", size = 10,
                                    margin = margin(t = 8))) +
  geom_segment(data = runs, aes(x = start, xend = end, y = row, yend = row, colour = workstream),
               linewidth = 5.5, alpha = 0.3, lineend = "round")
if (weekly) {
  size_breaks <- c(1, 10, 50, 200)
  size_breaks <- size_breaks[seq_len(max(2L, findInterval(max(activity$volume) - 1, size_breaks) + 1L))]
  streak_plot <- streak_plot +
    geom_point(data = activity, aes(day, row, fill = workstream, size = volume),
               shape = 21, colour = "white", stroke = 0.45) +
    scale_size(name = paste0("Public GitHub events per week<br>",
                                  '<span style="color: #727A84;">',
                                  paste0("PRs opened or merged · issues opened · issues ", author, " closed · +1 for commits"),
                                  "</span>"),
                    range = c(1.8, 6), breaks = size_breaks,
                    limits = c(0, max(size_breaks, activity$volume))) +
    guides(size = guide_legend(override.aes = list(fill = "#727A84"), order = 2))
} else {
  streak_plot <- streak_plot +
    geom_point(data = activity, aes(day, row, fill = workstream),
               shape = 21, size = 3.2, colour = "white", stroke = 0.45)
}

ticks <- unique(round(pretty(c(0, max(1, counts$events)), n = 4)))
volume_limits <- c(-0.02 * max(ticks), max(ticks))
volume_plot <- activity_panel(volume_limits[1], volume_limits[2], ticks, "bottom") +
  geom_line(data = counts[rep(nrow(counts) > 1, nrow(counts)), ],
            aes(day, events), colour = "#315CB2", linewidth = 0.85) +
  geom_point(data = counts, aes(day, events), shape = 21, fill = "#315CB2",
             colour = "white", stroke = 0.38, size = 2.4) +
  scale_y_continuous(breaks = ticks, limits = volume_limits, expand = expansion(0)) +
  labs(title = if (weekly) paste0("Weekly activity on ", author, "’s GitHub issues and PRs")
       else paste0("Daily activity on ", author, "’s GitHub issues and PRs"))

grDevices::pdf(NULL)
streak_graph <- ggplotGrob(streak_plot)
volume_graph <- ggplotGrob(volume_plot)
grDevices::dev.off()
widths <- grid::unit.pmax(streak_graph$widths, volume_graph$widths)
streak_graph$widths <- widths
volume_graph$widths <- widths
ggsave(file.path(folder, "activity.png"), streak_graph, width = 12.7,
       height = 0.65 + length(projects) * 0.317 + if (weekly) 1.05 else 0.55,
       dpi = 170, bg = "white")
ggsave(file.path(folder, "github-volume.png"), volume_graph, width = 12.7,
       height = 2.35, dpi = 170, bg = "white")
