
GenerateSummarizations = function(folder,overwrite=FALSE,max_words=40,provider="gemini") {
  # folder = "C:/MEGA/Obsidian/python"
  files = GetObsidianNotes(folder)
  
  output_folder = file.path("summarizations",basename(folder))
  
  # Create the folder if it doesn't exist
  if (!dir.exists(output_folder)) dir.create(output_folder, recursive = F)
  
  for ( file in files) {
    markdown = readLines(file,warn = FALSE,encoding = "UTF-8")
    prompt_header = paste0("Summarize the following obsidian note. Return only one paragraph, no more then ",max_words," words:")
    prompt = c(prompt_header,markdown)
    
    prompt = paste(prompt, collapse = "\n")
    # cat(prompt)
    output_summarization = GetSummarization(file)
    
    if (!file.exists(output_summarization) || overwrite) {
       
      if (provider == "gemini") {
        answer = aitools::gemini(prompt,model="3.5-flash-lite")
        answer = answer[1]
      } else {
        answer = aitools::lmstudio(prompt)
      }
      
      message("Summarization for ",output_summarization," created.")
      message(answer)
      writeLines(answer,output_summarization,useBytes = TRUE)
    } else {
      message("Summarization for ",output_summarization," already exists. Skipping.")
    }
    
  }
}
