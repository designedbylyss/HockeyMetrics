
#' Calculate NHL Points Percentage
#'
#' Calculates the percentage of available standings
#' points earned by an NHL team.
#'
#' @param points A numeric vector of standings points.
#' @param games_played A numeric vector of games played.
#'
#' @return A numeric vector containing points percentages.
#'
#' @examples
#' calculate_points_percentage(90, 82)
#' calculate_points_percentage(c(90, 100), c(82, 82))
#'
#' @export
calculate_points_percentage <- function(points,
                                        games_played) {

  if (!is.numeric(points) ||
      !is.numeric(games_played)) {
    stop("Points and games played must be numeric.")
  }

  if (length(points) != length(games_played)) {
    stop("Both vectors must have the same length.")
  }

  if (any(!is.finite(points)) ||
      any(!is.finite(games_played)) ||
      any(games_played <= 0) ||
      any(points < 0) ||
      any(points > 2 * games_played)) {
    stop("Invalid points or games played values.")
  }

  round(points / (2 * games_played) * 100, 2)
}
