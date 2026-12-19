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

## ----default, eval = FALSE----------------------------------------------------
# argitect(
#     "number=i", "Number of items.",
#     "cutoff=f", "Cutoff for filtering results.",
#     "verbose!", "Print messages.",
#     "file=s#",  "Input file."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("default", "--help")

## ----default_array1, eval = FALSE---------------------------------------------
# argitect(
#     "number=i@", "Number of items.",
#     "cutoff=f%", "Cutoff for filtering results.",
#     "file=s#{}", "Input files."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("default_array1", "--help")

## ----default_array2, eval = FALSE---------------------------------------------
# argitect(
#     "number1=i@{2,3}", "Number of items.",
#     "number2=i@{,3}",  "Number of items.",
#     "number3=i@{2,}",  "Number of items.",
#     "file=s#{3}",      "Input files."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("default_array2", "--help")

## ----default_array3, eval = FALSE---------------------------------------------
# argitect(
#     "number1=i@{foo,bar}",  "Number of items.",
#     "number2=i@{foo,bar,}", "Number of items.",
#     "file=s#{foo,bar}",     "Input files."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("default_array3", "--help")

## ----default2, eval = FALSE---------------------------------------------------
# number = 2L
# cutoff = 0.05
# file = "foo.txt"
# argitect(
#     "number=i", "Number of items.",
#     "cutoff=f", "Cutoff for filtering results.",
#     "verbose!", "Print messages.",
#     "file=s#",  "Input file."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("default2", "--help")

## ----two-column, eval = FALSE-------------------------------------------------
# argitect(
#     "number=i@", "Number of items.",
#     "cutoff=f@", "Cutoff for filtering results.",
#     "verbose!", "Print messages.",
#     help_style = "two-column"
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("two-column", "--help")

## ----eval = FALSE-------------------------------------------------------------
# argitect_options("help_style" = "two-column")

## ----two-column2, eval = FALSE------------------------------------------------
# argitect(
#     "number|a|b|c|d|e|f|g|h|i|j|k|l|m|n=i", "Number of items.",
#     "cutoff=f", "Cutoff for filtering results.",
#     "verbose!", "Print messages.",
#     help_style = "two-column",
#     help_width = c(90, 50)
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("two-column2", "--help")

## ----grouping, eval = FALSE---------------------------------------------------
# argitect(
#     "number=i", "Number of items.",
# 
#     "-------", "Binary options:",
#     "verbose!", "Print messages.",
#     "quiet!", "Print nothing.",
# 
#     "-------", "Other options:",
#     "cutoff=f", "Cutoff for filtering results."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("grouping", "--help")

## ----sub-argument, eval = FALSE-----------------------------------------------
# argitect(
#     "arg=i%{foo, bar}", "This is a hash option.",
#     "arg$foo", "The foo part.",  # only for documenting
#     "arg$bar", "The bar part."   # only for documenting
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("sub-argument", "--help")

## ----sub-argument2, eval = FALSE----------------------------------------------
# argitect(
#     "arg=%{foo=i@{2,3}, bar=f@{,2}}", "This is a hash option.",
#     "arg$foo", "The foo part.",
#     "arg$bar", "The bar part."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("sub-argument2", "--help")

## ----template1, eval = FALSE--------------------------------------------------
# argitect("
# This is a demonstration of using a template as the option specification.
# 
# Usage: Rscript foo.R [options]
# 
# Binary options
#   <verbose!> Whether to show messages
#   <quiet!> A non-sense option
# 
# Single-value options:
#   <count=i> This is a count. This is a count.
#   <number=f> This is a number. This is a number.
# 
# Questions, please contact your.name@email
# ")

## ----echo = FALSE-------------------------------------------------------------
run_code("template1", "--help")

## ----template2, eval = FALSE--------------------------------------------------
# argitect("
# This is a demonstration of using a template as the option specification.
# 
# Usage: Rscript foo.R [options]
# 
# {{ cli_h2('Binary options') }}
#   <verbose!> Whether to show messages
#   <quiet!> A non-sense option
# 
# Single-value options:
#   <count=i> This is a count. This is a count.
#   <number=f> This is a number. This is a number.
# 
# Questions, please contact {{ col_magenta(style_underline(style_italic('your.name@email'))) }}
# ")

## ----echo = FALSE, out.width = "70%"------------------------------------------
knitr::include_graphics("output.png")

## ----placeholder2, eval = FALSE-----------------------------------------------
# argitect("
# Usage: Rscript foo.R [options]
# 
#   <count=i@{2,}> This is a count. This is a count. This is a count.
#          This is a count. This is a count.
# ")

## ----echo = FALSE-------------------------------------------------------------
run_code("placeholder2", "--help")

## ----head-foot, eval = FALSE--------------------------------------------------
# argitect(
#     help_head = "This is the head of the help message.",
#     "number=i", "Number of items.",
#     help_foot = "This is the foot of the help message."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("head-foot", "--help")

## ----version1, eval = FALSE---------------------------------------------------
# VERSION = "0.0.1"
# argitect(
#     "size=i", "Size."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("version1", "--version")

## ----version2, eval = FALSE---------------------------------------------------
# argitect(
#     "size=i", "Size.",
#     "help!", "Help!",
#     "version!", "Print version number."
# )

## ----echo = FALSE-------------------------------------------------------------
run_code("version2", "--help")

## -----------------------------------------------------------------------------
sessionInfo()

