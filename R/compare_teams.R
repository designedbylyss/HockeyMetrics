
#' Compare NHL Team Performance
#'
#' Calculates combined goals, assists, and player points
#' for selected NHL teams.
#'
#' @param data A data frame containing team, goals,
#'   assists, and points columns.
#' @param teams A character vector of team names.
#'
#' @return A data frame containing total goals, assists,
#'   and player points for each selected team.
#'
#' @examples
#' stats <- data.frame(
#'   team = c("Utah Mammoth", "Arizona Coyotes"),
#'   goals = c(30, 25),
#'   assists = c(40, 35),
#'   points = c(70, 60)
#' )
#' compare_teams(stats, c("Utah Mammoth", "Arizona Coyotes"))
#'
#' @export
compare_teams <- function(data, teams) {

  required <- c("team", "goals", "assists", "points")

  if (!is.data.frame(data) ||
      !all(required %in% names(data))) {
    stop("Data must contain team, goals, assists, and points.")
  }

  selected <- data[data$team %in% teams, , drop = FALSE]

  if (nrow(selected) == 0) {
    stop("No matching teams were found.")
  }

  grouped <- dplyr::group_by(selected, .data$team)

  dplyr::summarise(
    grouped,
    total_goals = sum(.data$goals, na.rm = TRUE),
    total_assists = sum(.data$assists, na.rm = TRUE),
    total_points = sum(.data$points, na.rm = TRUE),
    .groups = "drop"
  )
}
