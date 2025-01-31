###############################################
# fm_roundC.R
# significant digit rounding
#
# Author: Paul Thomas Britton
#
###################################

roundU <- function(x, d = 0) {
	mag <- 10^d
	sign(x) * ceiling(abs(x) * mag) / mag
}

roundD <- function(x, d = 0) {
	mag <- 10^d
	sign(x) * floor((abs(x) * mag)) / mag
}

roundC <- function(x, d = 0) {
	#nudge <- 0.5 + sqrt(.Machine$double.eps)
	mag <- 10^d
	sign(x) * trunc(abs(x) * mag + 0.5) / mag
}

count_scale_zero <- function(a) {
	z <- 0
	y <- a
	while (y < 1) {
		y <- y * 10
		z <- z + 1
	}
	return(z - 1)
}

# convert significance to precision for a single value
adj_digits <- function(x, d) {
	a <- abs(x)

	if (trunc(a) > 0)
		d <- d - (trunc(log10(a)) + 1)
	else
		d <- d + count_scale_zero(a)
}

signifU <- function(x, d = 1) {
	m <- mapply(adj_digits, x, rep(d, length(x)))
	roundU(x, unlist(m))
}

signifD <- function(x, d = 1) {
	m <- mapply(adj_digits, x, rep(d, length(x)))
	roundD(x, unlist(m))
}

signifC <- function(x, d = 1) {
	m <- mapply(adj_digits, x, rep(d, length(x)))
	roundC(x, unlist(m))
}
