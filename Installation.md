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

```
library(cda)

# dielectric function
wvl <- seq(400,900)
gold <- epsAu(wvl)

# define a cluster of particles by hand 
# helping functions are also provided for common clusters, 
# e.g. dimer, chain, array, helix
positions <- rbind(c(0, 0, 0), # first particle
                   c(0, 0, 0.2)) # second particle at z=200nm

a <- 20e-3; b <- 10e-3 # sizes are in microns

sizes <- rbind(c(a, b, b),
               c(a, b, b))

angles <- rbind(c(0, 0, 0), # Euler angles for first particle
                c(pi/4, pi/3, pi/4)) # second particle

# store as a list
cluster <- list(r = positions, sizes = sizes, angles = angles)

# calculate extinction spectrum at fixed incidence
linear <- linear_extinction_spectrum(cluster, gold)
# plot
ggplot(linear,aes(wavelength, value, color=variable)) + geom_path()

# calculate orientation-averaged optical activity
circular <- circular_dichroism_spectrum(cluster, gold)
# plot
ggplot(circular, aes(wavelength, value, color=variable)) + 
  facet_grid(type~variable, scales="free") + geom_path()
```

## Demos of use

### Optical activity
[dimer of nanorods](dimer_cd)
[helix of nanorods](helix_cd)

### Extinction spectra
[dimer of nanorods](dimer_linear)

### Diffractive coupling