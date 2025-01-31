#
# mt_error.R
# Author: Paul Thomas Britton
# mt = metatools
#
###################################

warnif <- function(e, kind) {
	expr <- deparse(substitute(e))
	if (e) {
		statement <- switch(kind, 
			"type" = "Incorrect Type",
			"range" = "Out of Range",
			"missing" = "Missing Input",
			"search" = "Not Found",
			"conversion" = "Conversion Failed",
			"size" = "Wrong Size",
			"Error"
		)
		warning(statement)
	}
	return(e)
}

warnifnot <- function(e, kind) {
	warnif(! e, kind)
}
