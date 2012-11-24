In this example we consider a periodic arrangement of ellipsoid along a line, with a separation of the order of the wavelength. The incident light is perpendicular to the chain axis. As the number of particle grows, the signature of diffractive coupling rises from the shadows of the single-particle spectrum.


```r
library(cda)
library(rgl)
library(ggplot2)
```





```r
# dielectric function
wvl <- seq(400, 900)
gold <- epsAu(wvl)

cl <- cluster_chain(N=10, pitch=500)
rgl.ellipsoids(cl$r, cl$sizes, cl$angles, col="gold")
# visualise
rgl.ellipsoids(cl$r, cl$sizes, cl$angles, col="gold")
```

![plot of chunk cluster](chain-cluster.png) 


## Influence of the chain length


```r

chain <- function(N, pitch = 500, ...){
  cl <- cluster_chain(N, pitch, ...)
  linear_extinction_spectrum(cluster = cl, material = gold)
}
  
params <- data.frame(N=c(1, 10, 50))
comparison <- mdply(params, chain)

p <- 
  ggplot(data=comparison)+
labs(y=expression(sigma[ext]*" /"*nm^2),
       x=expression(wavelength*" /"*nm),
       colour = expression(N), linetype=expression(polarisation))+
  geom_line(aes(wavelength, value, linetype=variable,
                colour=factor(N),
                group=interaction(N,variable)))

p
```

![plot of chunk comparison](chain-comparison.png) 

