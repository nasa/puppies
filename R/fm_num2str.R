###############################################
# fm_num2str.R
# number formats plus significant digit rounding
#
# Author: Paul Thomas Britton
#
# depends: mt_*.R
###################################


# sci(), dec(), per(), dol(), cent(), deg(), onein()
# Convert a number to a string in various notations or formats while
# rounding it to a certain number of significant digits. Each function
# has a consistent interface as specified below:
#
# INPUTS:
#	x	= a single numeric value
# 	d	= significant digits
#		(Except for formatC(), where digits represents
#		number of digits after the decimal [except for
#		format = "g", = "e or = "fg"])
#	t	= user defined text to replace the defaults. e.g. "%" for percent
#		and "1 / " for one-in notation could be replace with
#		"Percent" and "1 in", respectively.
#	r	= significant digit rounding function
#	...	= additional parameters for certain formats
# OUTPUT: a character string in the specified format
#	representing the input value x
#

sci <- function(x, d = 1, t = "e", r = signifC) {
	stopifnot(is.numeric(x))
	y <- r(x, d)
	Fmt <- paste0("%", 1, ".", d - 1, t)
	return(sprintf(Fmt, y))
}

dec <- function(x, d = 1, r = signifC, m = c(".", ",")) {
	minus <- sign(x)
	a <- abs(x)
	s <- sci(a, d, t = "e", r)
	s <- sub("\\.", "", s)
	digs <- substring(s, 1, d)
	xpon <- as.integer(substring(s, d + 2))
	if (xpon < 0) {
		z <- strrep("0", abs(xpon) - 1)
		if (minus == -1)
			s <- paste0("-0.", z, digs)
		else
			s <- paste0("0.", z, digs)
	} else {
		decim <- xpon + 1
		diff <- decim - nchar(digs)
		int <- substring(digs, 1, decim)
		frac <- ""
		if (diff >= 0) {
			z <- strrep("0", diff)
			s <- paste0(int, z)
		} else {
			frac <- substring(digs, decim + 1)
			s <- paste0(int, ".", frac)
		}
		s <- format(minus * as.numeric(s), decimal.mark = m[1], big.mark = m[2],
			nsmall = nchar(frac), scientific = FALSE)
	}
	return(s)
}


per <- function(x, d = 1, t = "%", r = signifC, m = c(".", ",")) {
	stopifnot(is.numeric(x))
	paste0(dec(100 * x, d, r), t = t)
}

dol <- function(x, d = 1, t = "$", r = signifC, m = c(".", ",")) {
	stopifnot(is.numeric(x))
	paste0(t, dec(x, d, r, m))
}

cent <- function(x, d = 1, t = "\uffe0", r = signifC, m = c(".", ",")) {
	stopifnot(is.numeric(x))
	paste0(dec(x, d, r, m), t)
}

deg <- function(x, d = 1, t = "\u00b0", r = signifC, m = c(".", ",")) {
	stopifnot(is.numeric(x))
	paste0(dec(x, d, r, m), t)
}

#
# Onein formating is used to represent positive probabilities.
# The denominators should be positive integers and are computed via 1 / x.
# If after inversion, significant digits remain to the right of the
# decimal point of the demominator, then round = TRUE specifies
# that further rounding should take place to the zero'th decimal place.
# round = FALSE results in truncation of the decimal places.
#
onein <- function(x, d = 1, t = "1 / ", r = signifC, m = c(".", ","), xr = roundC) {
	stopifnot(is.numeric(x))
	inside <- x > 0 & x <= 1
	if (! all(inside)) {
		w <- which(! inside)
		n <- length(x[w])
		warning(paste("x =", x[w][1], "is not contained in (0, 1]."))
		warning(paste(n, "total values are not contained in (0, 1].",
			      "Decimal notation used instead."))
		return(dec(x, d, r, m))
	}
#	if (warnifnot(x > 0 & x <= 1, kind = "range")) {
#		warning(paste("x =", x, "is not contained in (0, 1].",
#			      "Decimal notation used instead."))
#		return(dec(x, digits))
#	}
	denom <- xr(r(1 / x, d))
	denom_string <- formatC(denom, decimal.mark = m[1], big.mark = m[2],
				format = "d", digits = 0)
	return(paste0(t, denom_string))
}


#
# Old dec() code
#	#s <- signif(x,digits)
#	#frac <- nchar(sub("\\.","",s)) - nchar(trunc(s))
#	#formatC(s,big.mark=",",format="f",digits=frac)
#
#olddec <- function(x, d = 1, r = signifC, m = c(".", ",")) {
#	stopifnot(is.numeric(x))
#	#formatC(r(x, d), decimal.mark = m[1], big.mark = m[2], format = "fg", flag = "#",
#	#	drop0trailing = FALSE, digits = d)
#	y <- r(x, d)
#	fw <- max(d, ndig(y))
#	s <- as.character(y)
#print(s)
#	wf <- nchar(unlist(strsplit(s, "\\.")))
#print(wf)
#	fw <- sum(wf)
#	whole <- wf[1]
#	frac <- max(d, fw) - whole
#	n <- fw - whole
#	csz <- count_scale_zero(abs(y))
#	csz <- 0
#print(csz)
#print(frac)
#	format(y, decimal.mark = m[1], big.mark = m[2],
#		nsmall = frac + max(0, csz), scientific = FALSE)
#	format(y, width= fw, decimal.mark = m[1], big.mark = m[2],
#		nsmall = max(d + csz, n))
#	#format(y, nsmall = n)
#}

