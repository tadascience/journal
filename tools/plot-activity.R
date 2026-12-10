#!/usr/bin/env Rscript

library(ggplot2)

args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L || !grepl("^[0-9]{4}-(0[1-9]|1[0-2])$", args)) {
  stop("Usage: Rscript tools/plot-activity.R YYYY-MM", call. = FALSE)
}

month <- args[[1]]
folder <- file.path(substr(month, 1, 4), substr(month, 6, 7))
first_day <- as.Date(paste0(month, "-01"))
next_month <- seq(first_day, by = "month", length.out = 2L)[2]
dates <- seq(first_day, next_month - 1, by = "day")
calendar <- data.frame(day = seq_along(dates), weekday = as.POSIXlt(dates)$wday)
last_edge <- nrow(calendar) + 0.5

counts <- read.csv(file.path(folder, "github-events.csv"))
event_columns <- c("pr_opened", "pr_merged", "issue_opened", "issue_closed")
required <- c("day", event_columns)
if (!all(required %in% names(counts)) || !nrow(counts)) {
  stop("github-events.csv must contain day and all four event columns.", call. = FALSE)
}
values <- as.matrix(counts[required])
if (!is.numeric(values) || any(!is.finite(values)) ||
    any(values < 0 | values != floor(values)) ||
    !identical(sort(as.integer(counts$day)), seq_len(nrow(counts))) ||
    nrow(counts) > nrow(calendar)) {
  stop("Use non-negative integer counts and one row per day from 1 through the coverage date.",
       call. = FALSE)
}
counts <- counts[order(counts$day), ]
counts$events <- rowSums(counts[event_columns])
cutoff <- max(counts$day) + 0.5

files <- list.files(folder, pattern = paste0("^", month, "-[0-9]{2}[.]md$"), full.names = TRUE)
entries <- lapply(files, readLines, warn = FALSE)
links <- unlist(lapply(entries, function(lines) {
  regmatches(lines, gregexpr("https://github[.]com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+/", lines))
}), use.names = FALSE)
repos <- unique(sub("^https://github[.]com/(.*)/$", "\\1", links))
repo_names <- basename(repos)
activity <- do.call(rbind, Map(function(path, lines) {
  headings <- sub("^## ", "", grep("^## ", lines, value = TRUE))
  short_names <- intersect(headings, repo_names)
  if (any(vapply(short_names, function(name) sum(repo_names == name) > 1, logical(1)))) {
    stop("Use owner/repo headings for ambiguous repository names in ", path, call. = FALSE)
  }
  matches <- repos[repo_names %in% headings | repos %in% headings]
  data.frame(day = rep(as.integer(substr(basename(path), 9, 10)), length(matches)),
             repo = matches)
}, files, entries))
if (is.null(activity) || !nrow(activity)) {
  stop("No repository headings matched GitHub links in the daily entries.", call. = FALSE)
}
projects <- unique(activity$repo)
if (any(activity$day < 1 | activity$day > max(counts$day))) {
  stop("Extend github-events.csv through the latest daily entry.", call. = FALSE)
}
projects <- projects[order(basename(projects), projects)]
activity$row <- length(projects) + 1 - match(activity$repo, projects)
streaks <- activity[paste(activity$repo, activity$day + 1) %in% paste(activity$repo, activity$day), ]

project_colors <- c(
  "jupyter-xeus/xeus-r" = "#036853", "tadascience/hera" = "#036853",
  "tadascience/shi" = "#315CB2", "tadascience/tada.shi" = "#315CB2",
  "jupyter-xeus/xeus" = "#8A4A22", "romainfrancois/xeus-r-htmlwidget" = "#8A4A22"
)
activity$color <- unname(project_colors[activity$repo])
activity$color[is.na(activity$color)] <- "#315CB2"
streaks$color <- activity$color[match(streaks$repo, activity$repo)]

weekend <- calendar$weekday %in% c(0, 6)
future <- calendar$day > cutoff
calendar$fill <- ifelse(weekend, "#F3F4F6", "#E4F0FB")
calendar$fill[future] <- ifelse(weekend[future], "#FAFAFB", "#F1F6FC")
mondays <- calendar$day[calendar$weekday == 1] - 0.5

activity_panel <- function(bottom, top, guides, axis_position) {
  ggplot() +
    geom_rect(data = calendar, aes(xmin = day - 0.5, xmax = day + 0.5, fill = fill),
              ymin = bottom, ymax = top) +
    scale_fill_identity() +
    annotate("segment", x = 0.5, xend = cutoff, y = guides, yend = guides,
             colour = "#A5BACB", linewidth = 0.23) +
    annotate("segment", x = cutoff, xend = last_edge, y = guides, yend = guides,
             colour = "#DDE5ED", linewidth = 0.23) +
    geom_vline(xintercept = calendar$day[-1] - 0.5, colour = "white", linewidth = 0.28) +
    geom_vline(xintercept = mondays[mondays < cutoff], colour = "#8298AD", linewidth = 0.45) +
    geom_vline(xintercept = mondays[mondays >= cutoff], colour = "#C4D1DD", linewidth = 0.35) +
    geom_vline(xintercept = if (any(future)) cutoff else numeric(),
               colour = "#65788B", linetype = "dashed", linewidth = 0.35) +
    scale_x_continuous(breaks = calendar$day, labels = format(dates, "%d"),
                       limits = c(0.5, last_edge), expand = expansion(0), position = axis_position) +
    theme_minimal(base_size = 12) +
    theme(panel.grid = element_blank(), axis.title = element_blank(),
          axis.text = element_text(colour = "#172A3C"),
          axis.text.x = element_text(face = "bold", size = 9),
          plot.margin = margin(6, 8, 6, 8),
          plot.title = element_text(face = "bold", colour = "#172A3C", size = 12))
}

labels <- sprintf('<span style="color: #727A84;">%s/</span>**%s**',
                  dirname(rev(projects)), basename(rev(projects)))
rows <- seq_along(projects)
streak_limits <- c(0.55, length(projects) + 0.45)
streak_plot <- activity_panel(streak_limits[1], streak_limits[2], rows, "top") +
  geom_segment(data = streaks, aes(x = day, xend = day + 1, y = row, yend = row, colour = color),
               linewidth = 0.9) +
  scale_colour_identity() +
  geom_point(data = activity, aes(day, row, fill = color),
             shape = 21, size = 3.2, colour = "white", stroke = 0.45) +
  scale_y_continuous(breaks = rows, labels = labels, limits = streak_limits, expand = expansion(0)) +
  theme(axis.text.y.left = ggtext::element_markdown(hjust = 0, margin = margin(r = 8)))

ticks <- unique(round(pretty(c(0, max(1, counts$events)), n = 4)))
volume_limits <- c(-0.02 * max(ticks), max(ticks))
volume_plot <- activity_panel(volume_limits[1], volume_limits[2], ticks, "bottom") +
  geom_line(data = counts[rep(nrow(counts) > 1, nrow(counts)), ],
            aes(day, events), colour = "#315CB2", linewidth = 0.85) +
  geom_point(data = counts, aes(day, events), shape = 21, fill = "#315CB2",
             colour = "white", stroke = 0.38, size = 2.4) +
  scale_y_continuous(breaks = ticks, limits = volume_limits, expand = expansion(0)) +
  labs(title = "GitHub events per day")

grDevices::pdf(NULL)
streak_graph <- ggplotGrob(streak_plot)
volume_graph <- ggplotGrob(volume_plot)
grDevices::dev.off()
widths <- grid::unit.pmax(streak_graph$widths, volume_graph$widths)
streak_graph$widths <- widths
volume_graph$widths <- widths
ggsave(file.path(folder, "activity.png"), streak_graph, width = 12.7,
       height = 0.65 + length(projects) * 0.317, dpi = 170, bg = "white")
ggsave(file.path(folder, "github-volume.png"), volume_graph, width = 12.7,
       height = 2.35, dpi = 170, bg = "white")
