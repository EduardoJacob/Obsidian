
ConvertHTMLtoMarkdown = function() {
 
  # Find HTML files
  html_files = list.files(
    "./html",
    pattern = "\\.html?$",
    full.names = TRUE,
    recursive = FALSE,
    ignore.case = TRUE
  )
  
  # Convert HTML files to Markdown
  for (html_file in html_files) {
    
    md_file = file.path(
      "./markdown",
      paste0(
        tools::file_path_sans_ext(basename(html_file)),
        ".md"
      )
    )
    
    system2(
      "pandoc",
      args = c(
        "-f", "html",
        "-t", "gfm",
        "--wrap=none",
        "-o", shQuote(md_file),
        shQuote(html_file)
      )
    )
    
    cat("Converted:", basename(html_file), "\n")
  }
  
  cat("\nConversion completed!\n")
}
