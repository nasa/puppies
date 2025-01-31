#
# pn_psummary.R
# Author: Paul Thomas Britton
#
# depends: mt_*.R
###################################

#
# Generic psummary() function, methods and a psummary function constructor defined below
#

psummary <- function(x, ..., s, o) {
	UseMethod("psummary", x)
}

#
# a function factory or constructor to make custom psummary functions
#
new_psummary <- function(s) {
	function(..., o = 2, envir = parent.frame(1))
		psummary(..., s = s, o = o, envir = envir)
}

psummary.numeric <- function(x, ...,
			     s,
			     o,
			     envir = parent.frame(1)) {
	first <- list(substitute(x))
	if (missing(...)) {
		x <- complete_names(first, envir = envir)
	} else {
		second = capture_expression(...)
		x <- complete_names(c(first, second), envir = envir)
	}
	#x <- do.call(cbind, x)

	NextMethod()
}

psummary.character <- function(x, ...,
			       s,
			       o,
			       envir = parent.frame(1),
			       wild = TRUE,
			       is.what = is.numeric) {
	if (wild) x <- wild2rx(x)
	#x <- simplify2array(ofilter(is.what, x, envir))
	x <- ofilter(is.what = is.what, pattern = x, envir)

	NextMethod()
}

# psummary.default() - The generic psummary.default()
# INPUTS: x = matrix numeric values
#	x = list of numeric vectors
#	s = vector of function names. the output matrix will contain one row
#		(or column if m = 2) for each result of applying the function
#		across each object in x.
#	o = orientation switch value. either o = 1 or 2
#	    if o = 1: orient summary vectors by rows
#	    if o = 2: orient summary vectors by columns
#	... = other arguments for other instances of the generic method
#		
# OUTPUT: matrix of statisics associated with the vectors in x
#
psummary.default <- function(x, ..., s = c("median", "mean"), o = 2) {

#	if (warnifnot(is.matrix(x), kind = "type"))
#		warning("Unknown outcome may occur.")

	#if (o == 2) s <- rev(s)

	################
	# vvf	= vector valued function of a vector
	# i	= single column vector from the matrix x
	# s	= vector of function name character strings
	# f	= single function name from s
	################
	vvf <- function(i) sapply(s, function(f) do.call(f, list(i)))

	#mat <- apply(X = x, MARGIN = 2, FUN = vvf)
	mat <- do.call(cbind, lapply(x, vvf))

	#dim(mat) <- c(length(s), ncol(x))
	#dimnames(mat) <- list(s, colnames(x))

	switch(o, return(t(mat)), return(mat))
}
