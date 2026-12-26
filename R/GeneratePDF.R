
GeneratePDF = function(folder) {
  # folder = "C:/MEGA/Obsidian/python"
  markdown = file.path("markdown",paste0(basename(folder),".md"))
  pdf = file.path("pdf",paste0(basename(folder),".pdf"))
  
  pandoc_available = rmarkdown::pandoc_available()
  if (!pandoc_available) {
    message("Pandoc is not available. Please install Pandoc to generate PDF.")
    return()
  }
  tinytext_available = tinytex::is_tinytex()
  if (!tinytext_available) {
    # install.packages("tinytex")
    # tinytex::install_tinytex()
    message("TinyTeX is not available. Please install TinyTeX to generate PDF.")
    return()
  }
  # xelatex_available = tinytex::tlmgr_search("xelatex")
  
  message("Generating PDF: ", pdf) 
  
  files = list.files(folder,pattern = "\\.md$",full.names = TRUE)
  
  content = unlist(lapply(files, function(f) {
    c(
      "\\newpage",
      readLines(f, warn = FALSE)
    )
  }))
  
  writeLines(content,markdown)
  
  # Inject YAML Header for PDF output
  yaml = c(
    "---",
    "title: Generated from RStudio",
    "output:",
    "  pdf_document:",
    "    latex_engine: xelatex",
    "header-includes:",
    "  - \\usepackage{graphicx}",
    "  - \\graphicspath{{C:/MEGA/Obsidian/_attachments/}}",
    "---",
    ""
  )
  
  markdown_content = readLines(markdown, warn = FALSE)
  
  writeLines(c(yaml, markdown_content),markdown)
  
  rmarkdown::render(
    markdown,
    output_format = rmarkdown::pdf_document(
      latex_engine = "xelatex",
      extra_dependencies = NULL
    ),
    output_dir = "pdf",
    quiet = TRUE,
    envir = new.env()
  )
  
  
}
