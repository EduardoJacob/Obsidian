

# Load Functions ----
minifunctions::sourcefolder("functions")

# Select Obsidian Path and Folders ----
obsidian_path = "C:/MEGA/Obsidian"
obsidian_folders = list.dirs(obsidian_path, recursive = FALSE, full.names = TRUE)
obsidian_folders = obsidian_folders[!grepl("^\\.", basename(obsidian_folders))]
obsidian_folders = obsidian_folders[!grepl("^\\_", basename(obsidian_folders))]
#obsidian_folders = obsidian_folders[!basename(obsidian_folders) %in% c("Attachments")]

# Rare operations ----
# Remove YAML Frontmatter ----
# ( Optional: Only use if you want to remove existing YAML frontmatter from notes before inserting new frontmatter )
# for (folder in obsidian_folders) RemoveYAMLfrontmatter(folder)





# Systematic Operations

# Generate default YAML Frontmatter templates ----
# ( or generate them manually in the yaml folder)
for (folder in obsidian_folders) GenerateYAMLfrontmatter(folder)

# Start LM Studio if needed (if terminal already in use, close terminal panel and run again)
# rstudiotools::terminal("./powershell/LMstudioStart.ps1",caption="LM Studio")

# Generate AI summarizations for all notes in Obsidian folder ----
# Uses free Gemini model, but needs API key set in environment variable "GEMINI_API_KEY"
for (folder in obsidian_folders) GenerateSummarizations(folder)

# Generate Indexes for Each Folder ----
for (folder in obsidian_folders) GenerateObsidianIndex(folder,include_summarizations = T)

# Insert YAML Frontmatter ---- 
# Only inserts frontmatter if it doesn't already exist in the note
for (folder in obsidian_folders) InsertYAMLfrontmatter(folder)

# Converts all HTML files in html folder to markdown files
# Needs PANDOC installed in your system
# Better use Importer Plugin in Obsidian instead
# ConvertHTMLtoMarkdown() 

# Append a blank line to the end of each note in Obsidian folder in order to force refresh of the note in Obsidian
# for (folder in obsidian_folders) InsertBlankLine(folder)

for (folder in obsidian_folders) RecommendNewTopics(folder,num_topics = 5)

# ExplainAndSaveNewNoteToObsidian("Explain Zettelkasten Method","knowledge/zettelkasten.md")
# ExplainAndSaveNewNoteToObsidian("Explain Latent Space in the context of Ai","ai/latent_space.md")
# ExplainAndSaveNewNoteToObsidian("Explain Vector Databases in the context of Ai","ai/vector_databases.md")
# ExplainAndSaveNewNoteToObsidian("Explain transformer architecture in the context of Ai","ai/transformers.md")
# ExplainAndSaveNewNoteToObsidian("Explain few-shot prompting in the context of Ai","ai/few-shot prompting.md")

# Generating PDF files for all notes in Obsidian folder
# It's better to use Obsidian plugin
# for (folder in obsidian_folders) GeneratePDF(folder)




