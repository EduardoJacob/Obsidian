

# Split functions into separate files
# fn_names <- Filter(function(x) is.function(get(x, envir = .GlobalEnv)), ls(envir = .GlobalEnv))
# 
# for (fn in fn_names) {
#   dump(fn, file = file.path("functions", paste0(fn, ".R")), envir = .GlobalEnv)
# }


# Install packages
# pak::pak("eduardojacob/rstudiotools")
# pak::pak("eduardojacob/aitools")
# pak::pak("eduardojacob/xfunctions")
# pak::pak("eduardojacob/minifunctions")

# devtools::install_github("eduardojacob/rstudiotools", build_vignettes = TRUE, dependencies = TRUE)
# devtools::install_github("eduardojacob/aitools", build_vignettes = TRUE, dependencies = TRUE)
# devtools::install_github("eduardojacob/xfunctions", build_vignettes = TRUE, dependencies = TRUE)
# devtools::install_github("eduardojacob/minifunctions", build_vignettes = TRUE, dependencies = TRUE)

usethis::use_git()
#usethis::use_git_remote("origin", url = NULL, overwrite = TRUE)

usethis::use_github()

usethis::use_readme_rmd()

usethis::browse_github()

# usethis::use_git_ignore("voices")
# usethis::use_git_ignore("transcriptions")

minifunctions::imagegrid("P:/DISKD/Youtube R Programming/AppLogos")
 
rstudiotools::displaymedia("./screenshots")
 

# Start LM Studio ----
rstudiotools::terminal(command="./powershell/LMstudioStart.ps1",caption="LMstudio")

# Start opencode which runs on LM Studio ----
# https://opencode.ai/docs
rstudiotools::terminal(command="opencode",caption="opencode")

# Request Project Summarization 
prompt = readLines(file.path("prompts","AnalyzeProject.txt"))
prompt = paste(prompt,collapse="\n")
cat(prompt)
rstudiotools::terminal(command=prompt,caption="opencode")















