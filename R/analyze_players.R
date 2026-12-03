
#' Analyze NHL Player Statistics
#'
#' Ranks players by total points and optionally filters
#' players by position.
#'
#' @param data A data frame containing player, position,
#'   and points columns.
#' @param position An optional character vector of
#'   player positions.
#'
#' @return A data frame of players ranked by points.
#'
#' @examples
#' players <- data.frame(
#'   player = c("Player A", "Player B", "Player C"),
#'   position = c("Forward", "Defense", "Forward"),
#'   points = c(75, 40, 85)
#' )
#' analyze_players(players)
#' analyze_players(players, position = "Forward")
#'
#' @export
analyze_players <- function(data, position = NULL) {

  required <- c("player", "position", "points")

  if (!is.data.frame(data) ||
      !all(required %in% names(data))) {
    stop("Data must contain player, position, and points.")
  }

  if (!is.null(position)) {
    data <- data[data$position %in% position, , drop = FALSE]
  }

  dplyr::arrange(data, dplyr::desc(.data$points))
}
