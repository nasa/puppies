#
# mt_argtools.R
# Author: Paul Thomas Britton
# mt = metatools
#
###################################

# capture.expression() captures unevaluated arguments. It is used
# to capture the expression of an argument that is sent
# as an expression but without a name.
capture_expression <- function(...) eval(substitute(alist(...)))

# complete_names() creates names for the unnamed objects of the list of
# objects (e.g. scatterbar and pnumeric packages use this). The new
# names are actually just the unevaluated expressions, from the environment
# envir, that promises to create the objects. complete.names() returns a
# named list of objects (evaluated expressions) with the added names for
# the items that where nameless.
complete_names <- function(lst, envir) {
	getvalue <- function(x) eval(x, envir)

	newlst <- lapply(lst, getvalue)

	if (is.null(names(lst)))
		# Case: there are no named objects
		names(newlst) <- lapply(lst, deparse)
	else {
		# Get the indices of the missing names, if there are any.
		# The unnamed objects will have the empty string "" as a name.
		# The regular expression "^$" represents the empty string.
		indices <- grep("^$", names(lst))

		# Assign the names of the unnamed objects to be
		# their unevaluated expressions from the calling environment
		# To unevaluate, apply deparse() to the list of names.
		names(newlst)[indices] <- lapply(lst[indices], deparse)
	}

	return(newlst)
}
