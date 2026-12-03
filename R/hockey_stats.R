
#' Create a Hockey Statistics Object
#'
#' Creates an S3 object containing hockey statistics,
#' a team name, and a season.
#'
#' @param data A data frame containing hockey statistics.
#' @param team A character string identifying the team.
#' @param season A character string identifying the season.
#'
#' @return An object of class hockey_stats.
#'
#' @examples
#' stats <- data.frame(
#'   goals = c(20, 30, 40),
#'   assists = c(25, 35, 45)
#' )
#' object <- hockey_stats(stats, "Utah Mammoth", "2025-26")
#' print(object)
#' summary(object)
#'
#' @export
hockey_stats <- function(data, team, season) {

  if (!is.data.frame(data)) {
    stop("Data must be a data frame.")
  }

  if (!is.character(team) || length(team) != 1 ||
      !is.character(season) || length(season) != 1) {
    stop("Team and season must be character strings.")
  }

  structure(
    list(
      data = data,
      team = team,
      season = season
    ),
    class = "hockey_stats"
  )
}


#' Print a Hockey Statistics Object
#'
#' Displays the team, season, and hockey statistics.
#'
#' @param x An object of class hockey_stats.
#' @param ... Additional arguments passed to print.
#'
#' @return The original object, invisibly.
#'
#' @examples
#' object <- hockey_stats(
#'   data.frame(goals = c(20, 30)),
#'   "Utah Mammoth", "2025-26"
#' )
#' print(object)
#'
#' @export
print.hockey_stats <- function(x, ...) {

  cat("Hockey Statistics Object\n")
  cat("Team:", x$team, "\n")
  cat("Season:", x$season, "\n")
  cat("Observations:", nrow(x$data), "\n\n")

  print(x$data, ...)

  invisible(x)
}


#' Summarize a Hockey Statistics Object
#'
#' Produces descriptive statistics for the data
#' stored in a hockey_stats object.
#'
#' @param object An object of class hockey_stats.
#' @param ... Additional arguments passed to summary.
#'
#' @return A summary of the stored data frame.
#'
#' @examples
#' object <- hockey_stats(
#'   data.frame(goals = c(20, 30, 40)),
#'   "Utah Mammoth", "2025-26"
#' )
#' summary(object)
#'
#' @export
summary.hockey_stats <- function(object, ...) {

  summary(object$data, ...)
}
