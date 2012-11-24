The linear system of coupled-dipole equations may have to be solved a large number of times when angular averaging is required. Depending on the size of the system, and presumably the machine where the code is run, in some circumstances it could potentially prove faster to directly invert the interaction matrix once, rather than solving the linear system for each configuration. Here we compare both options, and find that inversion is generally slower.


```r
require(cda)
require(ggplot2)
require(microbenchmark)
require(xtable)
```


### Cluster definitions

```r
wvl <- c(400, 900)
gold <- epsAu(wvl)

cl1 <- cluster_chain(N=2, pitch=500)
cl2 <- cluster_chain(N=30, pitch=500)

Angles1 <- c(0, pi/2)
Axes1 <- 'z'

Angles2 <- rep(seq(0, pi/2, length=300), 3)
Axes2 <- rep(c('x','y','z'), each=300)
```


### small number of angles, small system

```r
comparison1 <- microbenchmark(direct = dispersion_spectrum(cl1, Angles1, Axes1, gold, invert=FALSE),
                              inversion = dispersion_spectrum(cl1, Angles1, Axes1, gold, invert=TRUE))
```

<!-- html table generated in R 2.15.2 by xtable 1.7-0 package -->
<!-- Sun Nov 25 10:38:30 2012 -->
<TABLE >
<TR> <TH>  </TH> <TH> expr </TH> <TH> mean </TH> <TH> median </TH> <TH> min </TH> <TH> max </TH>  </TR>
  <TR> <TD align="right"> 1 </TD> <TD> direct </TD> <TD align="right"> 10.83 </TD> <TD align="right"> 10.17 </TD> <TD align="right"> 9.47 </TD> <TD align="right"> 16.95 </TD> </TR>
  <TR> <TD align="right"> 2 </TD> <TD> inversion </TD> <TD align="right"> 10.81 </TD> <TD align="right"> 10.10 </TD> <TD align="right"> 9.48 </TD> <TD align="right"> 17.49 </TD> </TR>
   </TABLE>

### large number of angles, small system

```r
comparison2 <- microbenchmark(direct = dispersion_spectrum(cl1, Angles2, Axes2, gold, invert=FALSE),
                              inversion = dispersion_spectrum(cl1, Angles2, Axes2, gold, invert=TRUE))
```

<!-- html table generated in R 2.15.2 by xtable 1.7-0 package -->
<!-- Sun Nov 25 10:38:40 2012 -->
<TABLE >
<TR> <TH>  </TH> <TH> expr </TH> <TH> mean </TH> <TH> median </TH> <TH> min </TH> <TH> max </TH>  </TR>
  <TR> <TD align="right"> 1 </TD> <TD> direct </TD> <TD align="right"> 50.71 </TD> <TD align="right"> 57.51 </TD> <TD align="right"> 27.72 </TD> <TD align="right"> 87.98 </TD> </TR>
  <TR> <TD align="right"> 2 </TD> <TD> inversion </TD> <TD align="right"> 45.12 </TD> <TD align="right"> 52.83 </TD> <TD align="right"> 23.54 </TD> <TD align="right"> 78.72 </TD> </TR>
   </TABLE>

### small number of angles, large system

```r
comparison3 <- microbenchmark(direct = dispersion_spectrum(cl2, Angles1, Axes1, gold, invert=FALSE),
                              inversion = dispersion_spectrum(cl2, Angles1, Axes1, gold, invert=TRUE))
```

<!-- html table generated in R 2.15.2 by xtable 1.7-0 package -->
<!-- Sun Nov 25 10:38:50 2012 -->
<TABLE >
<TR> <TH>  </TH> <TH> expr </TH> <TH> mean </TH> <TH> median </TH> <TH> min </TH> <TH> max </TH>  </TR>
  <TR> <TD align="right"> 1 </TD> <TD> direct </TD> <TD align="right"> 37.91 </TD> <TD align="right"> 36.92 </TD> <TD align="right"> 33.42 </TD> <TD align="right"> 53.90 </TD> </TR>
  <TR> <TD align="right"> 2 </TD> <TD> inversion </TD> <TD align="right"> 64.81 </TD> <TD align="right"> 61.99 </TD> <TD align="right"> 56.22 </TD> <TD align="right"> 102.70 </TD> </TR>
   </TABLE>



