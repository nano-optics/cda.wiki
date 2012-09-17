## Installing R

## Installing the cda package and its dependencies

### Quick way

```
install.packages("cda", dependencies = TRUE)
```

### Pre-installing required and suggested dependencies manually
```
required <- c("Rcpp", # R/C++ interface
              "RcppArmadillo", # Rcpp interface with the Armadillo linear algebra C++ library
              "statmod", # provides Gauss-Legendre quadrature points for orientation-averaging
              "randtoolbox", # helping functions for Quasi-Monte Carlo integration
              "reshape2", # data reshaping
              "plyr" # convenience split-and-apply functions
              )
suggested <- c("dielectric", # permittivity of common materials
               "rgl", # R interface to OpenGL for 3D visualisation
               "ggplot2", # plotting and data reshaping
               "gridExtra" # misc. plotting facilities
               )
dependencies <- c(required, suggested)
install.packages(dependencies)
install.packages("cda")
```

## Loading the package

```
## load the package
library(cda)
?"cda-package"
```

## First steps


```
## Two introductory documents
vignette(package = "cda")

## A few examples
demo(package = "cda")

## A number of figures reproduced from recent works in the literature
system(paste("open", system.file("publis","circular_dichroism.pdf",package="cda")))
## which can be copied from the publis/ directory
list.files(system.file("publis", package="cda"), recursive=TRUE)
```
