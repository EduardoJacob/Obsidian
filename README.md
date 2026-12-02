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

This R project is designed to automate the management and enhancement of
an **Obsidian vault** for knowledge management. It uses R scripts and
functions to systematically organize notes, generate AI-powered content,
create indexes, and produce PDF documents from markdown files.

The project leverages: - **RStudio** as the development environment -
**AI tools** (Gemini API and LM Studio) for content generation -
**Pandoc** for document conversion and PDF generation - **Obsidian’s**
file-based note-taking system with YAML frontmatter support

------------------------------------------------------------------------

## Project Structure

    Obsidian/
    ├── scripts/
    │   └── Obsidian.R          # Main orchestration script
    ├── functions/              # Reusable R functions
    ├── yaml/                   # YAML frontmatter templates
    ├── markdown/               # Generated markdown files
    ├── summarizations/         # AI-generated summaries
    ├── pdf/                    # Generated PDF documents
    └── html/                   # HTML files to convert

------------------------------------------------------------------------

## Main Script: `scripts/Obsidian.R`

The main script orchestrates all operations on Obsidian vault folders.
It:

1.  **Loads all functions** from the `functions/` folder using
    `minifunctions::sourcefolder()`
2.  **Identifies Obsidian vault folders** (excluding hidden folders
    starting with `.` or `_`)
3.  **Performs systematic operations** in the following order:
    - Generates YAML frontmatter templates for each folder
    - Generates AI summarizations for all notes (uses Gemini API)
    - Creates indexes for each folder (with optional summarization
      links)
    - Inserts YAML frontmatter into notes that don’t have it
    - Recommends new topics for study (5 topics per folder)
    - Optionally converts HTML to Markdown
    - Optionally inserts blank lines at end of files
    - Optionally generates PDFs from markdown

------------------------------------------------------------------------

## Functions Reference

### Core Utility Functions

#### `GetObsidianNotes(folder, include_index = FALSE)`

- **Purpose**: Retrieves all `.md` files in a folder (excluding the
  index file)
- **Returns**: Character vector of file paths
- **Note**: Excludes the index file itself from the results

#### `GetObsidianIndex(folder)`

- **Purpose**: Gets the path to the index file for a folder
- **Returns**: Full path to the index `.md` file
- **Pattern**: `{folder_name}.md`

------------------------------------------------------------------------

### YAML Frontmatter Functions

#### `GenerateYAMLfrontmatter(folder)`

- **Purpose**: Creates YAML frontmatter template files for each vault
  folder
- **Process**:
  - Reads from `yaml/template.yaml`
  - Replaces `$folder_name` placeholder with actual folder name
  - Saves to `yaml/{folder_name}.yaml`
- **Template includes**:
  - Tags with folder name
  - Cover image link (`![[{folder_name}.png]]`)
  - `<!-- END -->` marker

#### `InsertYAMLfrontmatter(folder)`

- **Purpose**: Adds YAML frontmatter to notes that lack it
- **Behavior**: Skips notes that already have frontmatter (starts with
  `---`)
- **Process**:
  - Reads folder-specific YAML template from `yaml/{folder_name}.yaml`
  - Prepends YAML content to each note file

#### `RemoveYAMLfrontmatter(folder)`

- **Purpose**: Removes existing YAML frontmatter from notes
- **Use case**: Optional cleanup operation before inserting new
  frontmatter
- **Process**: Finds `<!-- END -->` marker and removes everything up to
  it

------------------------------------------------------------------------

### AI Content Generation Functions

#### `GenerateSummarizations(folder, overwrite = FALSE, max_words = 40)`

- **Purpose**: Generates AI-powered one-paragraph summaries for all
  notes
- **Model**: Uses Gemini API (`gemini-3.5-flash-lite`)
- **Process**:
  - Reads each note’s content
  - Prompts AI to summarize in ≤`max_words` words
  - Saves to `summarizations/{folder}/{filename}.md`
- **Overwrite**: Only regenerates if file doesn’t exist or
  `overwrite=TRUE`

#### `GetSummarization(file)`

- **Purpose**: Gets the path to a note’s summarization file
- **Returns**: Path to `{dirname}/{basename}.md` in `summarizations/`
  folder

#### `GetSummarizationContent(file)`

- **Purpose**: Reads and returns the content of a summarization file
- **Returns**: Character string (empty if file doesn’t exist)

#### `RecommendNewTopics(folder, num_topics = 3)`

- **Purpose**: AI-powered topic recommendations for study progression
- **Process**:
  - Lists existing notes in the vault
  - Prompts Gemini to suggest `num_topics` related topics
  - Outputs recommendations to console

#### `ExplainAndSaveNewNoteToObsidian(prompt, new_note)`

- **Purpose**: Creates new knowledge notes from AI explanations
- **Use case**: Generate educational content on specific topics
- **Examples provided**:
  - Zettelkasten Method
  - Latent Space in AI
  - Vector Databases
  - Transformer Architecture
  - Few-shot Prompting

------------------------------------------------------------------------

### Index Generation Functions

#### `GenerateObsidianIndex(folder, include_summarizations = FALSE)`

- **Purpose**: Creates a navigable index file for each vault folder
- **Content includes**:
  - Timestamp label showing when index was created
  - Wikilinks to all notes in the folder
  - Optional: AI summaries appended to each link (when
    `include_summarizations=TRUE`)
- **Output**: `{folder_name}.md` file with wikilink navigation

------------------------------------------------------------------------

### PDF Generation Functions

#### `GeneratePDF(folder)`

- **Purpose**: Converts markdown notes to PDF documents
- **Requirements**:
  - Pandoc installed and available
  - TinyTeX installed for LaTeX rendering
- **Process**:
  - Reads all `.md` files in folder
  - Creates combined markdown with YAML header
  - Uses XeLaTeX engine
  - Includes custom graphics path for attachments
- **Output**: Individual PDF files in `pdf/` folder

------------------------------------------------------------------------

### Document Conversion Functions

#### `ConvertHTMLtoMarkdown()`

- **Purpose**: Batch converts HTML files to Markdown using Pandoc
- **Input**: All `.html` files in `./html/` folder
- **Output**: Corresponding `.md` files in `./markdown/` folder
- **Options**: Uses GitHub Flavored Markdown (GFM) with no wrapping

#### `InsertBlankLine(folder)`

- **Purpose**: Appends a blank line to end of each note file
- **Use case**: Forces refresh of notes in Obsidian UI

------------------------------------------------------------------------

## YAML Template Structure

All YAML templates follow this structure:

``` yaml
---
tags:
  - {folder_name}
---

![[{folder_name}.png]]

<!-- END -->
```

**Components**: - `---` markers define YAML frontmatter boundaries -
`tags:` contains folder-specific or custom tags - Cover image link using
Obsidian’s wikilink syntax - `<!-- END -->` marker for removal
operations

------------------------------------------------------------------------

## AI Model Integration

The project uses two AI models:

1.  **Gemini API** (`aitools::gemini()`)
    - Used for summarizations and topic recommendations
    - Model: `3.5-flash-lite`
    - Requires `GEMINI_API_KEY` environment variable
2.  **LM Studio** (`aitools::lmstudio()`)
    - Alternative model option (currently commented out)
    - Would use local LM Studio server

------------------------------------------------------------------------

## Workflow Example

A typical workflow using this project:

1.  **Setup**: Place Obsidian vault folders under `C:/MEGA/Obsidian/`
2.  **Run main script**: Execute `Obsidian.R` in RStudio
3.  **Result**: Each folder gets:
    - YAML frontmatter with tags and cover image
    - AI-generated summaries
    - Navigable index file
    - Topic recommendations

------------------------------------------------------------------------

## Dependencies

Required R packages: - `minifunctions` - For sourcing function folders -
`aitools` - For AI model integration (Gemini/LM Studio) - `tools` -
Built-in, for path manipulation - `rmarkdown` - For PDF generation -
`tinytex` - For LaTeX/Pandoc support

Required system tools: - **Pandoc** - For document conversion and PDF
rendering - **TinyTeX** - Lightweight LaTeX distribution

------------------------------------------------------------------------

## Best Practices & Notes

1.  **YAML templates**: Generate once per folder, or create manually in
    `yaml/` folder
2.  **Summarizations**: Avoid regenerating unless needed (uses
    `overwrite` flag)
3.  **HTML conversion**: Better to use Obsidian’s Importer Plugin for
    this task
4.  **PDF generation**: Use Obsidian’s built-in PDF export plugin when
    possible
5.  **Blank lines**: Optional operation, mainly for UI refresh in
    Obsidian

------------------------------------------------------------------------

## File Organization by Folder Type

The project supports multiple vault folders, each processed
independently:

- `ai/` - AI and machine learning notes
- `mathematics/` - Mathematical concepts and proofs
- `knowledge/` - General knowledge and concepts
- `python/` - Python programming notes
- `it/` - Information technology topics
- `GEB/` - Gödel, Escher, Bach book notes

Each folder maintains its own: - Index file - YAML template -
Summarizations - PDF outputs

------------------------------------------------------------------------

## Conclusion

This R-based Obsidian management project provides a powerful automation
pipeline for knowledge workers who want to: - **Organize** their notes
with consistent YAML frontmatter - **Enhance** content with AI-generated
summaries and recommendations - **Navigate** large note collections via
generated indexes - **Export** notes as PDF documents for sharing or
archiving

The modular function design allows easy customization and extension of
the automation workflow.
