
ExplainAndSaveNewNoteToObsidian = function(prompt,new_note) {
  # prompt = "Explain Zettelkasten Method"
  # new_note = "knowledge/zettelkasten.md"
  
  answer = aitools::gemini(prompt,model="3.5-flash-lite")
  answer = answer[1]
  
  # Create the folder if it doesn't exist
  # note_folder = dirname(new_note)
  # if (!dir.exists(note_folder)) dir.create(note_folder, recursive = TRUE)
  
  # Save the answer to the new note
  new_note = file.path(obsidian_folder,new_note)
  writeLines(answer,new_note,useBytes = TRUE)
  
  message("New note created: ", new_note)
}
