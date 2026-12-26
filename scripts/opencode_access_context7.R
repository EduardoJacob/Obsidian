
# Test MCP context7 ----
prompt = readLines(file.path("prompts","opencode_test_context7.txt"))
prompt = paste(prompt,collapse="\n")
cat(prompt)
rstudiotools::terminal(command=prompt,caption="opencode")











