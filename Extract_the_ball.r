# ── R Programming League: extract function ──
# Returns the correctly formatted output for input "1", "2", or a word.
extract_league <- function(input) {
  input <- trimws(as.character(input))
  
  if (input == "1") {
    word <- "Ball"
    chars <- strsplit(tolower(word), "")[[1]]
    return(paste0("[", chars, "]", collapse = " "))
    
  } else if (input == "2") {
    return("[[ball]]")
    
  } else if (nchar(input) == 0) {
    return("No letters to display.")
    
  } else {
    chars <- strsplit(tolower(input), "")[[1]]
    return(paste0("[", chars, "]", collapse = " "))
  }
}

# ── Interactive script ──
cat("Type 1 for [b] [a] [l] [l], 2 for [[ball]], or any word: ")
user_input <- readline()
result <- extract_league(user_input)
cat("Result:", result, "\n")
