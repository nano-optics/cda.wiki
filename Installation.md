## Installing R

R is open-source, and available for all major platforms. See this [documentation for detailed instructions](http://cran.r-project.org/doc/manuals/R-admin.html), or simply [download and install it](http://www.r-project.org/index.html).

_Optionally_, I would suggest you install a good script editor, such as [Rstudio](http://rstudio.org/), or emacs (with ESS mode).

## Installing the cda package and its dependencies

The easiest way to install packages is from within R itself; it will download the files from the [central repository](http://cran.r-project.org/index.html) and install the packages in a local library.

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
library(cda)
?"cda-package" # access to help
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

## Basic example

[Simulating extinction and optical activity from a dimer of gold nanorods](basic)

## Demos included in the package

### Optical activity
[dimer of nanorods](dimer_cd)
[helix of nanorods](helix_cd)

### Extinction spectra
[dimer of nanorods](dimer_linear)

### Diffractive coupling