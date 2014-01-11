setwd("~/Documents/github/cda.wiki")
lf <- list.files(pattern = "rmd$")
plyr::l_ply(lf, knitr::knit2html)
#plyr::l_ply(lf, knitr::purl)