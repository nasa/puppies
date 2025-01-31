###################################
#
# cf_shade.R
# Author: Paul Thomas Britton
#
###################################

#
# shade() - assigns a "shade" value from min to max to each element of a numeric vector
#	based on the elements relative frequency by normalizing and re-scaling
#	density values linearly	from min to max. this can be used to allow the
#	density function of a distribution to control the intesity parameters
#	of color functions like gray() and hsv(). For examples, see grayscale() and
#	hsvscale(). grayscale(), colorscale() are used within the scatterbar library
#	functions gscale() and cscale() to help display density as colors 
#	within scatterbar plots.
#
shade <- function(x, s1, s2) {

	# normalized density values so that the max density = 1
	d <- density(x)
	df <- splinefun(d$x, d$y)
	nd <- df(x)/max(df(x))

	# linearly transformed density values (f(x) = mx + b) so that the min
	# represents the lowest density and visa versa
	rise <- s2 - s1
	shade <- rise * nd + s1
	#shade <- max - rise * nd

	return(shade)
}
