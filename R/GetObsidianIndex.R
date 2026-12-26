
GetObsidianIndex = function(folder) {
  # index = paste0("_",basename(folder),".md")
  index = paste0(basename(folder),".md")
  index = file.path(folder,index)
  return( index )
}
