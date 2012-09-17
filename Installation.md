## Installing R

## Installing the cda package and its dependencies

## Required dependencies
```
dependencies <- c("ggplot2", # plotting and data reshaping
                  "Rcpp", # R/C++ interface
                  "RcppArmadillo", # Rcpp interface with the Armadillo <1> linear algebra  C++ library
                  "statmod", # provides Gauss-Legendre quadrature points for orientation-averaging
                  "rgl" # R interface to OpenGL for 3D visualisation
                  )
install.packages(dependencies)
install.packages("cda")

## load the package
library(cda)

## Two introductory documents
vignette(package = "cda")

## A few examples
demo(package = "cda")

## A number of figures reproduced from recent works in the literature
system(paste("open", system.file("publis","circular_dichroism.pdf",package="cda")))
## which can be copied from the publis/ directory
list.files(system.file("publis", package="cda"), recursive=TRUE)
```

## Loading the package

## First steps