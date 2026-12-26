
InsertPrefix = function(folder) {
  prefix = basename(folder)
  
  # Get Markdown files
  files = GetObsidianNotes(folder,include_index = FALSE)
  
  for (file in files) {
    # If file name doesn't begin with prefix, then rename it to insert prefix
    if ( startsWith(basename(file), prefix) ) {
      message(file," - No rename needed")
    } else {
      new_file = file.path(dirname(file), paste0(prefix," ",basename(file)) )
      file.rename(file, new_file)
      message(file," - renamed to: ",new_file)
    }
    
  }
  
}
