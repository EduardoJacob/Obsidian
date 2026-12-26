Customize Obsidian from R
================

<!-- README.md is generated from README.Rmd. Please edit that file  -->

<p align="center">

<img src="images/R Programming.png" alt="R Programming" width="600">
</p>

take a look at my youtube playlist with R Tutorials:

------------------------------------------------------------------------

<https://www.youtube.com/playlist?list=PLRbCt61PaxX2d0_QXh6Qi6_jAQd66fmcI>

------------------------------------------------------------------------

# Obsidian Project Summary

## Overview

This is an **R-based automation system** designed to manage and enhance
Obsidian note vaults. The project provides tools for organizing markdown
notes, generating AI-powered summarizations, creating indexes, managing
YAML frontmatter, and more. It integrates with various AI models
(Gemini, LM Studio) and external tools (Pandoc, TinyTeX).

------------------------------------------------------------------------

## Project Structure

    Obsidian/
    ├── R/                          # Main scripts
    │   ├── Obsidian.R              # Main automation script
    │   ├── SETUP.R                 # Setup and installation script
    │   ├── opencode_access_context7.R  # MCP Context7 access
    │   ├── opencode_describe_image.R    # Image description utility
    │   └── opencode_project_summary.R   # Project summarization script
    │
    ├── functions/                  # Reusable R functions
    │   ├── ExplainAndSaveNewNoteToObsidian.R
    │   ├── ConvertHTMLtoMarkdown.R
    │   ├── GenerateObsidianIndex.R
    │   ├── GeneratePDF.R
    │   ├── GetSummarizationContent.R
    │   ├── GetSummarization.R
    │   ├── InsertYAMLfrontmatter.R
    │   ├── GetObsidianNotes.R
    │   ├── InsertPrefix.R
    │   ├── GetObsidianIndex.R
    │   ├── InsertBlankLine.R
    │   ├── GenerateYAMLfrontmatter.R
    │   ├── RemovePrefix.R
    │   ├── GenerateSummarizations.R
    │   ├── RecommendNewTopics.R
    │   └── RemoveYAMLfrontmatter.R
    │
    └── [Obsidian vault folders]    # Note folders (e.g., C:/MEGA/Obsidian/*)

------------------------------------------------------------------------

## Main Scripts

### 1. `Obsidian.R` - Main Automation Script

The primary script that performs systematic operations on Obsidian
vaults:

**Systematic Operations:** - **GenerateYAMLfrontmatter()** - Creates
YAML frontmatter templates for each folder -
**GenerateSummarizations()** - Generates AI-powered summaries for all
notes (uses Gemini or LM Studio) - **GenerateObsidianIndex()** - Creates
wikilink indexes for each vault folder - **InsertYAMLfrontmatter()** -
Adds YAML frontmatter to notes that don’t have it -
**ConvertHTMLtoMarkdown()** - Converts HTML files to Markdown using
Pandoc - **InsertBlankLine()** - Appends blank lines to force Obsidian
refresh

**Optional Operations:** - **InsertPrefix()/RemovePrefix()** - Rename
notes with/without folder prefixes - **RecommendNewTopics()** - Suggest
new topics for study progression -
**ExplainAndSaveNewNoteToObsidian()** - Create new notes from AI
explanations - **GeneratePDF()** - Generate PDF versions of markdown
notes

### 2. `SETUP.R` - Setup Script

Handles project initialization: - Displays system information
(`rstudiotools::showinfo()`) - Installs required packages via GitHub -
Sets up Git repository - Creates README file - Opens LM Studio and
opencode terminals

### 3. `opencode_access_context7.R` - MCP Context7 Access

Tests and accesses the Context7 MCP server for AI interactions.

### 4. `opencode_describe_image.R` - Image Description Utility

Uses AI to describe images in the project’s images folder.

### 5. `opencode_project_summary.R` - Project Summarization

Automated script to generate project summaries using opencode AI
assistant.

------------------------------------------------------------------------

## Functions Reference

### Note Management

| Function | Description |
|----|----|
| `GetObsidianNotes(folder, include_index=FALSE)` | Get list of markdown files in a vault folder (excludes index file) |
| `GetObsidianIndex(folder)` | Returns the path to the index file for a folder |

### YAML Frontmatter Management

| Function | Description |
|----|----|
| `GenerateYAMLfrontmatter(folder)` | Creates YAML frontmatter template files for each vault folder |
| `InsertYAMLfrontmatter(folder)` | Inserts YAML frontmatter into notes that lack it |
| `RemoveYAMLfrontmatter(folder)` | Removes existing YAML frontmatter (up to <!-- END --> marker) |

### Summarization & AI Content

| Function | Description |
|----|----|
| `GenerateSummarizations(folder, overwrite=FALSE, max_words=40, provider="gemini")` | Generate AI summaries for all notes in a folder |
| `GetSummarization(file)` | Returns the path where summarization should be saved |
| `GetSummarizationContent(file)` | Gets the content of a summarization file (empty if not exists) |
| `ExplainAndSaveNewNoteToObsidian(prompt, new_note)` | Creates new notes from AI explanations |

### Index Generation

| Function | Description |
|----|----|
| `GenerateObsidianIndex(folder, include_summarizations=TRUE)` | Creates wikilink index for a vault folder |

### PDF Generation

| Function | Description |
|----|----|
| `GeneratePDF(folder)` | Generates PDF versions of markdown notes using Pandoc/TinyTeX |

### Text Conversion

| Function                  | Description                                  |
|---------------------------|----------------------------------------------|
| `ConvertHTMLtoMarkdown()` | Converts HTML files to Markdown using Pandoc |

### Topic Recommendations

| Function | Description |
|----|----|
| `RecommendNewTopics(folder, num_topics=3)` | AI-powered topic recommendations for study progression |

### File Renaming Utilities

| Function               | Description                                    |
|------------------------|------------------------------------------------|
| `InsertPrefix(folder)` | Adds folder name prefix to note filenames      |
| `RemovePrefix(folder)` | Removes folder name prefix from note filenames |

### Utility Functions

| Function | Description |
|----|----|
| `InsertBlankLine(folder)` | Appends blank line to end of each note (forces Obsidian refresh) |

------------------------------------------------------------------------

## Dependencies & Packages

### Required R Packages:

- **minifunctions** - Core function library for file operations
- **rstudiotools** - RStudio tools for terminal management and display
- **aitools** - AI model integration (Gemini, LM Studio)
- **xfunctions** - Additional utility functions
- **pak** - Package installer
- **devtools** - Package installation from GitHub
- **usethis** - Project setup utilities
- **diffviewer** - Visual diff comparison
- **tinytex** - PDF generation (TinyTeX)
- **rmarkdown** - Pandoc integration for PDF generation

### External Tools:

- **Pandoc** - Markdown/HTML conversion
- **LM Studio** - Local LLM server
- **Gemini API** - Google’s AI model (via API key)

------------------------------------------------------------------------

## Usage Examples

### Basic Workflow

``` r
# Load all functions
minifunctions::sourcefolder("functions")

# Set Obsidian path
obsidian_path = "C:/MEGA/Obsidian"

# Generate YAML frontmatter templates for all vaults
for (folder in list.dirs(obsidian_path, recursive = FALSE)) {
  GenerateYAMLfrontmatter(folder)
}

# Generate AI summarizations
for (folder in list.dirs(obsidian_path, recursive = FALSE)) {
  GenerateSummarizations(folder, provider = "gemini")
}

# Create indexes
for (folder in list.dirs(obsidian_path, recursive = FALSE)) {
  GenerateObsidianIndex(folder)
}
```

### Creating New Notes

``` r
# Create a new note from AI explanation
ExplainAndSaveNewNoteToObsidian(
  prompt = "Explain Zettelkasten Method",
  new_note = "knowledge/zettelkasten.md"
)
```

### Generating PDFs

``` r
# Generate PDF for specific folder
GeneratePDF("C:/MEGA/Obsidian/python")
```

------------------------------------------------------------------------

## Key Features

1.  **AI-Powered Summarization** - Automatically generates concise
    summaries of notes
2.  **Topic Recommendations** - Suggests new topics to study based on
    existing notes
3.  **Automated Indexing** - Creates wikilink indexes for easy
    navigation
4.  **YAML Frontmatter Management** - Adds/removes/updates YAML metadata
5.  **PDF Generation** - Converts markdown notes to PDF format
6.  **HTML to Markdown Conversion** - Imports HTML content as markdown
7.  **Note Organization** - Prefix management for folder-based
    organization

------------------------------------------------------------------------

## Configuration

### Environment Variables Required:

- **GEMINI_API_KEY** - For using Google Gemini model (optional, can use
  LM Studio instead)

### YAML Template Location:

    yaml/template.yaml

Contains placeholders like `$folder_name` that get replaced for each
vault.

------------------------------------------------------------------------

## Notes & Best Practices

1.  **Always backup** before running bulk operations on Obsidian vaults
2.  **Use `overwrite=FALSE`** in `GenerateSummarizations()` to avoid
    regenerating existing summaries
3.  **Pandoc must be installed** for HTML conversion and PDF generation
4.  **TinyTeX must be installed** for PDF generation
5.  **LM Studio should be running** when using local AI models
6.  **Check YAML template** before generating frontmatter for new
    folders

------------------------------------------------------------------------

## License

This project is part of the Obsidian automation toolkit by Eduardo
Jacob.
