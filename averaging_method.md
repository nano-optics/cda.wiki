Three options are provided for angular averaging: Gauss-Legendre quadrature, regular grid in (theta, phi), and a quasi-random Monte Carlo sequence on the sphere. A fourth option is provided for faster calculations, using only three directions (x,y,z axes). Here we compare their performance and accuracy.


```r
require(cda)
require(ggplot2)
require(microbenchmark)
require(xtable)
```


### Cluster definitions

```r
gold <- epsAu(seq(400, 900))

cl <- cluster_dimer(d=100, 
              dihedral=10*pi/180, alpha1=20*pi/180, alpha2=0,
              a=35, b=12)

# achiral cluster (plane of symmetry)
cl2 <- cluster_dimer(d=100, 
              dihedral=0*pi/180, alpha1=20*pi/180, alpha2=0,
              a=35, b=12)
```


### Comparison

```r
params <- expand.grid(N=c(10, 100, 1000, 5000),
                       averaging=c("grid", "GL", "QMC", "cheap"),
                       stringsAsFactors=FALSE)

comparison <- mdply(params, circular_dichroism_spectrum, cluster=cl, material=gold)

p <- 
  ggplot(subset(comparison, type == "CD" & variable == "extinction")) + 
  facet_grid(averaging~.)+
  geom_path(aes(wavelength, value, colour=factor(N), group=N))+
  labs(y=expression(sigma[ext]/nm^2),
       x=expression(wavelength/nm), colour=expression(N))

p
```

![plot of chunk comparison](averaging-comparison.png) 

QMC seems to perform best at low N values; however, GL is more reliable when taking into account symmetry considerations: if a dimer is achiral, the CD signal should be zero. Because QMC uses uneven points on the sphere, it has a harder time at converging towards 0 in such cases.


```r
params <- expand.grid(N=c(10, 100, 1000, 5000),
                       averaging=c("grid", "GL", "QMC", "cheap"),
                       stringsAsFactors=FALSE)

comparison <- mdply(params, circular_dichroism_spectrum, cluster=cl2, material=gold)

p <- 
  ggplot(subset(comparison, type == "CD" & variable == "extinction")) + 
  facet_grid(averaging~.)+
  geom_path(aes(wavelength, value, colour=factor(N), group=N))+
  labs(y=expression(sigma[ext]/nm^2),
       x=expression(wavelength/nm), colour=expression(N))

p
```

![plot of chunk achiral](averaging-achiral.png) 


The speed is directly linked to the total number of angles. We can however check two things: i) the offset at low N values; ii) the time-gain in reusing previous calculations in the iterative QMC scheme.


```r
comparison1 <- microbenchmark(qmc = circular_dichroism_spectrum(cl, material = gold, 
    N = 9, averaging = "QMC"), cheap = circular_dichroism_spectrum(cl, material = gold, 
    averaging = "cheap"))
display_benchmark(comparison1)
```

<!-- html table generated in R 3.0.1 by xtable 1.7-1 package -->
<!-- Thu Jul 11 12:18:57 2013 -->
<TABLE >
<TR> <TH>  </TH> <TH> expr </TH> <TH> mean </TH> <TH> median </TH> <TH> min </TH> <TH> max </TH>  </TR>
  <TR> <TD align="right"> 1 </TD> <TD> qmc </TD> <TD align="right"> 58.66 </TD> <TD align="right"> 57.00 </TD> <TD align="right"> 52.88 </TD> <TD align="right"> 76.49 </TD> </TR>
  <TR> <TD align="right"> 2 </TD> <TD> cheap </TD> <TD align="right"> 53.04 </TD> <TD align="right"> 51.43 </TD> <TD align="right"> 47.86 </TD> <TD align="right"> 116.70 </TD> </TR>
   </TABLE>

```r

comparison2 <- microbenchmark(brute = circular_dichroism_spectrum(cl, material = gold, 
    iterative = FALSE, N = 1010, averaging = "QMC"), iter = circular_dichroism_spectrum(cl, 
    material = gold, iterative = TRUE, precision = 0.001, N = 800, averaging = "QMC"))
display_benchmark(comparison2)
```

<!-- html table generated in R 3.0.1 by xtable 1.7-1 package -->
<!-- Thu Jul 11 12:21:55 2013 -->
<TABLE >
<TR> <TH>  </TH> <TH> expr </TH> <TH> mean </TH> <TH> median </TH> <TH> min </TH> <TH> max </TH>  </TR>
  <TR> <TD align="right"> 1 </TD> <TD> brute </TD> <TD align="right"> 843.34 </TD> <TD align="right"> 826.50 </TD> <TD align="right"> 790.43 </TD> <TD align="right"> 1418.55 </TD> </TR>
  <TR> <TD align="right"> 2 </TD> <TD> iter </TD> <TD align="right"> 928.01 </TD> <TD align="right"> 913.47 </TD> <TD align="right"> 868.30 </TD> <TD align="right"> 1320.77 </TD> </TR>
   </TABLE>




