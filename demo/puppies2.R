print("Begin demo puppies2")

rm(list=ls())

# load software libraries
library(puppies)

# define a wrapper function for stats::qlnorm
logn <- function(p,
		 EF = exp(qnorm(0.95)),
		 sigma = log(EF) / qnorm(0.95),
		 m = 1,
		 med = exp(log(m) - (sigma^2) / 2),
		 mu = log(med)) {
        stats::qlnorm(p, mu, sigma)
}

#######
#
# Monte Carlo Simulation
#
print("Begin Notional Monte Carlo")

iter <- 1e3
seed <- 11
set.seed(seed)

hrs <- 500/60/60 # convert seconds to hrs
fr <- log(.95) / -hrs
X <- logn(p = runif(iter),m = fr, EF = 5)
Y <- logn(p = runif(iter),m = 1e-5, EF = 5)
Z <- rgamma(iter, 1, 100/45.923)


# open graphics file
#tiff(
#jpeg(
#	file	= "case2.jpg",
##	width	= 8.5,
#	height	= 11,
#	width	= 11,
##	height	= 8.5,
#	units	= "in",
#	bg	= "white",
#	res	= 72
##	res	= 300
#)


#######
#
# scatterbar plot
#
print("Begin scatterbar plot")

scatterbar(X, Y, Z,
	   o = 1,
	   main	= "demo puppies2",
	   box	= TRUE,
	   mar	= c(5, 3.5, 3, 2),
	   log = TRUE,
	   l = 0.25,
	   w = 0.5,
	   col = cfreq("gray", "blue")
)

#######
#
# results summary
#
print("Begin results summary")

# custom sixnum summary
SN <- psummary(X, Y, Z, s = c("min", "fif", "median", "mean", "nfi", "max"), o = 1)
print(SN)


FN <- SN[, 2:5]
FNsci <- formmat(FN, sci, 3)
print(FNsci)


# set common whisker parameters
# and test color recycling
whcol <- c("red", "green", "blue")

wh <- whisker(at = FN, o = 1, l = 0.4, w = 2.5, col = whcol)
wtext(wh, o = 1, pos = 2, offset = 0.05, text = FNsci, col = c("black", "purple"), cex = 1)


#close graphics file
#junk <- dev.off()

print("End demo puppies2")
