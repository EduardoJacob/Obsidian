
GetObsidianNotes = function(folder,include_index=FALSE) {
  # folder = "C:/MEGA/Obsidian/python"
  files = list.files(folder, pattern = "\\.md$", recursive = FALSE, full.names = T,ignore.case=T)
  if (include_index) return(files)
  
  # Remove the index file itself from the list of files
  index = GetObsidianIndex(folder)
  files = files[!grepl(index,files,fixed = TRUE)]
  
  return(files)
}
