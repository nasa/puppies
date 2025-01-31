###################################
#
# cf_rgbfreq.R
# Author: Paul Thomas Britton
#
# depends: cf_hsvfreq.R
###################################

#
# rgb = c(r, g, b), where r, g, b are whole numbers from 0:255
#
rgbfreq <- function(x, rgb1, rgb2) hsvfreq(x, rgb2hsv(rgb1), rgb2hsv(rgb2))
