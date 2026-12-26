
GetSummarizationContent = function(file) {
  summarization = GetSummarization(file)
  
  content = if (file.exists(summarization)) {
    paste(readLines(summarization, warn = FALSE), collapse = "\n")
  } else {
    ""
  }
  
  return(content)
}
