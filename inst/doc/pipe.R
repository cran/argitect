## ----echo = FALSE, message = FALSE--------------------------------------------
library(knitr)
knitr::opts_chunk$set(
    error = FALSE,
    tidy  = FALSE,
    message = FALSE,
    warning = FALSE,
    comment = NA,
    fig.align = "center")
library(argitect)

options(cli.num_colors = 1)


## ----echo = FALSE-------------------------------------------------------------
f = system.file("extdata", "pipe.R", package = "argitect")
cat(system(paste0("echo hello | Rscript '", f, "' --input -"), intern = TRUE), sep = "\n")

## ----echo = FALSE-------------------------------------------------------------
f = system.file("extdata", "pipe2.R", package = "argitect")
cat(system(paste0("cat main.R | Rscript '", f, "' stdin"), intern = TRUE), sep = "\n")

