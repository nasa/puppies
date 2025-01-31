#
# mt_filter.R
# Author: Paul Thomas Britton
# mt = metatools
#
# Various functions for filtering objects that return either
# booleans, names or objects
#
# Depends: mt_error.R
###################################

# bfilter returns a function that returns a Boolean value: TRUE or FALSE
# based on whether or not the name x is bound to a object of class = what per
# is.what(). To see the use of bfilter() in conjuction with R's built-in function
# Filter(), look below in the function nfilter().
bfilter <- function(is.what, x, envir = parent.frame(1)) is.what(get(x, envir))

# nfilter returns a list of character strings
# nfilter returns a list of object names where the names match pattern and
# the objects are of class = what
nfilter <- function(is.what, pattern, envir = parent.frame(1)) {
	# names contains the names of all the objects in e that match pattern
	onames <- ls(pattern = pattern, envir = envir)
	# is.name_of_what(n) accepts the name n of an object and returns TRUE
	# if it is of class is.what; FALSE otherwise
	# INPUTS: n = a character string name of an object
	# OUTPUT: Boolean value
	name_of_what <- function(n) bfilter(is.what, n, envir)

	# subnames is the subset of names of all objects in envir that match pattern
	# and are of class is.what
	subnames <- Filter(name_of_what, onames)

	# subnames contains the subset of names of all the objects whose
	# names match pattern
	#subnames <- grep(pattern, names, value = TRUE)

	if (warnif(length(subnames) == 0, kind = "search"))
		stop("no match")
#	if (length(subnames) == 0) stop("no match")
	return(subnames)
}

# ofilter returns a named list of objects corresponding to named "what" objects
# from the environment envir whose names match pattern.
#
ofilter <- function(is.what, pattern, envir = parent.frame(1)) {
	return(mget(nfilter(is.what = is.what, pattern = pattern, envir), envir))
}
