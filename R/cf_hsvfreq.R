###################################
#
# cf_hsvfreq.R
# Author: Paul Thomas Britton
#
# depends: cf_shade.R
###################################

#
# hsv color vector = c(h, s, v)
# h,s,v: numeric vectors of values in the range ‘[0, 1]’ for ‘hue’,
#          ‘saturation’ and ‘value’ to be combined to form a vector of
#          colors. See ?hsv at the console command prompt
#
# hue values corresponding to colors can be obtained using rgb2hsv()
# hue:
#	red	= 0
#	green	= .3333333
#	blue	= .6666667
#
hsvfreq <- function(x, hsv1, hsv2) {
	hshade <- shade(x, hsv1[1], hsv2[1])
	sshade <- shade(x, hsv1[2], hsv2[2])
	vshade <- shade(x, hsv1[3], hsv2[3])
	col <- hsv(h = hshade, s = sshade, v = vshade)
	return(col)
}

