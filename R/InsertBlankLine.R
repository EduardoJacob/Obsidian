
InsertBlankLine = function(folder) {
  
  # Get Markdown files
  files = GetObsidianNotes(folder,include_index = TRUE)
  
  for (file in files) {
    # Appends a blank line
    cat("\n", file = file, append = TRUE)
    
    message("Blank Line inserted in: ", file)
  }
  
}
