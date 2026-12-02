
GenerateObsidianIndex = function(folder,include_summarizations=FALSE) { 
  # folder = "C:/MEGA/Obsidian/python"
  files = GetObsidianNotes(folder)
  N = length(files)
  
  index_full_folder = GetObsidianIndex(folder)
  
  wikilinks = paste0("[[",tools::file_path_sans_ext(basename(files)),"]]")
 
  if (include_summarizations) {
    aux_wikilinks = vector()
    for ( i in 1:length(files) ) {
      summarization = GetSummarizationContent(files[i])
      aux_wikilinks = c(aux_wikilinks,wikilinks[i],summarization," ")
    }
    wikilinks = aux_wikilinks
  } 
  
  label = paste0("Index created by obsidian.R at ", Sys.time())
  wikilinks = c(label,wikilinks)  
  
  writeLines(wikilinks,index_full_folder)
  
  # cat(readLines(index_full_folder), sep = "\n")
  message("Obsidian index ",index_full_folder," created with ",N," entries")
}
