
RemoveYAMLfrontmatter = function(folder) {
  # folder = "C:/MEGA/Obsidian/python"
  
  # Get Markdown files
  files = GetObsidianNotes(folder,include_index = TRUE)
  
  for (file in files) {
      
      lines = readLines(file, warn = FALSE)
      
      i = which(lines == "<!-- END -->")[1]
      
      if (!is.na(i)) {
        message("Removing YAML frontmatter from: ", file)
        lines = lines[(i + 1):length(lines)]
        writeLines(lines,file)
      } else {
        message("No YAML frontmatter found in: ", file)
      }
       
  }
  
}
