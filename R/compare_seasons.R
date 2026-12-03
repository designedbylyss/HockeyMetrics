
#' Compare NHL Seasonal Performance
#'
#' Calculates the average of a selected statistic
#' for each team and season.
#'
#' @param data A data frame containing team, season,
#'   and numerical statistics.
#' @param statistic A character string identifying
#'   the statistic to compare.
#'
#' @return A data frame containing average statistics
#'   grouped by team and season.
#'
#' @examples
#' stats <- data.frame(
#'   team = c("Arizona Coyotes", "Arizona Coyotes",
#'            "Utah Mammoth", "Utah Mammoth"),
#'   season = c("2022-23", "2023-24",
#'              "2024-25", "2025-26"),
#'   goals = c(220, 250, 260, 275)
#' )
#' compare_seasons(stats, "goals")
#'
#' @export
compare_seasons <- function(data, statistic) {

  required <- c("team", "season", statistic)

  if (!is.data.frame(data) ||
      !all(required %in% names(data))) {
    stop("Required columns are missing.")
  }

  if (!is.numeric(data[[statistic]])) {
    stop("The selected statistic must be numeric.")
  }

  grouped <- dplyr::group_by(
    data,
    .data$team,
    .data$season
  )

  dplyr::summarise(
    grouped,
    average = mean(.data[[statistic]], na.rm = TRUE),
    .groups = "drop"
  )
}
