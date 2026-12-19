## ----echo = FALSE, message = FALSE--------------------------------------------
library(knitr)
knitr::opts_chunk$set(
    error = FALSE,
    tidy  = FALSE,
    warning = FALSE,
    message = FALSE,
    comment = NA,
    fig.align = "center")

hook_output = knitr::knit_hooks$get("output")
knitr::knit_hooks$set(output = function(x, options) {
  x = gsub("foo.R", "main.R", x)
  hook_output(x, options)
})

library(argitect)

options(cli.num_colors = 1)

run_code = function(code_block, argv_str) {
    chunks = knitr:::knit_code$get()
    argitect_options("__argv_str__" = argv_str)
    local({ 
        for(cb in code_block)
            eval(parse(text = chunks[[cb]])) 
    })
    argitect_options(RESET = TRUE)
}

## ----main, eval = FALSE-------------------------------------------------------
# library(argitect)
# 
# sub_commands(
#     "sub1", "sub1.R", "Description of sub command 1.",
#     "sub2", "sub2.R", "Description of sub command 2."
# )

## ----sub1, eval = FALSE-------------------------------------------------------
# library(argitect)
# 
# argitect("foo=i", "Set value for foo.")
# 
# cat("foo is ", foo, "\n")

## ----sub2, eval = FALSE-------------------------------------------------------
# library(argitect)
# 
# argitect("bar=i", "Set value for bar")
# 
# cat("bar is ", bar, "\n")

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("main", "")

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("main", "sub1 --help")

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("main", "sub1 --foo 10")

## ----eval = FALSE-------------------------------------------------------------
# sub_commands(
#     "sub1.R", "This is sub-command 1.",
#     "sub2.R", "This is sub-command 2."
# )

## ----3-tuple, eval = FALSE----------------------------------------------------
# sub_commands(
#     "one", "sub1.R", "This is sub-command 1.",
#     "two", "sub2.R", "This is sub-command 2."
# )

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("3-tuple", "")

## ----section-3-tuple, eval = FALSE--------------------------------------------
# sub_commands(
#     "----", "----", "Section one",
#     "sub1", "sub1.R", "This is sub-command 1.",
# 
#     "----", "Section two", "----",
#     "sub2", "sub2.R", "This is sub-command 2."
# )

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("section-3-tuple", "")

## ----section-2-tuple, eval = FALSE--------------------------------------------
# sub_commands(
#     "----", "Section one",
#     "sub1.R", "This is sub-command 1.",
# 
#     "----", "Section two",
#     "sub2.R", "This is sub-command 2."
# )

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("section-2-tuple", "")

## ----head-foot, eval = FALSE--------------------------------------------------
# sub_commands(
#     help_head = "This is the head of the help message.",
# 
#     "sub1", "sub1.R", "This is sub-command 1.",
#     "sub2", "sub2.R", "This is sub-command 2.",
# 
#     help_foot = "This is the foot of the help message."
# )

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("head-foot", "")

## ----template1, eval = FALSE--------------------------------------------------
# sub_commands(
# "This is the head of the help message.
# 
# Usage: Rscript main.R [command] [options]
# 
# Commands:
#   <sub1.R> This is sub-command 1.
#   <two=sub2.R> This is sub-command 2.
# 
# This is the foot of the help message.
# ")

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("template1", "")

## ----template2, eval = FALSE--------------------------------------------------
# sub1_script = system.file("extdata", "sub1.R", package = "argitect")
# sub2_script = system.file("extdata", "sub2.R", package = "argitect")
# sub_commands(
# "This is the head of the help message.
# 
# Usage: Rscript main.R [command] [options]
# 
# {{ cli_h2('Section') }}
#   <sub1={{ sub1_script }}> This is sub-command 1.
#   <sub2={{ sub2_script }}> This is sub-command 2.
# 
# This is the foot of the help message.
# 
# Questions, please contact {{ col_magenta(style_underline(style_italic('your.name@email'))) }}
# ")

## ----echo = FALSE, eval = TRUE------------------------------------------------
run_code("template2", "")

## ----version, eval = FALSE----------------------------------------------------
# VERSION = "1.0.0"
# sub_commands(
#     "sub1.R", "This is sub command 1.",
#     "sub2.R", "This is sub command 2."
# )

## ----error = TRUE-------------------------------------------------------------
try({
sub_commands(
    "sub1", "non_existing_dir/sub1.R", "This is sub command 1."
)
})

## -----------------------------------------------------------------------------
sessionInfo()

