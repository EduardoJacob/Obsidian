
GenerateYAMLfrontmatter = function(folder) {
  # folder = "C:/MEGA/Obsidian/python"
  tagname = basename(folder)
  yaml_template = file.path("yaml","template.yaml")
  yaml_file = paste0(tagname,".yaml")
  yaml_file = file.path("yaml",yaml_file)
  
  # Read template
  yaml = readLines(yaml_template, warn = FALSE)
  
  # Replace placeholder
  yaml = gsub("\\$folder_name",tagname, yaml, fixed = FALSE)
  
  # Save YAML file
  output_file = file.path("yaml",paste0(tagname,".yaml"))
  writeLines(yaml, output_file)
  message("YAML frontmatter template created: ", output_file) 
}
