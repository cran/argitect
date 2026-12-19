## ----echo = FALSE, message = FALSE--------------------------------------------
library(knitr)
knitr::opts_chunk$set(
    error = FALSE,
    tidy  = FALSE,
    warning = FALSE,
    message = FALSE,
    comment = NA,
    fig.align = "center")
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

## ----simple, eval = FALSE-----------------------------------------------------
# library(argitect)
# 
# cutoff = 0.05
# argitect(
#     "number=i", "Number of items.",
#     "cutoff=f", "Cutoff for filtering results.",
#     "verbose!", "Print messages."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("simple", "--help")

## ----where, eval = FALSE------------------------------------------------------
# cutoff = 0.05
# argitect(
#     "number=i", "Number of items.",
#     "cutoff=f", "Cutoff for filtering results.",
#     "verbose!", "Print message."
# )
# 
# print(number)
# print(cutoff)
# print(verbose)

## ----echo = FALSE-------------------------------------------------------------
run_code("where", "--number 2 --verbose")

## ----logical, eval = FALSE----------------------------------------------------
# argitect(
#     "verbose!", "Print message."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("logical", "--help")

## ----logical2, eval = FALSE---------------------------------------------------
# verbose = TRUE
# argitect(
#     "verbose!", "Print message."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("logical2", "--help")

## ----bundling, eval = FALSE---------------------------------------------------
# argitect(
#     "close!",  "Close the connection.",
#     "delete!", "Delete the file.",
#     "exit!",   "Exit the script."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("bundling", "--help")

## ----bundling2, eval = FALSE--------------------------------------------------
# argitect(
#     "close |a!",  "Close the connection.",
#     "delete|b!",  "Delete the file.",
#     "exit  |c!",  "Exit the script."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("bundling2", "--help")

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i@", "Size of a cubic."
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "rgb=i#{}", "RGB channels."
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i%", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i@{2,4}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i@{,3}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i@{3,}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i@{foo,bar}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i@{foo,bar,}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i%{foo,bar}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i%{foo,bar,}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i%{foo=f,bar}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=f,bar=i}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=i@,bar=f}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=i@{2,3},bar=s@{1,2}}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i%{foo|bar|xyz", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i#{3}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "rgb=i#{red, green, blue}", "RGB channels."
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=i#, bar=s}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=i#{2}, bar=s@}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=i#{2}, bar=s#{}}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=%{foo=i#{2}, bar=i#{3}}", "size"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "size=i", "Size.",
#     "cutoff=f", "Cutoff.",
#     "file=s#", "File"
# )

## ----eval = FALSE-------------------------------------------------------------
# argitect(
#     "file=s#", "File"，
#     "size=i", "Size.",
#     "cutoff=f", "Cutoff."
# )

## ----json, eval = FALSE-------------------------------------------------------
# argitect(
#     "number=i", "Number.",
#     "cutoff=f", "Cutoff.",
#     "verbose!", "Verbose.",
#     "tag=@s",   "Tags"
# )

## -----------------------------------------------------------------------------
sessionInfo()

