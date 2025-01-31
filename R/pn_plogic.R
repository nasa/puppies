###########################################
# pn_plogic.R
# Author: Paul Thomas Britton
#
# depends: pn_pnumeric.R, mt_*.R
###########################################

###########################################
#
# a pnumeric class object is a numeric value contained in [0, 1] and
# can be viewed as a sample taken from the probability distribution of an event.
#
# logic.R defines various infix and prefix logic gate methods for the pnumeric class:
# not(), !, mn() = m of n, %or%, |, or(), and %and%, &, and()
#
#####################################################

#
# logical not operation for probabilistic events
# i.e. the probability of an event not occuring
#
not <- function(x) {
	stopifnot(all_probability(x))
	as.pnumeric(1 - x)
}
`!.pnumeric` <- not


is_wholenumber <- function(x, tol = .Machine$double.eps^0.5)  abs(x - round(x)) < tol

#
# mn(x, m, n)	= m of n logic gate for probabilistic events
# INPUTS:
#	x = the probability of an event
#	m = minimum number of occurences of identical instances of the event
#	n = number of opportunities for the event to occur
# OUPUT: probability of at least m out of n identical events occur,
#	 where x is the probability of the event
# Example: let 0.5 be the probability of failure for a component, then
#	mn(0.5, 1, 2) = 0.75 is the probability of at least 1 failure
#	occuring in a system of 2 components
#
# need to apply error checking on the inputs: x, m and n
mn <- function(x, m, n) {
	stopifnot(all_probability(x), all(is_wholenumber(c(m, n))), m <= n)
	as.pnumeric(pbinom(n - m, n, 1 - x))
}

##################################
# logical AND (for independent events)
##################################

# 
# infix logical "and" operations for independent event probabilities
# needs error checking on the inputs x and y?
`%and%` <- function(x, y) {
	stopifnot(all_probability(c(x,y)))
	as.pnumeric(x * y)
}
`&.pnumeric` <- `%and%`

# generic prefix and()
and <- function(x, ...) {
	UseMethod("and")
}

# prefix logical "and" operation for an argument list of event probabilities
and.numeric <- function(x, ...) {
	x <- list(x, ...)
	NextMethod()
}

# prefix logical "and" operation for event probabilities with names that match
# the character string pattern x
and.character <- function(x, ..., wild = TRUE, is.what = is.pnumeric,
				envir = parent.frame(1)) {
	if (wild) x <- wild2rx(x)
	x <- ofilter(is.what = is.what, pattern = x, envir)
	NextMethod()
}

and.default <- function(x, ...) Reduce("%and%", x)


#########################
# logical OR
#########################

#
# infix logical "or" operations for probabilistic events
# needs error checking for the inputs x and y?
`%or%` <- function(x, y) {
	stopifnot(all_probability(c(x,y)))
	as.pnumeric(1 - (1 - x) * (1 - y))
}
`|.pnumeric` <- `%or%`

# generic or()
or <- function(x, ...) {
	UseMethod("or")
}

# prefix logical "or" operation for an argument list of event probabilities
or.numeric <- function(x, ...) {
	x <- list(x, ...)
	NextMethod()
}

# prefix logical "or" operation for event probabilities with names that match
# the character string pattern x
or.character <- function(x, ..., wild = TRUE, is.what = is.pnumeric,
				envir = parent.frame(1)) {
	if (wild) x <- wild2rx(x)
	x <- ofilter(is.what = is.what, pattern = x, envir = envir)
	NextMethod()
}

or.default <- function(x, ...) Reduce("%or%", x)
