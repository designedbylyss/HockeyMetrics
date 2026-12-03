
#' Visualize NHL Statistics
#'
#' Creates a scatter plot comparing two numerical
#' hockey statistics and colors observations by team.
#'
#' @param data A data frame containing hockey statistics.
#' @param x Character string identifying the x-axis column.
#' @param y Character string identifying the y-axis column.
#'
#' @return A ggplot object displaying hockey statistics.
#'
#' @examples
#' stats <- data.frame(
#'   team = c("Utah Mammoth", "Arizona Coyotes"),
#'   goals = c(30, 25),
#'   assists = c(40, 35)
#' )
#' visualize_stats(stats)
#'
#' @export
visualize_stats <- function(data, x = "goals",
                            y = "assists") {

  required <- c("team", x, y)

  if (!is.data.frame(data) ||
      !all(required %in% names(data))) {
    stop("The required columns are missing.")
  }

  if (!is.numeric(data[[x]]) ||
      !is.numeric(data[[y]])) {
    stop("The selected statistics must be numeric.")
  }

  ggplot2::ggplot(
    data,
    ggplot2::aes(
      x = .data[[x]],
      y = .data[[y]],
      color = .data$team
    )
  ) +
    ggplot2::geom_point(size = 3) +
    ggplot2::labs(
      title = paste("NHL", x, "vs.", y),
      x = x,
      y = y,
      color = "Team"
    ) +
    ggplot2::theme_minimal()
}

