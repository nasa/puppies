###################################
#
# sb_logaxiscalc.R
# Author: Paul Thomas Britton
#
# Functions to help set plot window limits and auto-calculate axis marks on a log scale
# plot.default() and par() may be able to do this but they are difficult to understand
###################################

# floor.mag(), ceiling.mag()
# Returns the nearest base 10 order of magnitude either above or below x.
#
floor.mag <- function(x) 10^floor(log10(x))

ceiling.mag <- function(x) 10^ceiling(log10(x))

calc_log_range <- function(lim) {
	warnif(lim[1] <= 0, kind = "range")
	c(floor.mag(lim[1]), ceiling.mag(lim[2]))
}

#
# by = number of orders of magnitude
#
# base - perhaps experiment with plotting on non-base 10 log scales
# not sure if the base plot() can help with this or not
#
seq.log <- function(a, b, by = 1, base = 10) {
	#10^seq(floor(log10(a)), ceiling(log10(b)), by = by)
	base^seq(floor(log(a, base = base)), ceiling(log(b, base = base)), by = by)
}
