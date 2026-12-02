
InsertYAMLfrontmatter = function(folder) {
  yaml_file = paste0(basename(folder),".yaml")
  yaml_file = file.path("yaml",yaml_file)
  
  # Read YAML template
  yaml = readLines(
    yaml_file,
    warn = FALSE,
    encoding = "UTF-8"
  )
  
  # Get Markdown files
  files = GetObsidianNotes(folder,include_index = TRUE)
  
  for (file in files) {
    
    # Read note
    lines = readLines(
      file,
      warn = FALSE,
      encoding = "UTF-8"
    )
    
    # Skip notes that already have YAML frontmatter
    if (length(lines) > 0 && trimws(lines[1]) == "---") {
      message(file," already has YAML frontmatter. Skipping.")
      next
    }
    
    # Insert YAML at the beginning
    output = c(yaml, "", lines)
    
    # Write modified note
    writeLines(output,file,useBytes = TRUE)
    
    message("YAML frontmatter inserted in: ", file)
  }
  
}
