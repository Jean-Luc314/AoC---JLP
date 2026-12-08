library(tidyverse)

file_path <- "2025/Inputs/2025 Day 07.txt"
#file_path <- "2025/Inputs/2025 Day 07 - Example.txt"

parse_input <- function(file_path) {

    file_path |>
        read_lines() |>
      map(partial(str_split_1, pattern = ""))

}

detect_beam <- function(trajectory) which((trajectory == "^") | (trajectory == "S"))

split_beam <- function(beam_log, splitter) {
    
    if (length(beam_log$beams) == 0) {
        beam_log$beams <- splitter
    }  else if (splitter %in% beam_log$beams) {
        beam_log$counter <- beam_log$counter + 1
        beam_log$beams <- sort(unique(c(beam_log$beams[beam_log$beams != splitter], splitter + c(-1, 1))))
    }
    
    beam_log
    
}

step_manifold <- function(beam_log, manifold) {
    reduce(detect_beam(manifold), split_beam, .init = beam_log)
}

# Part 1
part_1 <- function(file_path) {
    
    input <- parse_input(file_path)
    beam_log <- list(beams = numeric(), counter = 0)
    beam_projection <- reduce(input, step_manifold, .init = beam_log)
    
    beam_projection$counter
    
}
part_1(file_path) # 1638


input <- parse_input(file_path)


world_lines <- list(`0` = numeric())
#world_lines <- list(`0` = detect_beam(input[[1]]))
for (t in seq_along(input)) {
  
  print(scales::percent(t / length(input)))
  
    splitter <- detect_beam(input[[t]])
    
    t_last <- as.character(t - 1)
    t_this <- as.character(t)
    world_lines[[t_this]] <- world_lines[[t_last]]
    
    if (t == 1) {
        world_lines[[t_this]] <- list(detect_beam(input[[t]]))
      } else {
        for (i in seq_along(world_lines[[t_last]])) {
          path <- world_lines[[t_last]][[i]]
          if (any(last(path) == splitter)) {
            world_lines[[t_this]][[i]] <- c(path, last(path) - 1)
            world_lines[[t_this]] <- append(world_lines[[t_this]], list(c(path, last(path) + 1)))
          }
        }
        
      }
        
}

length(last(world_lines))
