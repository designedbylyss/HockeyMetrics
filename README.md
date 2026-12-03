
# HockeyMetrics

## Overview

HockeyMetrics is an R package designed to organize, analyze, compare, and visualize National Hockey League (NHL) statistics. The package provides functions for comparing team performance, ranking players, evaluating goaltenders, calculating standings points percentages, and analyzing statistics across multiple seasons.

The goal of HockeyMetrics is to make hockey analytics more accessible to sports fans, students, researchers, and members of the R community while reducing the amount of repetitive code needed to analyze hockey statistics.

## Installation

You can install the development version of HockeyMetrics from [GitHub](https://github.com/designedbylyss/HockeyMetrics) with:

```r
# install.packages("pak")
pak::pak("designedbylyss/HockeyMetrics")
```

Alternatively, you can install the package using devtools:

```r
# install.packages("devtools")
devtools::install_github("designedbylyss/HockeyMetrics")
```

Once installed, load the package:

```r
library(HockeyMetrics)
```

## Package Features

HockeyMetrics contains seven exported functions that support different areas of hockey analytics.

| Function | Description |
|---|---|
| `compare_teams()` | Compares total goals, assists, and player scoring points between teams. |
| `analyze_players()` | Ranks players by points and optionally filters them by position. |
| `visualize_stats()` | Creates customizable scatter plots using ggplot2. |
| `analyze_goalies()` | Calculates save percentages and ranks goaltenders. |
| `calculate_points_percentage()` | Calculates the percentage of available standings points earned. |
| `compare_seasons()` | Compares average statistics across teams and seasons. |
| `hockey_stats()` | Creates an S3 object for organizing hockey statistics. |

## Worked Examples

The following examples use fictional statistics to demonstrate the functionality of HockeyMetrics.

### Creating a Sample Dataset

```r
library(HockeyMetrics)

nhl_data <- data.frame(
  team = c("Utah Mammoth", "Utah Mammoth",
           "Arizona Coyotes", "Arizona Coyotes"),
  season = c("2025-26", "2025-26",
             "2023-24", "2023-24"),
  player = c("Player A", "Player B",
             "Player C", "Player D"),
  position = c("Forward", "Defense",
               "Forward", "Defense"),
  goals = c(30, 10, 25, 8),
  assists = c(35, 20, 30, 15),
  points = c(65, 30, 55, 23)
)
```

### Comparing Teams

The `compare_teams()` function summarizes goals, assists, and player scoring points for selected teams.

```r
compare_teams(
  nhl_data,
  c("Utah Mammoth", "Arizona Coyotes")
)
```

Expected output:

| Team | Total Goals | Total Assists | Total Player Points |
|---|---:|---:|---:|
| Arizona Coyotes | 33 | 45 | 78 |
| Utah Mammoth | 40 | 55 | 95 |

### Analyzing Players

The `analyze_players()` function ranks players based on their total scoring points.

```r
analyze_players(nhl_data)
```

Users can also filter players by position.

```r
analyze_players(nhl_data, position = "Forward")
```

### Analyzing Goaltenders

The `analyze_goalies()` function calculates save percentages using the number of saves and shots against each goaltender.

```r
goalie_data <- data.frame(
  goalie = c("Goalie A", "Goalie B", "Goalie C"),
  saves = c(920, 850, 975),
  shots_against = c(1000, 950, 1050)
)

analyze_goalies(goalie_data)
```

Expected output:

| Goaltender | Saves | Shots Against | Save Percentage |
|---|---:|---:|---:|
| Goalie C | 975 | 1050 | 92.86 |
| Goalie A | 920 | 1000 | 92.00 |
| Goalie B | 850 | 950 | 89.47 |

### Calculating Points Percentage

The `calculate_points_percentage()` function determines the percentage of available standings points earned by a team throughout a season.

```r
calculate_points_percentage(90, 82)
```

Output:

```text
[1] 54.88
```

A team that earns 90 standings points across 82 games earns approximately 54.88% of its available points.

### Comparing Seasons

The `compare_seasons()` function allows users to compare average statistics across teams and seasons.

```r
compare_seasons(nhl_data, "goals")
```

Expected output:

| Team | Season | Average Goals |
|---|---|---:|
| Arizona Coyotes | 2023-24 | 16.5 |
| Utah Mammoth | 2025-26 | 20.0 |

### Visualizing Statistics

The `visualize_stats()` function creates scatter plots that allow users to explore relationships between different hockey statistics.

```r
visualize_stats(
  nhl_data,
  x = "goals",
  y = "assists"
)
```

This example creates a scatter plot comparing goals and assists, with observations distinguished by team.

## S3 Class and Methods

HockeyMetrics includes an S3 class called `hockey_stats`. This class organizes hockey statistics by storing a dataset, team name, and season within a single object.

```r
utah_stats <- hockey_stats(
  data = nhl_data[nhl_data$team == "Utah Mammoth", ],
  team = "Utah Mammoth",
  season = "2025-26"
)

class(utah_stats)
```

The expected class is:

```text
[1] "hockey_stats"
```

The package includes two S3 methods:

- `print.hockey_stats()`: Displays the team name, season, number of observations, and associated dataset.
- `summary.hockey_stats()`: Provides descriptive statistics for the stored dataset.

These methods can be accessed using standard R functions:

```r
print(utah_stats)

summary(utah_stats)
```

## Package Dependencies

HockeyMetrics uses the following R packages:

- **dplyr:** Supports data manipulation, filtering, grouping, and summarization.
- **ggplot2:** Supports the creation of statistical visualizations.
- **rlang:** Supports data masking and column references within functions.

## Documentation

All exported functions include documentation generated using roxygen2. The documentation includes function descriptions, parameters, return values, and executable examples.

Users can access the documentation directly through R:

```r
?compare_teams
?analyze_players
?analyze_goalies
?calculate_points_percentage
?compare_seasons
?visualize_stats
?hockey_stats
```

## Benefits to the R Community

HockeyMetrics provides a collection of reusable functions specifically designed for hockey analytics. Instead of requiring users to repeatedly write code to calculate statistics, compare teams, rank players, or create visualizations, the package combines these tasks into accessible functions.

Unlike packages that primarily focus on retrieving sports statistics from online databases or APIs, HockeyMetrics focuses on analyzing and visualizing existing datasets. This allows users to work with their own hockey statistics without relying on a specific external data source.

The package can benefit sports analytics students, researchers, hockey fans, and R programmers interested in exploring team and player performance.

## Package Development and Verification

HockeyMetrics was successfully developed and tested using the devtools package. The package was verified across the five states of R package development:

1. Source package
2. Bundled package
3. Binary package
4. Installed package
5. In-memory package

The package successfully passed R CMD check with the following results:

```text
0 errors | 0 warnings | 0 notes
```

The current development version is `0.0.0.9000`.

## Future Development

Potential future improvements to HockeyMetrics include:

- Additional advanced hockey performance metrics.
- Expanded team and player comparison functions.
- Additional visualization options.
- Integration with publicly available NHL datasets.
- Predictive modeling and statistical analysis.
- Additional documentation and package vignettes.

## License

HockeyMetrics is distributed under the MIT License.

## Bug Reports and Contributions

Users are encouraged to submit bug reports, suggestions, and potential improvements through the [GitHub Issues page](https://github.com/designedbylyss/HockeyMetrics/issues).

## AI Use Statement

ChatGPT was used to assist with identifying errors, troubleshooting problems, clarifying R package development concepts, and providing guidance with code and documentation when needed. I was responsible for implementing, building, testing, and publishing the HockeyMetrics package.
