
RecommendNewTopics = function(folder,num_topics=3) {
  # folder = "C:/MEGA/Obsidian/python"
  files = GetObsidianNotes(folder)
  # N = length(files)
  # if ( N == 0 ) {
  #   message(folder," does not contain markdown notes. Skipped")
  #   return()
  # }
  
  topic = basename(folder)
  wikilinks = paste0("[[",tools::file_path_sans_ext(basename(files)),"]]")
  
  prompt = c(
    "I have an Obsidian vault where i am studying",topic,
    ". my vault already contains the following notes:",wikilinks,
    ", please recommend",num_topics,"other topics related with",topic,"so I can progress in my study. Give me only the names of the topics")
  prompt = paste(prompt, collapse = " ")
  answer = aitools::gemini(prompt,model="3.5-flash-lite")
  answer = answer[1]
  cat("Recomendations about",topic,":\n",answer)
}
