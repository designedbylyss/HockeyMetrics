
#' Analyze NHL Goaltender Performance
#'
#' Calculates save percentages and ranks goaltenders
#' according to their performance.
#'
#' @param data A data frame containing goalie, saves,
#'   and shots_against columns.
#'
#' @return A data frame containing the original statistics
#'   and calculated save percentages.
#'
#' @examples
#' goalies <- data.frame(
#'   goalie = c("Goalie A", "Goalie B", "Goalie C"),
#'   saves = c(920, 850, 975),
#'   shots_against = c(1000, 950, 1050)
#' )
#' analyze_goalies(goalies)
#'
#' @export
analyze_goalies <- function(data) {

  required <- c("goalie", "saves", "shots_against")

  if (!is.data.frame(data) ||
      !all(required %in% names(data))) {
    stop("Required goalie statistics are missing.")
  }

  if (!is.numeric(data$saves) ||
      !is.numeric(data$shots_against) ||
      anyNA(data$saves) ||
      anyNA(data$shots_against) ||
      any(data$shots_against <= 0) ||
      any(data$saves < 0) ||
      any(data$saves > data$shots_against)) {
    stop("Invalid saves or shots against values.")
  }

  data$save_percentage <- round(
    data$saves / data$shots_against * 100,
    2
  )

  dplyr::arrange(
    data,
    dplyr::desc(.data$save_percentage)
  )
}
