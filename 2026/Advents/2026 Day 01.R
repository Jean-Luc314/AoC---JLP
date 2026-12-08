library(tidyverse)

# ID labels for each thing
# Input List of container IDs
# Find 3 most common IDs
# Take product

file_path <- "2026/Inputs/2026 Day 01.txt"
#file_path <- "2026/Inputs/2026 Day 01 - Example.txt"

parse_input <- function(file_path) {

    file_path |>
        read_lines() |>
        as.numeric()

}

id_list <- file_path |> parse_input()

# Part 1
tibble(id = id_list) |>
  count(id, sort = TRUE) |>
  head(3) |>
  pull(id) |>
  prod()

# Part 2
tibble(id = id_list) |>
  count(id, sort = TRUE) |>
  tail(3) |>
  pull(id) |>
  prod()


