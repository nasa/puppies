print("Begin demo puppies3")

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

iter <- 1e4
seed <- 11
set.seed(seed)

hrs <- 500/60/60 # convert seconds to hrs
fr <- log(.95) / -hrs
cfr <- logn(p = runif(iter),m = fr, EF = 5)
lfr <- logn(p = runif(iter),m = 1e-5, EF = 5)
A <- as.pnumeric(1 - exp(-cfr * hrs))
B <- as.pnumeric(1 - exp(-lfr * runif(iter, 24 * 7, 24 * 21)))
C <- A & B # %and%
L <- rgamma(iter, 1, 100/45.923)
D <- as.pnumeric(1 - exp(-L * runif(iter, 1/52, 3/52)))


# open graphics file
#tiff(
#jpeg(
#	file	= "case3.jpg",
#	width	= 11,
#	height	= 8.5,
#	units	= "in",
#	bg	= "white",
#	res	= 72
##	res	= 300
#)

#######
#
# scatterbar plot
#
print("Begin Plot")
lab <- c("A Needed", "B Breaks A", "C", "D")

scatterbar(A, B, C, D,
	   o = 1,
	   main	= "demo puppies3",
	   box	= TRUE,
	   mar	= c(5, 3.5, 3, 2),
	   dtext = "Probability",
	   btext = "Event",
	   marks.by = 2,
	   log = TRUE,
	   grid = TRUE,
	   # omit grid.col to test default grid.col = "gray"
	   # grid.col = ,
	   lab = lab,
	   l = 0.25,
	   w = 0.5,
	   col = gfreq(0.8, 0)
)

#######
#
# results summary
#
print("Begin results summary")

FN <- fournum(A, B, C, D, o = 1)
rownames(FN) <- lab


print("FNonein")
FNonein <- formmat(FN, onein, 3, t = "1 in")
print(FNonein)


# order whisker colors according to the corresponding psummary stats
whcol <- c("green", "darkorange", "black", "red")

wh <- whisker(at = FN, o = 1, l	= 0.4, w = 2.5, col = whcol)
wtext(wh, o = 1, pos = 1, text = FNonein, col = whcol)


mconf <- matrix("", 4, 4)
mconf[, 3] <- formmat(twonum(A, B, C, D, o = 1)[, 1], per, 2)
wtext(wh, o = 1, pos = 2, text = mconf)


#
# add a legend for the whisker statistics
#
legend(
       x	= "bottomleft",
       inset	= c(.02, .015),
       legend	= c("95%", "Mean", "50%", "5%"),
       col	= whcol,
       text.col	= whcol,
       pch	= rep(15, 4) # 15 = square symbol
)


#close graphics file
#junk <- dev.off()

print("End case3")
