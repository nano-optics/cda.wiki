```
library(cda)
library(ggplot2)

# dielectric function
wvl <- seq(400,900)
gold <- epsAu(wvl)

# define a cluster of particles
positions <- rbind(c(0, 0, 0),
                   c(0, 0, 0.2))

a <- 40e-3; b <- 15e-3

sizes <- rbind(c(a, b, b),
               c(a, b, b))

angles <- rbind(c(0, 0, 0),
                c(pi/20, pi/2, 0))

cluster <- list(r = positions, sizes = sizes, angles = angles)

```

```
# calculate extinction spectrum at fixed incidence

linear <- linear_extinction_spectrum(cluster, gold)
ggplot(linear, aes(wavelength, value, color=variable)) + geom_path()

```
![linear](https://raw.github.com/wiki/baptiste/cda/linear.png)
```
# calculate orientation-averaged optical activity
circular <- circular_dichroism_spectrum(cluster, gold)

ggplot(circular, aes(wavelength, value, color=variable)) + 
  facet_grid(type~variable, scales="free") + geom_path()

```

![circular](https://raw.github.com/wiki/baptiste/cda/circular.png)
