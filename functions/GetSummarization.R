
GetSummarization = function(file) {
  output_folder = paste0(basename(dirname(file)), "/", basename(file))
  summarization = file.path("summarizations",output_folder)
  return(summarization)
}
