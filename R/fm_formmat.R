###############################################
# formmat.R
# number formats plus significant digit rounding for numeric vectors and matrices.
# turn numbers into strings without fooling with paste(), apply(), or sprintf()
#
# Author: Paul Thomas Britton
#
# depends: num2str.R
###################################


# formmat() - FORMat MATrix - turns a numeric matrix into a matrix of formated
#		character strings that represent the values of the input matrix
# INPUTS:	x	= numeric vector, matrix, array, or data.frame
#		f	= format function:  f(i, ...),
#			i	= an element of x
#			...	= args to pass to f
#			d	= number of signif digits passed to f
#			r	= one of "up", "down", "classic", or "base"
#				"classic" rounds up from 5
#				"base" uses the base::round
#		...	= additional args passed to f
# OUTPUT: vector or matrix of number formated strings
#
formmat <- function(x, f = sci, ...) {
	stopifnot(is.numeric(x))

	# lambda - the function f with all arguments fixed except for i
	lambda <- function(i) f(i, ...)

	d <- dim(x)
	if (is.null(d)) # case: x is a numeric vector
		s <- sapply(x, lambda)
	#else if (is.matrix(x))
	#	s <- apply(x, c(1, 2), lambda)
	else
		s <- apply(x, 1:length(d), lambda)
	return(s)
}
