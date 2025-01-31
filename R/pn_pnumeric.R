#
# pn_pnumeric.R
# Author: Paul Thomas Britton
#
###################################

#is.between <- function(x, a, b) (x - a) * (b - x) > 0


# element-wise inverse probability test function
# returns a vector of Boolean values indicating if each elment
# in x is not contained in [0, 1]
isnot_probability <- function(x) (x - 0) * (1 - x) < 0


# element-wise probability test function
is_probability <- function(x) (x - 0) * (1 - x) >= 0


# exhaustive probability range validator for numeric vectors
all_probability <- function(x) all(is_probability(x))


# TRUE if x has class pnumeric and all elements are probabilities, FALSE otherwise
is.pnumeric <- function(x) {
	if (warnifnot(all_probability(x), kind = "range")) return(FALSE)
	inherits(x, "pnumeric")
}


# attempt to coerce, validate and assign the class pnumeric to x
as.pnumeric <- function(x) {
	if (is.pnumeric(x)) return(x)

	y <- as.double(x)
	not_prob <- isnot_probability(y)

	if (warnif(any(is.na(y)), kind = "conversion")) {
		s <- paste("NAs produced.",
			   "The argument must be coerceable to a numeric double.")
		stop(s)
	}

	if (warnif(any(not_prob), kind = "range")) {
		w <- which(not_prob)
		n <- length(y[w])
		s1 <- paste(y[w][1],
			   "is not contained in the interval [0, 1].")
		s2 <- paste(n, "total values are not contained in [0, 1].")
		stop(paste(s1, s2))
	} else {
		class(y) <- c("pnumeric", "numeric")
	}

	return(y)
}


# constructor - create vectors of probabilities
pnumeric <- function(p = 0, times = 1) {
	return(as.pnumeric(rep(p, times)))
}
