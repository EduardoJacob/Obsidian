
# C:\MEGA\R\PROJECTS\Obsidian\images\R Programming.png
# rstudiotools::terminal(command="Describe this image: 'C:/MEGA/R/PROJECTS/Obsidian/images/R Programming.png'",caption="opencode")

rstudiotools::terminal(command="Describe the image inside 'images' folder and write your answer to 'opencode_answer.md'",caption="opencode")

answer = aitools::lmstudio(
  prompt = "Describe the image",
  image = "images/R Programming.png"
)

cat(answer)







