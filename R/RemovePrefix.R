
RemovePrefix = function(folder) {
  prefix = basename(folder)
  
  # Get Markdown files
  files = GetObsidianNotes(folder,include_index = FALSE)
  
  for (file in files) {
    
    # If file name begins with prefix, then rename it to remove prefix
    if ( startsWith(basename(file), prefix) ) {
      new_file = file.path(dirname(file), substring(basename(file), nchar(prefix) + 2) )
      file.rename(file, new_file)
      message(file," - renamed to: ",new_file)
      
    } else {
      message(file," - No rename needed")
    }
    
  }
  
}
